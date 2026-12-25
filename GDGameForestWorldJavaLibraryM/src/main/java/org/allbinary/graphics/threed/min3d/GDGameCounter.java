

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

/**
 * A number that the achievements look at. It only grows, and is kept between games
 */
public class GDGameCounter
{
    //A global variable of the events with this start is counted, whatever it is set back to
    private static final String COUNT = "count_";
    //The most a global variable ever was
    private static final String BEST = "best_";

    public final String name;
    public final boolean counted;
    public final boolean best;

    private int value;
    //Of the global variable
    private int last;
    //Less than one, until it is
    private float part;

    public GDGameCounter(final String name)
    {
        this.name = name;
        this.counted = name.startsWith(COUNT);
        this.best = name.startsWith(BEST);
    }

    /**
     * @return the name of the global variable without the start that says that the most counts
     */
    public String getShortName()
    {
        return this.best ? this.name.substring(BEST.length()) : this.name;
    }

    public int getValue()
    {
        return this.value;
    }

    public void setValue(final int value)
    {
        this.value = value;
    }

    /**
     * @return whether the whole number is another one now
     */
    public boolean add(final float amount)
    {
        this.part += amount;
        final int whole = (int) this.part;
        this.part -= whole;
        this.value += whole;
        return whole != 0;
    }

    public boolean setMost(final int amount)
    {
        if (amount <= this.value) {
            return false;
        }
        this.value = amount;
        return true;
    }

    /**
     * @param variable the global variable as it is now
     */
    public boolean follow(final int variable)
    {
        if (this.best) {
            return this.setMost(variable);
        }
        //Less than before: it began again at 0
        final int more = variable < this.last ? variable : variable - this.last;
        this.last = variable;
        this.value += more;
        return more != 0;
    }
}
