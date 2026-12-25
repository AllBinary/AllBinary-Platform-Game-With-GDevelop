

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

import java.util.List;

import org.allbinary.game.canvas.GDVariableNames;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListUtil;

/**
 * What a scene shows of the achievements: a message for each new one, and pages with all of them. The generated camera setup overrides the
 * methods with the objects and variables named in the settings; a scene without achievements has the null object
 */
public class GDGameAchievementScene
{
    public static final GDGameAchievementScene NULL_OBJECT = new GDGameAchievementScene() {
        @Override
        public void open()
        {
        }

        @Override
        public void processTick(final float seconds)
        {
        }

        @Override
        public boolean isCounting()
        {
            return false;
        }
    };

    private static final String BLANK = " ";
    private static final String PAGE = "page";
    private static final String OF = " / ";
    //Scene variables: the medal of a row has the number of the row after it, 0 no medal yet, 4 no achievement in this row
    private static final String MEDAL = "medal_";
    private static final String CHANGED = "medals_changed";
    private static final String NEWS = "news";
    //The medal beside the message, 0 while there is none
    private static final String NEWS_MEDAL = "news_medal";
    private static final int EMPTY = 4;

    private static final float LOOK_SECONDS = .25f;
    private static final float MESSAGE_SECONDS = 3.5f;

    private static final BasicArrayList[] NO_ROWS = {};

    private final GDGameAchievements gdGameAchievements = GDGameAchievements.getInstance();

    private float lookSeconds;
    private float messageSeconds;
    private int shownPage;

    protected String getFile()
    {
        return BLANK;
    }

    protected GDVariableNames getGlobals()
    {
        throw new RuntimeException();
    }

    protected GDVariableNames getScene()
    {
        throw new RuntimeException();
    }

    //Text objects

    protected BasicArrayList getMessageList()
    {
        return BasicArrayListUtil.getInstance().getImmutableInstance();
    }

    protected BasicArrayList getSummaryList()
    {
        return BasicArrayListUtil.getInstance().getImmutableInstance();
    }

    protected BasicArrayList[] getNameArray()
    {
        return NO_ROWS;
    }

    protected BasicArrayList[] getTextArray()
    {
        return NO_ROWS;
    }

    public boolean isCounting()
    {
        return true;
    }

    public void open()
    {
        this.shownPage = 0;
        this.lookSeconds = 0;
        this.messageSeconds = 0;
    }

    public void add(final String counter, final float amount)
    {
        this.gdGameAchievements.add(counter, amount);
    }

    public void setMost(final String counter, final int amount)
    {
        this.gdGameAchievements.setMost(counter, amount);
    }

    public void processTick(final float seconds)
    {
        this.gdGameAchievements.load(this.getFile());
        this.lookSeconds -= seconds;
        if (this.lookSeconds < 0) {
            this.lookSeconds = LOOK_SECONDS;
            this.gdGameAchievements.follow(this.getGlobals());
        }
        this.gdGameAchievements.processTick(seconds);
        this.showNews(seconds);
        if (this.getNameArray().length > 0) {
            this.showPage();
        }
    }

    private void showNews(final float seconds)
    {
        final BasicArrayList messageList = this.getMessageList();
        if (messageList.size() == 0) {
            return;
        }
        if (this.messageSeconds > 0) {
            this.messageSeconds -= seconds;
            if (this.messageSeconds <= 0) {
                this.setText(messageList, BLANK);
                this.getScene().setVariableByName(NEWS_MEDAL, Integer.valueOf(0));
            }
            return;
        }
        final List<GDGameAchievement> newsList = this.gdGameAchievements.getNewsList();
        if (newsList.size() > 0) {
            this.messageSeconds = MESSAGE_SECONDS;
            final GDGameAchievement achievement = newsList.remove(0);
            this.setText(messageList, achievement.name);
            this.getScene().setVariableByName(NEWS_MEDAL, Integer.valueOf(achievement.medal));
            this.getScene().setVariableByName(NEWS, Integer.valueOf(1));
        }
    }

    /**
     * The events change the number of the page, too low or too high goes round
     */
    private void showPage()
    {
        final BasicArrayList[] nameArray = this.getNameArray();
        final BasicArrayList[] textArray = this.getTextArray();
        final List<GDGameAchievement> achievementList = this.gdGameAchievements.getAchievementList();
        final GDVariableNames scene = this.getScene();
        final Object variable = scene.getVariableByName(PAGE);
        if (!(variable instanceof Integer) || nameArray[0].size() == 0) {
            return;
        }
        final int size = achievementList.size();
        final int pages = Math.max(1, (size + nameArray.length - 1) / nameArray.length);
        int page = ((Integer) variable).intValue();
        if (page == this.shownPage) {
            return;
        }
        page = page < 1 ? pages : page > pages ? 1 : page;
        this.shownPage = page;
        scene.setVariableByName(PAGE, Integer.valueOf(page));
        for (int row = 0; row < nameArray.length; row++) {
            final int index = (page - 1) * nameArray.length + row;
            int medal = EMPTY;
            String name = BLANK;
            String text = BLANK;
            if (index < size) {
                final GDGameAchievement achievement = achievementList.get(index);
                medal = achievement.isEarned() ? achievement.medal : 0;
                name = achievement.name;
                text = achievement.text;
                if (!achievement.isEarned() && achievement.amount > 1) {
                    name = new StringMaker().append(name).append("  ").append(Integer.toString(achievement.getValue())).append(OF).append(Integer.toString(achievement.amount)).toString();
                }
            }
            this.setText(nameArray[row], name);
            this.setText(textArray[row], text);
            scene.setVariableByName(new StringMaker().append(MEDAL).append(Integer.toString(row)).toString(), Integer.valueOf(medal));
        }
        this.setText(this.getSummaryList(), new StringMaker().append("Achievements ").append(Integer.toString(this.gdGameAchievements.getEarned())).append(OF).append(Integer.toString(size))
            .append(", page ").append(Integer.toString(page)).append(OF).append(Integer.toString(pages)).toString());
        scene.setVariableByName(CHANGED, Integer.valueOf(1));
    }

    private void setText(final BasicArrayList layerList, final String text)
    {
        final int size = layerList.size();
        for (int index = 0; index < size; index++) {
            ((GDGameLayer) layerList.get(index)).setText(text);
        }
    }
}
