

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
import org.allbinary.graphics.threed.world.WorldProwler;
import org.allbinary.graphics.threed.world.WorldProwlerMotion;

/**
 * An animal on the ground that hunts the walker, with its model
 */
public class GDGameWorldProwler
{
    //It is where dryLand says
    public static final int ANY_LAND = -1;

    public final WorldProwler worldProwler;
    public final ActorRig actorRig;
    public final WorldProwlerMotion worldProwlerMotion;
    public final String animal;
    //In the oasis and the canyon, not in the forest
    public final boolean dryLand;
    //From the middle of the animal to its mouth
    public final float reach;
    public final int firstLevel;
    //From this level on it is there after something was brought home, the same as firstLevel when it does not come early
    public int earlyLevel;
    public boolean isPresent;
    //1 for the first animal of the settings, 2 for the second. The same for all that are like it
    public final int kind;
    //It gets harder from this level on
    public final int hardFromLevel;
    //One more like it from each of these levels on, and how many there are
    public int[] moreLevelArray = new int[0];
    public int more;
    //The only land of ForestWorld where it is
    public int land = ANY_LAND;

    public GDGameWorldProwler(final WorldProwler worldProwler, final ActorRig actorRig, final String animal, final boolean dryLand, final int firstLevel, final float reach,
        final int kind, final int hardFromLevel)
    {
        this.worldProwler = worldProwler;
        this.actorRig = actorRig;
        this.worldProwlerMotion = new WorldProwlerMotion(actorRig, animal);
        this.animal = animal;
        this.dryLand = dryLand;
        this.reach = reach;
        this.firstLevel = firstLevel;
        this.earlyLevel = firstLevel;
        this.kind = kind;
        this.hardFromLevel = hardFromLevel;
    }
}
