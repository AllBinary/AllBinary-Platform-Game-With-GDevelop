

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

import java.util.ArrayList;
import java.util.List;

import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.graphics.threed.min3d.renderer.WorldRendererFactory;
import org.allbinary.graphics.threed.world.Actor;
import org.allbinary.graphics.threed.world.ActorPart;
import org.allbinary.graphics.threed.world.ActorRig;
import org.allbinary.graphics.threed.world.ForestWorld;
import org.allbinary.graphics.threed.world.ForestWorldRenderer;
import org.allbinary.graphics.threed.world.MatrixUtil;
import org.allbinary.graphics.threed.world.MeshData;
import org.allbinary.graphics.threed.world.ObjMeshReader;
import org.allbinary.graphics.threed.world.TreeTrunk;
import org.allbinary.graphics.threed.world.WorldHunter;
import org.allbinary.graphics.threed.world.WorldResources;
import org.allbinary.graphics.threed.world.WorldWalker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListUtil;

/**
 * The forest and the animals in it. The events of the layout decide what happens and set the scene variables that the walker follows; this
 * class moves the walker over ground and trunks and writes its place back into the GDevelop object, so the collisions of the layout work.
 */
public class GDGameForestWorld extends GDGameWorld
{
    private static final String FOREST = "forest";
    private static final String IDLE = "idle";
    private static final String RUN = "run";
    private static final String CLIMB = "climb";
    private static final String LEAP = "leap";
    private static final String GLIDE = "glide";
    private static final String FLAP = "flap";
    private static final String DIVE = "dive";

    //The leap clip crouches until here and lands from here on
    private static final float LEAP_START = .25f;
    private static final float LEAP_END = .6f;
    //So far from the opening of the nest, up or down and to the middle of the trunk
    private static final float NEST_HEIGHT = 90;
    private static final float NEST_DISTANCE = 100;
    //So much higher the camera looks while a hunter comes
    private static final float HUNTER_LOOK = 13;

    private static final float STANDING = 12;
    //The feet can not go faster than this
    private static final float MAX_RATE = 3;

    //One forest for all scenes; each scene has its own animals.
    private static final WorldResources WORLD_RESOURCES = new WorldResources();
    private static final ForestWorld FOREST_WORLD = new ForestWorld();
    private static final ForestWorldRenderer FOREST_WORLD_RENDERER = new ForestWorldRenderer(FOREST_WORLD, WORLD_RESOURCES);

    private final WorldResources worldResources = GDGameForestWorld.WORLD_RESOURCES;
    private final ForestWorld forestWorld = GDGameForestWorld.FOREST_WORLD;
    private final ForestWorldRenderer forestWorldRenderer = GDGameForestWorld.FOREST_WORLD_RENDERER;
    private final List<Actor> actorList = new ArrayList<Actor>();

    private final List<GDGameWorldModel> modelList = new ArrayList<GDGameWorldModel>();

    private final float[] matrixArray = new float[MatrixUtil.SIZE];

    private WorldWalker worldWalker;
    private ActorRig walkerRig;
    private WorldHunter worldHunter;
    private ActorRig hunterRig;
    private boolean isLoaded;
    private boolean isPlaced;

    protected GDGameForestWorld()
    {
    }

    //The generated camera setup overrides these with the object and the scene variables named in the settings.

    protected BasicArrayList getWalkerList()
    {
        return BasicArrayListUtil.getInstance().getImmutableInstance();
    }

    protected float getForward()
    {
        return 0;
    }

    protected float getTurn()
    {
        return 0;
    }

    protected boolean isLeap()
    {
        return false;
    }

    /**
     * The scene plays by itself, and the engine measures it to choose the graphics mode
     */
    protected boolean isDemo()
    {
        return false;
    }

    //These write scene variables for the events of the layout.

    protected void setNest(final boolean isAtNest)
    {
    }

    /**
     * @param surface what the walker is on: 0 the ground, 1 a tree, 2 in the air
     */
    protected void setSurface(final int surface)
    {
    }

    protected void setHunting(final boolean isHunting)
    {
    }

    protected void setCaught()
    {
    }

    /**
     * Load the animals with addWalker, addHunter and addModel
     */
    protected void load() throws Exception
    {
    }

