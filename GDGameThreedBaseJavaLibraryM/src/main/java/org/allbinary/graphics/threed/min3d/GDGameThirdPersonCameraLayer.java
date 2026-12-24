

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
import min3d.vos.Number3d;

import org.allbinary.game.layer.CameraLayer;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.tick.TickableInterface;
import org.allbinary.graphics.Rectangle;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.util.BasicArrayList;
import org.allbinary.view.ViewPositionBase;

/**
 * Stays behind and above the first layer of the target list of the camera setup and looks at it.
 * A GDevelop object at x, y, zOrder is drawn at -x, zOrder, -y.
 *
 * @author User
 */
public class GDGameThirdPersonCameraLayer
extends CameraLayer
implements TickableInterface
{
    private final GDGameCameraSetup gdGameCameraSetup;

    //The smooth setting is the portion for one of this many ticks in a second.
    private static final float TICKS = 60;
    //A pause, for example while loading, does not move everything at once.
    private static final float MAX_SECONDS = 0.1f;

    private final float[] positionArray = new float[3];
    private final float[] targetArray = new float[3];

    private boolean isPlaced;
    private long lastTime = System.nanoTime();
    private float seconds;

    public GDGameThirdPersonCameraLayer(final Camera camera, final Rectangle rectangle, final ViewPositionBase viewPosition,
        final GDGameCameraSetup gdGameCameraSetup)
    {
        super(camera, rectangle, viewPosition, 0, 0, 0);

        this.gdGameCameraSetup = gdGameCameraSetup;
    }

    @Override
    public void updateCamera()
    {
        if (this.gdGameCameraSetup.getWorld().getCamera(this.gdGameCameraSetup.distance, this.gdGameCameraSetup.height, this.gdGameCameraSetup.targetHeight, this.positionArray, this.targetArray)) {
            this.place(this.positionArray[0], this.positionArray[1], this.positionArray[2], this.targetArray[0], this.targetArray[1], this.targetArray[2]);
            return;
        }

        final BasicArrayList targetList = this.gdGameCameraSetup.getTargetList();
        if (targetList.size() == 0) {
            return;
        }

        final GDGameLayer gdGameLayer = (GDGameLayer) targetList.get(0);
        final double angle = Math.toRadians(gdGameLayer.gdObject.Angle());

        final float x = -gdGameLayer.getXP();
        final float y = gdGameLayer.gdObject.zOrder + this.gdGameCameraSetup.targetHeight;
        final float z = -gdGameLayer.getYP();

        final float cameraX = x + ((float) Math.cos(angle) * this.gdGameCameraSetup.distance);
        final float cameraY = y + this.gdGameCameraSetup.height;
        final float cameraZ = z + ((float) Math.sin(angle) * this.gdGameCameraSetup.distance);

        this.place(cameraX, cameraY, cameraZ, x, y, z);
    }

    private void place(final float cameraX, final float cameraY, final float cameraZ, final float x, final float y, final float z) {
        final Camera camera = this.getCamera();
        final Number3d targetNumber3d = camera.target.getPosition();
        //The first time the camera jumps to its place, afterwards it glides.
        final float portion = this.isPlaced ? 1.0f - (float) Math.pow(1.0f - this.gdGameCameraSetup.smooth, this.seconds * TICKS) : 1.0f;
        this.isPlaced = true;

        this.glide(camera.position, cameraX, cameraY, cameraZ, portion);
        this.glide(targetNumber3d, x, y, z, Math.min(1.0f, portion * 2));
    }

    private void glide(final Number3d number3d, final float x, final float y, final float z, final float portion) {
        number3d.x += (x - number3d.x) * portion;
        number3d.y += (y - number3d.y) * portion;
        number3d.z += (z - number3d.z) * portion;
    }

    @Override
    public void processTick(final AllBinaryLayerManager allBinaryLayerManager) throws Exception
    {
        final long time = System.nanoTime();
        this.seconds = Math.min(MAX_SECONDS, (time - this.lastTime) / 1000000000.0f);
        this.lastTime = time;
        this.gdGameCameraSetup.getWorld().processTick(this.seconds);
        this.updateCamera();
    }

    @Override
    public boolean implmentsTickableInterface()
    {
        return true;
    }
}
