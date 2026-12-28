/*
* AllBinary Open License Version 1
* Copyright (c) 2011 AllBinary
*
* By agreeing to this license you and any business entity you represent are
* legally bound to the AllBinary Open License Version 1 legal agreement.
*
* You may obtain the AllBinary Open License Version 1 legal agreement from
* AllBinary or the root directory of AllBinary's AllBinary Platform repository.
*
* Created By: Travis Berthelot
*
*/
package org.allbinary.game.googleplay;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.content.Intent;
import android.graphics.BitmapFactory;
import android.os.Bundle;

import com.google.android.gms.games.AchievementsClient;
import com.google.android.gms.games.AuthenticationResult;
import com.google.android.gms.games.PlayGames;
import com.google.android.gms.games.PlayGamesSdk;
import com.google.android.gms.games.SnapshotsClient;
import com.google.android.gms.games.snapshot.Snapshot;
import com.google.android.gms.games.snapshot.SnapshotMetadataChange;
import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.OnSuccessListener;
import com.google.android.gms.tasks.Task;

import java.lang.reflect.Field;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

import org.allbinary.graphics.threed.min3d.GDGameAchievement;
import org.allbinary.graphics.threed.min3d.GDGameAchievementService;
import org.allbinary.graphics.threed.min3d.GDGameAchievements;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;

/**
 * Gives the achievements to Google Play Games and keeps the numbers of the player there too, so that they come back on another phone. Google Play Games
 * starts and signs in when the game is already drawing: its window over a game that still makes its surface ends the game. Without an account the game
 * goes on without it
 */
public class GDGameGooglePlayService extends GDGameAchievementService implements Application.ActivityLifecycleCallbacks
{
    private static final String LABEL = "Google Play";
    private static final String PROJECT_ID = "game_services_project_id";
    private static final String NAMESPACE = "play_games_namespace";
    private static final String STRING = "string";
    private static final String STRING_CLASS = ".R$string";
    private static final String ACHIEVEMENT = "achievement_";
    private static final String COVER = "play_games_cover";
    private static final String DRAWABLE = "drawable";
    private static final String SNAPSHOT = "progress";

    private static final int PAGE_REQUEST = 9003;
    //Google Play takes from 2 to 10000 steps. Goals above that have percents
    private static final int MOST_STEPS = 10000;
    private static final int PERCENT = 100;
    //Steps are sent when one more of these parts of the goal is reached
    private static final int PARTS = 20;
    private static final float SNAPSHOT_SECONDS = 60;
    private static final float START_SECONDS = 2;

    private final LogUtil logUtil = LogUtil.getInstance();
    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final Context context;
    //The letters and digits of the name, and the id that Google Play gave it
    private final Map<String, String> idMap = new HashMap<String, String>();

    //The game and the activity can save at the same time
    private final Object lockObject = new Object();

    //From the thread of the activity
    private volatile Activity activity;
    private volatile boolean isStarted;
    private volatile boolean isSignedIn;
    //Of the cloud, until the game has taken them
    private volatile String cloudText;
    private volatile boolean isCloudRead;
    private volatile String savedText;
    private volatile int earned;

    private GDGameAchievements gdGameAchievements;
    private int[] partArray = {};
    private boolean isSent;
    private volatile String cloudSavedText;
    private float snapshotSeconds;
    private float startSeconds = START_SECONDS;

    private GDGameGooglePlayService(final Context context)
    {
        super(LABEL);
        this.context = context;
    }

    static void start(final Application application)
    {
        final GDGameGooglePlayService service = new GDGameGooglePlayService(application);
        if (!service.isSetUp()) {
            service.logUtil.putF("Google Play Games has no project number yet", service, service.commonStrings.START);
            return;
        }
        service.readIds();
        application.registerActivityLifecycleCallbacks(service);
        GDGameAchievements.getInstance().setService(service);
    }

    private boolean isSetUp()
    {
        return this.getText(PROJECT_ID).length() > 1;
    }

    private String getText(final String name)
    {
        return this.context.getString(this.context.getResources().getIdentifier(name, STRING, this.context.getPackageName()));
    }

    private static String getLetters(final String name)
    {
        return name.toLowerCase(Locale.ROOT).replaceAll("[^a-z0-9]", "");
    }