    protected void addWalker(final String animal, final String texture, final float size, final float runSpeed, final float climbSpeed,
        final float turnSpeed, final float leapSpeed, final float furLength, final int furShells, final float furDensity, final float furDroop) throws Exception
    {
        this.worldWalker = new WorldWalker(this.forestWorld, size, runSpeed, climbSpeed, turnSpeed, leapSpeed);
        final ActorRig actorRig = new ActorRig(this.worldResources, animal, texture);
        actorRig.getActor().setFur(furLength, furShells, furDensity, furDroop);
        this.walkerRig = actorRig;
        this.actorList.add(actorRig.getActor());
    }

    protected void addHunter(final String animal, final String texture, final float speed, final float diveSpeed, final float patience, final float rest) throws Exception
    {
        this.worldHunter = new WorldHunter(this.forestWorld, speed, diveSpeed, patience, rest);
        this.hunterRig = new ActorRig(this.worldResources, animal, texture);
        this.hunterRig.getActor().setCutout(true);
        this.actorList.add(this.hunterRig.getActor());
    }

    /**
     * Draws a mesh for every layer of the model
     * @param total the most of them at the same time
     */
    protected void addModel(final GDGameWorldModel model, final String mesh, final String texture, final int total) throws Exception
    {
        final MeshData meshData = new ObjMeshReader(this.worldResources).read(mesh, 0);
        final ActorPart[] partArray = new ActorPart[total];
        for (int index = 0; index < total; index++) {
            partArray[index] = new ActorPart(meshData);
            partArray[index].setVisible(false);
        }
        model.partArray = partArray;
        this.modelList.add(model);
        this.actorList.add(new Actor(texture, partArray));
    }

    @Override
    public void open() throws Exception
    {
        if (!this.isLoaded) {
            try {
                this.forestWorld.load(this.worldResources);
                this.load();
            } catch (Exception e) {
                throw new Exception("The forest of the game could not be loaded, a file of the raw or drawable folder is probably missing in the resource jar: " + e.getMessage(), e);
            }
            WorldRendererFactory.getInstance().add(FOREST, this.forestWorldRenderer);
            this.isLoaded = true;
        }
        this.isPlaced = false;
        this.forestWorldRenderer.setActors(this.actorList);
        this.forestWorldRenderer.setDemo(this.isDemo());
        WorldRendererFactory.getInstance().select(FOREST);
    }

    @Override
    public void processTick(final float seconds)
    {
        this.moveWalker(seconds);
        final int size = this.modelList.size();
        for (int index = 0; index < size; index++) {
            this.placeModels(this.modelList.get(index));
        }
    }

    private void moveWalker(final float seconds)
    {
        final BasicArrayList walkerList = this.getWalkerList();
        if (this.worldWalker == null || walkerList.size() == 0) {
            return;
        }

        final GDGameLayer gdGameLayer = (GDGameLayer) walkerList.get(0);
        if (!this.isPlaced) {
            this.isPlaced = true;
            this.worldWalker.place(-gdGameLayer.getXP(), -gdGameLayer.getYP(), (float) Math.toRadians(gdGameLayer.gdObject.Angle()));
            if (this.worldHunter != null) {
                this.worldHunter.place(this.worldWalker.getX(), this.worldWalker.getY(), this.worldWalker.getZ());
            }
        }

        this.worldWalker.move(seconds, this.getForward(), this.getTurn(), this.isLeap());

        gdGameLayer.gdObject.setX(Math.round(-this.worldWalker.getX()));
        gdGameLayer.gdObject.setY(Math.round(-this.worldWalker.getZ()));
        gdGameLayer.gdObject.zOrder = Math.round(this.worldWalker.getY());
        gdGameLayer.gdObject.setAngle((short) (((Math.round(Math.toDegrees(this.worldWalker.getHeading())) % 360) + 360) % 360));
        gdGameLayer.updatePosition();

        this.animate(this.walkerRig, seconds);
        this.setNest(this.isAtNest());
        this.setSurface(this.worldWalker.getMode());
        this.moveHunter(seconds);
    }

    private boolean isAtNest()
    {
        if (this.worldWalker.getMode() != WorldWalker.TRUNK) {
            return false;
        }
        //From every side of the trunk, the squirrel need not look for the hole
        final TreeTrunk treeTrunk = this.worldWalker.getTreeTrunk();
        return Math.abs(this.worldWalker.getY() - this.forestWorld.getNestY()) < NEST_HEIGHT &&
            Math.abs(treeTrunk.x - this.forestWorld.getNestX()) < NEST_DISTANCE &&
            Math.abs(treeTrunk.z - this.forestWorld.getNestZ()) < NEST_DISTANCE;
    }

