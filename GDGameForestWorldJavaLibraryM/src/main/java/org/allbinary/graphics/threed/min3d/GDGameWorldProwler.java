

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

/**
 * An animal on the ground that hunts the walker, with its model
 */
public class GDGameWorldProwler
{
    public final WorldProwler worldProwler;
    public final ActorRig actorRig;
    public final String animal;
    //In the oasis and the canyon, not in the forest
    public final boolean dryLand;
    //From the middle of the animal to its mouth
    public final float reach;
    public final int firstLevel;

    public GDGameWorldProwler(final WorldProwler worldProwler, final ActorRig actorRig, final String animal, final boolean dryLand, final int firstLevel, final float reach)
    {
        this.worldProwler = worldProwler;
        this.actorRig = actorRig;
        this.animal = animal;
        this.dryLand = dryLand;
        this.reach = reach;
        this.firstLevel = firstLevel;
    }
}
