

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

    public ActorPart[] partArray = new ActorPart[0];

    public GDGameWorldModel(final float scale, final float height)
    {
        this.scale = scale;
        this.height = height;
    }

    public BasicArrayList getLayerList()
    {
        return BasicArrayListUtil.getInstance().getImmutableInstance();
    }
}
