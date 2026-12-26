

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
import org.allbinary.graphics.threed.world.WorldSwimmer;

/**
 * An animal that hunts in the lake of one kind of land
 */
public class GDGameWorldSwimmer
{
    public final WorldSwimmer worldSwimmer;
    public final ActorRig actorRig;
    public final String animal;
    //True for the oasis and the canyon, false for the forest
    public final boolean dryLand;
    //From the middle of the animal to its mouth
    public final float reach;
    //1 for the first animal of the settings, 2 for the second. The same for all that are like it
    public final int kind;
    public final int firstLevel;
    //One more like it from each of these levels on, and how many there are
    public int[] moreLevelArray = new int[0];
    public int more;

    public GDGameWorldSwimmer(final WorldSwimmer worldSwimmer, final ActorRig actorRig, final String animal, final boolean dryLand, final float reach,
        final int kind, final int firstLevel)
    {
        this.worldSwimmer = worldSwimmer;
        this.actorRig = actorRig;
        this.animal = animal;
        this.dryLand = dryLand;
        this.reach = reach;
        this.kind = kind;
        this.firstLevel = firstLevel;
    }
}
