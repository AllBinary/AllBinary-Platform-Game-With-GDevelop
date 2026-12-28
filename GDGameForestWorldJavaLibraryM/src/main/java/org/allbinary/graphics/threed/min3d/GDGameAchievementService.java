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

import javax.microedition.lcdui.Command;

import org.allbinary.logic.string.StringUtil;

/**
 * What a shop like Steam or Google Play does with the achievements. This one does nothing: it is the one of every build without a shop, so
 * the game itself needs none
 */
public class GDGameAchievementService
{
    public static final GDGameAchievementService NULL_OBJECT = new GDGameAchievementService(StringUtil.getInstance().EMPTY_STRING);

    private final String label;
    //Opens the page of the shop. Made when the menu asks for it, because a shop starts before the screen is there
    private Command[] commandArray = {};

    protected GDGameAchievementService(final String label)
    {
        this.label = label;
    }

    public Command getCommand()
    {
        if (this.commandArray.length == 0) {
            this.commandArray = new Command[] {new Command(this.label, StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)};
        }
        return this.commandArray[0];
    }

    /**
     * @return true when the shop has a page with the achievements that can be opened now
     */
    public boolean hasPage()
    {
        return false;
    }

    public void showPage()
    {
    }

    /**
     * The achievements and what was reached in the games before are known now
     */
    public void open(final GDGameAchievements gdGameAchievements)
    {
    }

    public void earn(final GDGameAchievement gdGameAchievement)
    {
    }

    /**
     * @param text all numbers, as they were written
     */
    public void save(final String text)
    {
    }

    /**
     * All calls but showPage come from the thread of the game
     */
    public void processTick(final float seconds)
    {
    }
}
