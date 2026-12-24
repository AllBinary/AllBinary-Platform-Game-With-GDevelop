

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

import min3d.vos.Camera;
import min3d.vos.CameraSetup;

import org.allbinary.game.layer.CameraLayer;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

public class GDGameCameraSetup extends CameraSetup
{
    public static String NONE = "none";
    public static String SIMPLE = "simple";
    public static String FOLLOW = "follow";
    public static String THIRDPERSON = "thirdperson";
    
    static final BasicArrayList EMPTY_LIST = new BasicArrayListD();

    public final String type;

    //Used by the thirdperson type
    public float distance = 300;
    public float height = 100;
    public float targetHeight = 50;
    //Portion of the way to the wanted place that the camera moves with each tick.
    public float smooth = 0.1f;
    
    protected GDGameCameraSetup(final String type)
    {
        this.type = type;
    }
    
    public void processTarget(final CameraLayer cameraLayer, final Camera camera) {
    }
    
    /**
     * The layers of the object the thirdperson camera looks at. The list may be empty until the scene creates the object.
     */
    public BasicArrayList getTargetList() {
        return GDGameCameraSetup.EMPTY_LIST;
    }

    /**
     * What is around the objects of the scene
     */
    public GDGameWorld getWorld() {
        return GDGameWorld.NULL_OBJECT;
    }

    public int SceneWindowWidth() {
        return GameTickDisplayInfoSingleton.getInstance().getLastWidth();
    }

    public int SceneWindowHeight() {
        return GameTickDisplayInfoSingleton.getInstance().getLastHeight();
    }
               
}
    