    private void moveHunter(final float seconds)
    {
        if (this.worldHunter == null) {
            return;
        }
        this.worldHunter.setPreyHeading(this.worldWalker.getHeading());
        this.worldHunter.move(seconds, this.worldWalker.getX(), this.worldWalker.getY(), this.worldWalker.getZ(), this.worldWalker.isSafe());
        if (this.worldHunter.isCaught()) {
            this.setCaught();
        }
        final int mode = this.worldHunter.getMode();
        this.setHunting(this.worldHunter.isHunting());
        this.hunterRig.setClip(mode == WorldHunter.DIVE ? DIVE : (mode == WorldHunter.LEAVE ? FLAP : GLIDE));
        MatrixUtil.getInstance().setPlace(this.worldHunter.getX(), this.worldHunter.getY(), this.worldHunter.getZ(),
            -this.worldHunter.getHeading(), ForestWorld.UNITS, this.matrixArray);
        this.hunterRig.move(seconds, 1, this.matrixArray);
    }

    private void animate(final ActorRig actorRig, final float seconds)
    {
        final float speed = this.worldWalker.getSpeed();
        final int mode = this.worldWalker.getMode();
        float rate = 1;
        if (mode == WorldWalker.AIR) {
            actorRig.setClip(LEAP, LEAP_START);
            //A long flight holds the stretched pose
            rate = actorRig.getTime() > LEAP_END ? 0 : 1;
        } else if (mode == WorldWalker.TRUNK) {
            actorRig.setClip(CLIMB);
            rate = this.getRate(actorRig, speed);
        } else if (Math.abs(speed) < STANDING) {
            actorRig.setClip(IDLE);
        } else {
            actorRig.setClip(RUN);
            rate = this.getRate(actorRig, speed);
        }
        this.worldWalker.getMatrix(this.matrixArray);
        actorRig.move(seconds, rate, this.matrixArray);
    }

    private float getRate(final ActorRig actorRig, final float speed)
    {
        final float clipSpeed = actorRig.getClipSpeed();
        return clipSpeed == 0 ? 1 : Math.max(-MAX_RATE, Math.min(MAX_RATE, speed / clipSpeed));
    }

    private void placeModels(final GDGameWorldModel model)
    {
        final BasicArrayList layerList = model.getLayerList();
        final int size = Math.min(layerList.size(), model.partArray.length);
        for (int index = 0; index < model.partArray.length; index++) {
            final ActorPart actorPart = model.partArray[index];
            actorPart.setVisible(index < size);
            if (index < size) {
                final GDGameLayer gdGameLayer = (GDGameLayer) layerList.get(index);
                final float x = -gdGameLayer.getXP();
                final float z = -gdGameLayer.getYP();
                MatrixUtil.getInstance().setPlace(x, this.forestWorld.getHeight(x, z) + model.height, z,
                    (float) Math.toRadians(-gdGameLayer.gdObject.Angle()), model.scale, actorPart.getMatrixArray());
            }
        }
    }

    @Override
    public boolean getCamera(final float cameraDistance, final float cameraHeight, final float targetHeight, final float[] positionArray, final float[] targetArray)
    {
        if (!this.isPlaced) {
            return false;
        }
        float distance = cameraDistance;
        float height = cameraHeight;
        if (this.worldWalker.getMode() == WorldWalker.TRUNK) {
            //Looks up along the trunk from the side
            distance *= .65f;
            height *= 2.3f;
        }
        final float[] forwardArray = this.worldWalker.getForwardArray();
        final float[] upArray = this.worldWalker.getUpArray();
        targetArray[0] = this.worldWalker.getX();
        targetArray[1] = this.worldWalker.getY();
        targetArray[2] = this.worldWalker.getZ();
        for (int axis = 0; axis < 3; axis++) {
            targetArray[axis] += upArray[axis] * targetHeight;
            positionArray[axis] = targetArray[axis] - forwardArray[axis] * distance + upArray[axis] * height;
        }
        this.worldWalker.keepClear(targetArray, positionArray);
        if (this.worldHunter != null && this.worldHunter.isHunting() && this.worldWalker.getMode() == WorldWalker.GROUND) {
            //Up to the sky, where the hunter comes from
            targetArray[1] += HUNTER_LOOK;
        }
        return true;
    }
}
