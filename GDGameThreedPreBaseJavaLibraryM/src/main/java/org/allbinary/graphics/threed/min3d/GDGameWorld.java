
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

import org.allbinary.graphics.threed.min3d.renderer.WorldRenderer;
import org.allbinary.graphics.threed.min3d.renderer.WorldRendererFactory;

/**
 * Something around the objects of a scene that is not in the layout, for example a forest. A camera setup without one has the null object.
 */

public class GDGameWorld
{
    public static final GDGameWorld NULL_OBJECT = new GDGameWorld();

    protected GDGameWorld()
    {
    }

    /**
     * The scene starts: load and show it, or show nothing.
     */
    public void open() throws Exception
    {
        WorldRendererFactory.getInstance().set(WorldRenderer.NULL_OBJECT);
    }

    public void processTick(final float seconds)
    {
    }

    /**
     * @param cameraDistance behind what the camera looks at
     * @param cameraHeight above it
     * @param targetHeight of the point the camera looks at above the object
     * @param positionArray gets the wanted place of the camera
     * @param targetArray gets the place it looks at
     * @return false if the camera has to find its own place
     */
    public boolean getCamera(final float cameraDistance, final float cameraHeight, final float targetHeight, final float[] positionArray, final float[] targetArray)
    {
        return false;
    }
}
