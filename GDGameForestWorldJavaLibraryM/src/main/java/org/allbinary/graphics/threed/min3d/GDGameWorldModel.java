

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

import org.allbinary.graphics.threed.world.ActorPart;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListUtil;

/**
 * A mesh that the forest draws at the place of every layer of an object
 */
public class GDGameWorldModel
{
    //Engine units per unit of the mesh
    public final float scale;
    //Of the origin of the mesh above the ground
    public final float height;
    //Shows where something is: turns, moves up and down, shines, and is larger far away
    public final boolean pointer;

    public static final int NO_GUIDE = 0;
    public static final int GUIDE_NEAREST = 1;
    public static final int GUIDE_NEST = 2;

    public ActorPart[] partArray = new ActorPart[0];
    //False until the layers of a new scene are moved to clear places
    boolean isPlaced;
    //Over the walker, only of a pointer
    public ActorPart guidePart;
    //Over the nest while the guide shows the way there, only of a pointer
    public ActorPart nestPart;

    public GDGameWorldModel(final float scale, final float height)
    {
        this(scale, height, false);
    }

    public GDGameWorldModel(final float scale, final float height, final boolean pointer)
    {
        this.scale = scale;
        this.height = height;
        this.pointer = pointer;
    }

    /**
     * @return how near the walker has to be to see a pointer, in engine units
     */
    public float getReach()
    {
        return Float.MAX_VALUE;
    }

    /**
     * @return factor of the scale and the height; only of the height for a pointer, so it stays above
     */
    public float getSize()
    {
        return 1;
    }

    /**
     * @return true when it shines and turns its front to the walker, like a halo
     */
    public boolean isHalo()
    {
        return false;
    }

    /**
     * @return space to the next trunk, stone or log in engine units; layers without it are moved when the scene starts. 0 leaves them.
     */
    public float getRoom()
    {
        return 0;
    }

    /**
     * @return where the pointer over the walker shows to
     */
    public int getGuide()
    {
        return NO_GUIDE;
    }

    public BasicArrayList getLayerList()
    {
        return BasicArrayListUtil.getInstance().getImmutableInstance();
    }
}
