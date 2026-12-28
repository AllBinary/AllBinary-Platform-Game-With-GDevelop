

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
package org.allbinary.graphics.threed.min3d;

import java.io.BufferedReader;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;


import org.allbinary.game.canvas.GDVariableNames;
import org.allbinary.graphics.threed.world.WorldResources;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonStrings;

/**
 * The achievements of a game from a file, one for all scenes. They follow global variables of the events and what the world counts, and the
 * numbers are kept in a record store
 */
public class GDGameAchievements
{
    private static final GDGameAchievements instance = new GDGameAchievements();

    public static GDGameAchievements getInstance()
    {
        return GDGameAchievements.instance;
    }

    private static final String COMMENT = "#";
    private static final String STORE = "AchievementsV1";

    //The world counts small steps all the time, those can wait
    private static final float SAVE_SECONDS = 4;
    private static final float WORLD_SAVE_SECONDS = 10;

    private final LogUtil logUtil = LogUtil.getInstance();
    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final List<GDGameAchievement> achievementList = new ArrayList<GDGameAchievement>();
    private final List<GDGameAchievement> newsList = new ArrayList<GDGameAchievement>();
    private final List<GDGameCounter> counterList = new ArrayList<GDGameCounter>();
    private final Map<String, GDGameCounter> counterMap = new HashMap<String, GDGameCounter>();

    private boolean isLoaded;
    private boolean isChanged;
    private int earned;
    private GDGameAchievementService gdGameAchievementService = GDGameAchievementService.NULL_OBJECT;
    //Until the numbers are written, below 0 when there is nothing to write
    private float saveSeconds = -1;
    private final GDGameStore gdGameStore = new GDGameStore(STORE);

    private GDGameAchievements()
    {
    }

    /**
     * For a build with a shop, at its start
     */
    public void setService(final GDGameAchievementService gdGameAchievementService)
    {
        this.gdGameAchievementService = gdGameAchievementService;
        if (this.isLoaded) {
            gdGameAchievementService.open(this);
        }
    }

    public GDGameAchievementService getService()
    {
        return this.gdGameAchievementService;
    }

    public void load(final String file)
    {
        if (this.isLoaded) {
            return;
        }
        this.isLoaded = true;
        try {
            final BufferedReader reader = new WorldResources().getReader(file);
            String line = reader.readLine();
            while (line != null) {
                if (line.length() > 0 && !line.startsWith(COMMENT)) {
                    this.achievementList.add(new GDGameAchievement(line, this));
                }
                line = reader.readLine();
            }
            reader.close();
            this.read(this.gdGameStore.read());
            final int size = this.achievementList.size();
            for (int index = 0; index < size; index++) {
                //Those of the games before are no news
                if (this.achievementList.get(index).check()) {
                    this.earned++;
                }
            }
            this.gdGameAchievementService.open(this);
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.LOAD, e);
        }
    }

    /**
     * Takes the numbers of another device where they are higher
     *
     * @param text as the service got it in save
     */
    public void merge(final String text)
    {
        if (!this.readMost(text)) {
            return;
        }
        final int size = this.achievementList.size();
        for (int index = 0; index < size; index++) {
            final GDGameAchievement achievement = this.achievementList.get(index);
            if (achievement.check()) {
                this.earned++;
                this.gdGameAchievementService.earn(achievement);
            }
        }
        this.saveSeconds = SAVE_SECONDS;
    }

    GDGameCounter getCounter(final String name)
    {
        GDGameCounter counter = this.counterMap.get(name);
        if (counter == null) {
            counter = new GDGameCounter(name);
            this.counterMap.put(name, counter);
            this.counterList.add(counter);
        }
        return counter;
    }

    public void add(final String name, final float amount)
    {
        if (this.getCounter(name).add(amount)) {
            this.change(WORLD_SAVE_SECONDS);
        }
    }

    public void setMost(final String name, final int amount)
    {
        if (this.getCounter(name).setMost(amount)) {
            this.change(WORLD_SAVE_SECONDS);
        }
    }

    private void change(final float seconds)
    {
        this.isChanged = true;
        this.saveSeconds = this.saveSeconds < 0 ? seconds : Math.min(this.saveSeconds, seconds);
    }

    /**
     * Looks at the global variables of the events
     */
    public void follow(final GDVariableNames globals)
    {
        final int size = this.counterList.size();
        for (int index = 0; index < size; index++) {
            final GDGameCounter counter = this.counterList.get(index);
            if (counter.counted || counter.best) {
                Object value = globals.getVariableByName(counter.name);
                if (!(value instanceof Integer)) {
                    value = globals.getVariableByName(counter.getShortName());
                }
                if (value instanceof Integer && counter.follow(((Integer) value).intValue())) {
                    this.change(SAVE_SECONDS);
                }
            }
        }
        if (this.isChanged) {
            this.isChanged = false;
            this.check();
        }
    }

    private void check()
    {
        final int size = this.achievementList.size();
        for (int index = 0; index < size; index++) {
            final GDGameAchievement achievement = this.achievementList.get(index);
            if (achievement.check()) {
                this.earned++;
                this.newsList.add(achievement);
                this.gdGameAchievementService.earn(achievement);
                this.change(SAVE_SECONDS);
            }
        }
        this.isChanged = false;
    }

    public void processTick(final float seconds)
    {
        if (this.saveSeconds >= 0) {
            this.saveSeconds -= seconds;
            if (this.saveSeconds < 0) {
                this.save();
            }
        }
        this.gdGameAchievementService.processTick(seconds);
    }

    /**
     * Those that are earned and were not shown yet, the first one first
     */
    public List<GDGameAchievement> getNewsList()
    {
        return this.newsList;
    }

    public List<GDGameAchievement> getAchievementList()
    {
        return this.achievementList;
    }

    public int getEarned()
    {
        return this.earned;
    }

    private void read(final String text)
    {
        final String[] entryArray = text.split(";");
        for (int index = 0; index < entryArray.length; index++) {
            final int middle = entryArray[index].indexOf('=');
            if (middle > 0) {
                this.getCounter(entryArray[index].substring(0, middle)).setValue(Integer.parseInt(entryArray[index].substring(middle + 1)));
            }
        }
    }

    private boolean readMost(final String text)
    {
        boolean isMore = false;
        final String[] entryArray = text.split(";");
        for (int index = 0; index < entryArray.length; index++) {
            final int middle = entryArray[index].indexOf('=');
            if (middle > 0 && this.getCounter(entryArray[index].substring(0, middle)).setMost(Integer.parseInt(entryArray[index].substring(middle + 1)))) {
                isMore = true;
            }
        }
        return isMore;
    }

    private void save()
    {
        final StringMaker stringMaker = new StringMaker();
        final int size = this.counterList.size();
        for (int index = 0; index < size; index++) {
            final GDGameCounter counter = this.counterList.get(index);
            if (counter.getValue() != 0) {
                stringMaker.append(counter.name).append("=").append(Integer.toString(counter.getValue())).append(";");
            }
        }
        final String text = stringMaker.toString();
        this.gdGameStore.write(text);
        this.gdGameAchievementService.save(text);
    }
}