    /**
     * The file of the Play Console has a string for each achievement, with its name in it
     */
    private void readIds()
    {
        try {
            final Field[] fieldArray = Class.forName(this.getText(NAMESPACE) + STRING_CLASS).getFields();
            for (int index = 0; index < fieldArray.length; index++) {
                final String name = fieldArray[index].getName();
                if (name.startsWith(ACHIEVEMENT)) {
                    this.idMap.put(GDGameGooglePlayService.getLetters(name.substring(ACHIEVEMENT.length())), this.context.getString(fieldArray[index].getInt(null)));
                }
            }
        } catch (ReflectiveOperationException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
        }
        this.logUtil.putF("Achievements of Google Play: " + this.idMap.size(), this, this.commonStrings.INIT);
    }

    private String getId(final GDGameAchievement achievement)
    {
        return this.idMap.get(GDGameGooglePlayService.getLetters(achievement.name));
    }

    //Thread of the game

    @Override
    public void open(final GDGameAchievements gdGameAchievements)
    {
        this.gdGameAchievements = gdGameAchievements;
        this.partArray = new int[gdGameAchievements.getAchievementList().size()];
    }

    @Override
    public void earn(final GDGameAchievement gdGameAchievement)
    {
        this.send(this.gdGameAchievements.getAchievementList().indexOf(gdGameAchievement));
    }

    @Override
    public void save(final String text)
    {
        this.savedText = text;
        this.earned = this.gdGameAchievements.getEarned();
        this.sendAll();
    }

    private void sendAll()
    {
        if (this.isSignedIn) {
            for (int index = 0; index < this.partArray.length; index++) {
                this.send(index);
            }
        }
    }

    private void send(final int index)
    {
        final Activity activity = this.activity;
        if (!this.isSignedIn || activity == null) {
            //All are sent after the sign in
            return;
        }
        final GDGameAchievement achievement = this.gdGameAchievements.getAchievementList().get(index);
        final int part = achievement.isEarned() ? PARTS : (int) ((long) achievement.getValue() * PARTS / achievement.amount);
        final String id = this.getId(achievement);
        if (part <= this.partArray[index] || id == null) {
            return;
        }
        this.partArray[index] = part;
        final AchievementsClient achievementsClient = PlayGames.getAchievementsClient(activity);
        if (achievement.amount == 1) {
            achievementsClient.unlock(id);
        } else if (achievement.amount <= MOST_STEPS) {
            achievementsClient.setSteps(id, achievement.isEarned() ? achievement.amount : achievement.getValue());
        } else {
            achievementsClient.setSteps(id, achievement.isEarned() ? PERCENT : (int) ((long) achievement.getValue() * PERCENT / achievement.amount));
        }
    }

    @Override
    public void processTick(final float seconds)
    {
        if (this.startSeconds > 0) {
            this.startSeconds -= seconds;
            if (this.startSeconds <= 0) {
                this.startPlayGames();
            }
        }
        if (!this.isSignedIn || this.gdGameAchievements == null) {
            return;
        }
        final String text = this.cloudText;
        if (text != null) {
            this.cloudText = null;
            this.gdGameAchievements.merge(text);
        }
        if (!this.isSent) {
            this.isSent = true;
            this.sendAll();
        }

        this.snapshotSeconds -= seconds;
        if (this.snapshotSeconds < 0) {
            this.snapshotSeconds = SNAPSHOT_SECONDS;
            if (this.isCloudRead) {
                this.saveSnapshot();
            } else {
                this.processSnapshot(null);
            }
        }
    }

    private void startPlayGames()
    {
        final Activity activity = this.activity;
        if (activity == null) {
            this.startSeconds = START_SECONDS;
            return;
        }
        activity.runOnUiThread(new Runnable() {
            @Override
            public void run()
            {
                PlayGamesSdk.initialize(GDGameGooglePlayService.this.context);
                isStarted = true;
                GDGameGooglePlayService.this.readSignIn(activity);
            }
        });
    }

    //The cloud

    private void saveSnapshot()
    {
        final String text = this.savedText;
        synchronized (this.lockObject) {
            //Not before the one of the other phone was read, or it would be lost
            if (text == null || !this.isCloudRead || text.equals(this.cloudSavedText)) {
                return;
            }
            this.cloudSavedText = text;
        }
        this.processSnapshot(text);
    }

