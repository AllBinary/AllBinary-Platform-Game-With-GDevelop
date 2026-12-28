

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

import org.allbinary.logic.string.StringMaker;

/**
 * A goal: a counter that has to reach an amount
 */
public class GDGameAchievement
{
    private static final int SUM = 0;
    private static final int ALL = 1;
    private static final int ANY = 2;
    private static final String ALL_START = "all:";
    private static final String ANY_START = "any:";
    private static final String KEY_START = "ACH";
    private static final String KEY_SEPARATOR = "_";

    public final String name;
    public final String text;
    //1 bronze, 2 silver, 3 gold
    public final int medal;
    public final int amount;

    private final int kind;
    private final GDGameCounter[] counterArray;
    private boolean earned;

    /**
     * @param line counters, amount, medal, name and text with | between them. The counters are one name, or all: or any: and names with commas:
     * all counts how many of them are not 0, any takes the largest
     */
    public GDGameAchievement(final String line, final GDGameAchievements gdGameAchievements)
    {
        final String[] partArray = line.split("\\|");
        final String counters = partArray[0];
        this.amount = Integer.parseInt(partArray[1]);
        this.medal = Integer.parseInt(partArray[2]);
        this.name = partArray[3];
        this.text = partArray[4];
        this.kind = counters.startsWith(ALL_START) ? ALL : counters.startsWith(ANY_START) ? ANY : SUM;
        final String[] nameArray = (this.kind == SUM ? counters : counters.substring(ALL_START.length())).split(",");
        this.counterArray = new GDGameCounter[nameArray.length];
        for (int index = 0; index < nameArray.length; index++) {
            this.counterArray[index] = gdGameAchievements.getCounter(nameArray[index]);
        }
    }

    public int getValue()
    {
        int value = 0;
        for (int index = 0; index < this.counterArray.length; index++) {
            final int next = this.counterArray[index].getValue();
            if (this.kind == ANY) {
                value = Math.max(value, next);
            } else {
                value += this.kind == ALL ? Math.min(1, next) : next;
            }
        }
        return Math.min(this.amount, value);
    }

    /**
     * @return the name for a shop, ACH_ and the words of the name with _ between them
     */
    public String getKey()
    {
        final StringMaker stringMaker = new StringMaker().append(KEY_START);
        final String upperName = this.name.toUpperCase();
        final int size = upperName.length();
        boolean isWord = false;
        for (int index = 0; index < size; index++) {
            final char letter = upperName.charAt(index);
            final boolean isLetter = (letter >= 'A' && letter <= 'Z') || (letter >= '0' && letter <= '9');
            if (isLetter) {
                if (!isWord) {
                    stringMaker.append(KEY_SEPARATOR);
                }
                stringMaker.append(upperName.substring(index, index + 1));
            }
            isWord = isLetter;
        }
        return stringMaker.toString();
    }

    public boolean isEarned()
    {
        return this.earned;
    }

    /**
     * @return true for the one time in which it is earned
     */
    boolean check()
    {
        if (this.earned || this.getValue() < this.amount) {
            return false;
        }
        this.earned = true;
        return true;
    }
}
