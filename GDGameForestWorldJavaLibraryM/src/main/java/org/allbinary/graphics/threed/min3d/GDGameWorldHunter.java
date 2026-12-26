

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

import org.allbinary.graphics.threed.world.ActorRig;
import org.allbinary.graphics.threed.world.WorldHunter;

/**
 * An animal that hunts the walker from the air
 */
public class GDGameWorldHunter
{
    private static final float NOON = 12;

    public final WorldHunter worldHunter;
    public final ActorRig actorRig;
    public final String animal;
    public final int firstLevel;
    //1 for the first bird of the settings, 2 for the second. The same for all that are like it
    public final int kind;
    //Lands of ForestWorld where it hunts, all when there are none
    public int[] landArray = new int[0];
    //Hours of the day when it hunts, over midnight when the first one is later. The whole day when both are the same
    public float startHour;
    public float endHour;
    //It is there now, or on its way
    public boolean isPresent;
    //One more like it from each of these levels on, and how many there are
    public int[] moreLevelArray = new int[0];
    public int more;

    public GDGameWorldHunter(final WorldHunter worldHunter, final ActorRig actorRig, final String animal, final int firstLevel, final int kind)
    {
        this.worldHunter = worldHunter;
        this.actorRig = actorRig;
        this.animal = animal;
        this.firstLevel = firstLevel;
        this.kind = kind;
    }

    /**
     * Takes over when and where the first one of its kind hunts
     */
    public void setTimes(final GDGameWorldHunter other)
    {
        this.landArray = other.landArray;
        this.startHour = other.startHour;
        this.endHour = other.endHour;
    }

    public boolean isInLand(final int land)
    {
        for (int index = 0; index < this.landArray.length; index++) {
            if (this.landArray[index] == land) {
                return true;
            }
        }
        return this.landArray.length == 0;
    }

    /**
     * @param hour below 0 when there is no time of day
     */
    public boolean isAwake(final float hour)
    {
        final float now = hour < 0 ? NOON : hour;
        return this.startHour == this.endHour || (this.startHour < this.endHour ? now >= this.startHour && now < this.endHour : now >= this.startHour || now < this.endHour);
    }
}