    /**
     * @param text null to read only
     */
    private void processSnapshot(final String text)
    {
        final Activity activity = this.activity;
        if (activity == null) {
            return;
        }
        final SnapshotsClient snapshotsClient = PlayGames.getSnapshotsClient(activity);
        snapshotsClient.open(SNAPSHOT, true, SnapshotsClient.RESOLUTION_POLICY_HIGHEST_PROGRESS).addOnCompleteListener(new OnCompleteListener<SnapshotsClient.DataOrConflict<Snapshot>>() {
            @Override
            public void onComplete(final Task<SnapshotsClient.DataOrConflict<Snapshot>> task)
            {
                if (!task.isSuccessful() || task.getResult().getData() == null) {
                    logUtil.put(commonStrings.EXCEPTION, GDGameGooglePlayService.this, "open", task.getException());
                    //Again later
                    cloudSavedText = null;

                    return;
                }
                GDGameGooglePlayService.this.processSnapshot(snapshotsClient, task.getResult().getData(), text);
            }
        });
    }

    private void processSnapshot(final SnapshotsClient snapshotsClient, final Snapshot snapshot, final String text)
    {
        try {
            //Another phone can have written since then, the game keeps the most of both
            this.cloudText = new String(snapshot.getSnapshotContents().readFully(), StandardCharsets.ISO_8859_1);
            this.isCloudRead = true;
            if (text == null) {
                snapshotsClient.discardAndClose(snapshot);
                return;
            }
            snapshot.getSnapshotContents().writeBytes(text.getBytes(StandardCharsets.ISO_8859_1));
            final SnapshotMetadataChange.Builder builder = new SnapshotMetadataChange.Builder().setDescription("Achievements: " + this.earned).setProgressValue(this.earned);
            final int cover = this.context.getResources().getIdentifier(COVER, DRAWABLE, this.context.getPackageName());
            if (cover != 0) {
                builder.setCoverImage(BitmapFactory.decodeResource(this.context.getResources(), cover));
            }
            snapshotsClient.commitAndClose(snapshot, builder.build());
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
        }
    }

    //The page

    @Override
    public boolean hasPage()
    {
        //Asked when the menu is made, which is before the start
        return true;
    }

    @Override
    public void showPage()
    {
        final Activity activity = this.activity;
        if (activity == null || !this.isStarted) {
            return;
        }
        activity.runOnUiThread(new Runnable() {
            @Override
            public void run()
            {
                if (isSignedIn) {
                    GDGameGooglePlayService.this.openPage(activity);
                } else {
                    PlayGames.getGamesSignInClient(activity).signIn().addOnCompleteListener(new OnCompleteListener<AuthenticationResult>() {
                        @Override
                        public void onComplete(final Task<AuthenticationResult> task)
                        {
                            isSignedIn = task.isSuccessful() && task.getResult().isAuthenticated();
                            if (isSignedIn) {
                                GDGameGooglePlayService.this.openPage(activity);
                            }
                        }
                    });
                }
            }
        });
    }

    private void openPage(final Activity activity)
    {
        PlayGames.getAchievementsClient(activity).getAchievementsIntent().addOnSuccessListener(new OnSuccessListener<Intent>() {
            @Override
            public void onSuccess(final Intent intent)
            {
                activity.startActivityForResult(intent, PAGE_REQUEST);
            }
        });
    }

    //Thread of the activity

    @Override
    public void onActivityResumed(final Activity activity)
    {
        this.activity = activity;
        if (this.isStarted) {
            this.readSignIn(activity);
        }
    }

    private void readSignIn(final Activity activity)
    {
        PlayGames.getGamesSignInClient(activity).isAuthenticated().addOnCompleteListener(new OnCompleteListener<AuthenticationResult>() {
            @Override
            public void onComplete(final Task<AuthenticationResult> task)
            {
                isSignedIn = task.isSuccessful() && task.getResult().isAuthenticated();
                logUtil.putF("Signed in to Google Play Games: " + isSignedIn, GDGameGooglePlayService.this, commonStrings.PROCESS);
            }
        });
    }

    @Override
    public void onActivityPaused(final Activity activity)
    {
        if (this.isSignedIn) {
            this.saveSnapshot();
        }
    }

    @Override
    public void onActivityDestroyed(final Activity activity)
    {
        if (this.activity == activity) {
            this.activity = null;
        }
    }

    @Override
    public void onActivityCreated(final Activity activity, final Bundle bundle)
    {
    }

    @Override
    public void onActivityStarted(final Activity activity)
    {
    }

    @Override
    public void onActivityStopped(final Activity activity)
    {
    }

    @Override
    public void onActivitySaveInstanceState(final Activity activity, final Bundle bundle)
    {
    }
}
