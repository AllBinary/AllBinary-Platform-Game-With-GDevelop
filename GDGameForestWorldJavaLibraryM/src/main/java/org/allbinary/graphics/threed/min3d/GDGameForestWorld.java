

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
import org.allbinary.graphics.threed.world.ForestClimate;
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
    //After the modes of WorldWalker
    private static final int SURFACE_WATER = 3;
    private static final int SURFACE_ICE = 4;
    //Of the water round a swimmer that stands still
    private static final float SWIM_WAVE = .12f;
    //A pointer keeps its size on the screen from the first distance to the second
    private static final float POINTER_NEAR = 250;
    private static final float POINTER_FAR = 1500;
    private static final float POINTER_TURN = 2;
    private static final float POINTER_BEAT = 4;
    private static final float POINTER_LIGHT = 3;
    //The texture is golden, these make the way to the nest green
    private static final float[] GOLD_ARRAY = {POINTER_LIGHT, POINTER_LIGHT, POINTER_LIGHT};
    private static final float[] GREEN_ARRAY = {.2f, 3.6f, 1.5f};
    //Behind the texts of a scene that shows the last world
    private static final float LAST_LIGHT = .3f;
    //With this reach or more a pointer is twice as large
    private static final float POINTER_REACH = 3000;
    //The guide over the walker, tilted so that ahead is up on the screen and behind is down
    private static final float GUIDE_HEIGHT = 34;
    private static final float GUIDE_SCALE = .8f;
    private static final float GUIDE_TILT = .7f;
    //Of the tip of the pointer over the opening of the nest
    private static final float NEST_POINTER_HEIGHT = 25;
    //From the nest to the pointer at the foot of the home tree
    private static final float NEST_POINTER_DISTANCE = 110;
    //The guide on a trunk, before the walker and away from the bark
    private static final float GUIDE_AHEAD = 45;
    private static final float GUIDE_BARK = 14;
    private static final float CLIMB_TILT = 1.1f;
    private static final float FULL_TURN = (float) (Math.PI * 2);
    //The feet can not go faster than this
    private static final float MAX_RATE = 3;

    //One forest for all scenes; each scene has its own animals.
    private static final WorldResources WORLD_RESOURCES = new WorldResources();
    private static final ForestWorld FOREST_WORLD = new ForestWorld();
    private static final ForestWorldRenderer FOREST_WORLD_RENDERER = new ForestWorldRenderer(FOREST_WORLD, WORLD_RESOURCES);

    private static final GDGameForestWorld NO_FOREST = new GDGameForestWorld();
    //The one a scene without its own shows
    private static GDGameForestWorld lastWorld = NO_FOREST;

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
    private float pointerSeconds;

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
     * @param surface what the walker is on: 0 the ground, 1 a tree, 2 in the air, 3 in the lake, 4 on its ice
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
     * @return a season of ForestWorldRenderer
     */
    protected int getSeason()
    {
        return 0;
    }

    /**
     * @return a weather of ForestWorldRenderer
     */
    protected int getWeather()
    {
        return 0;
    }

    /**
     * @return the time of day from 0 to 24, or below 0 for the light of the season
     */
    protected float getHour()
    {
        return -1;
    }


    /**
     * @return true while a dialog of the scene is open: the animals wait, and the picture is darker
     */
    protected boolean isPaused()
    {
        return false;
    }
    /**
     * Sets what the walker has learned from scene variables
     */
    protected void updateSkills(final WorldWalker worldWalker, final WorldHunter worldHunter)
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
        //A pointer has two more, the guide and the one over the nest
        final int size = model.pointer ? total + 2 : total;
        final ActorPart[] partArray = new ActorPart[size];
        for (int index = 0; index < size; index++) {
            partArray[index] = new ActorPart(meshData);
            partArray[index].setVisible(false);
            if (model.pointer || model.isHalo()) {
                this.setTint(partArray[index], GOLD_ARRAY);
            }
        }
        model.partArray = partArray;
        if (model.pointer) {
            model.partArray = new ActorPart[total];
            System.arraycopy(partArray, 0, model.partArray, 0, total);
            model.guidePart = partArray[total];
            model.nestPart = partArray[total + 1];
            this.setTint(model.nestPart, GREEN_ARRAY);
        }
        this.modelList.add(model);
        this.actorList.add(new Actor(texture, partArray));
    }

    @Override
    public void open() throws Exception
    {
        if (!this.isLoaded) {
            try {
                if (!this.worldResources.isStepwise()) {
                    this.forestWorld.load(this.worldResources);
                }
                this.load();
            } catch (Exception e) {
                throw new Exception("The forest of the game could not be loaded, a file of the raw or drawable folder is probably missing in the resource jar: " + e.getMessage(), e);
            }
            WorldRendererFactory.getInstance().add(FOREST, this.forestWorldRenderer);
            this.isLoaded = true;
        }
        this.isPlaced = false;
        for (int index = 0; index < this.modelList.size(); index++) {
            this.modelList.get(index).isPlaced = false;
        }
        this.forestWorldRenderer.setActors(this.actorList);
        this.forestWorldRenderer.setDemo(this.isDemo());
        this.forestWorldRenderer.setLight(1);
        GDGameForestWorld.lastWorld = this;
        WorldRendererFactory.getInstance().select(FOREST);
    }


    private void setTint(final ActorPart actorPart, final float[] colorArray)
    {
        System.arraycopy(colorArray, 0, actorPart.getTintArray(), 0, colorArray.length);
    }

    /**
     * @return the forest of the last scene that had one, an empty one before the first
     */
    static GDGameForestWorld getLastWorld()
    {
        return GDGameForestWorld.lastWorld;
    }

    /**
     * Another scene shows this world as it is now, darker and without its pointers
     *
     * @return false when there is nothing to show
     */
    boolean showAgain()
    {
        if (!this.isLoaded) {
            return false;
        }
        final int size = this.modelList.size();
        for (int index = 0; index < size; index++) {
            final GDGameWorldModel model = this.modelList.get(index);
            if (model.pointer) {
                model.guidePart.setVisible(false);
                model.nestPart.setVisible(false);
                for (int part = 0; part < model.partArray.length; part++) {
                    model.partArray[part].setVisible(false);
                }
            }
        }
        this.forestWorldRenderer.setDemo(false);
        this.forestWorldRenderer.setLight(LAST_LIGHT);
        WorldRendererFactory.getInstance().select(FOREST);
        return true;
    }

    /**
     * The walker breathes on the ground and holds its pose on a trunk
     */
    void rest(final float seconds)
    {
        if (this.isPlaced && this.forestWorld.isLoaded() && this.worldWalker.getMode() == WorldWalker.GROUND) {
            this.walkerRig.setClip(IDLE);
            this.worldWalker.getMatrix(this.matrixArray);
            this.walkerRig.move(seconds, 1, this.matrixArray);
        }
    }
    @Override
    public void processTick(final float seconds)
    {
        if (!this.forestWorld.isLoaded()) {
            //The renderer still loads it in steps
            return;
        }
        this.forestWorldRenderer.setSeason(this.getSeason());
        this.forestWorldRenderer.setWeather(this.getWeather());
        this.forestWorldRenderer.setHour(this.getHour());
        final int season = this.getSeason();
        this.forestWorld.setFrozen(season == ForestClimate.WINTER);
        this.forestWorld.setLand(season == ForestClimate.DESERT ? ForestWorld.DESERT : season == ForestClimate.CANYON ? ForestWorld.CANYON : ForestWorld.FOREST);
        if (this.isPaused() && this.isPlaced) {
            this.showAgain();
            this.rest(seconds);
            return;
        }
        this.forestWorldRenderer.setLight(1);
        this.moveWalker(seconds);
        //Whole turns and beats, so nothing jumps
        this.pointerSeconds = (this.pointerSeconds + seconds) % FULL_TURN;
        final int size = this.modelList.size();
        for (int index = 0; index < size; index++) {
            this.placeModels(this.modelList.get(index));
            if (this.modelList.get(index).pointer) {
                this.placeGuide(this.modelList.get(index));
                this.placeNestPointer(this.modelList.get(index));
            }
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

        if (this.worldHunter != null) {
            this.updateSkills(this.worldWalker, this.worldHunter);
        }
        this.worldWalker.move(seconds, this.getForward(), this.getTurn(), this.isLeap());

        gdGameLayer.gdObject.setX(Math.round(-this.worldWalker.getX()));
        gdGameLayer.gdObject.setY(Math.round(-this.worldWalker.getZ()));
        gdGameLayer.gdObject.zOrder = Math.round(this.worldWalker.getY());
        gdGameLayer.gdObject.setAngle((short) (((Math.round(Math.toDegrees(this.worldWalker.getHeading())) % 360) + 360) % 360));
        gdGameLayer.updatePosition();

        this.animate(this.walkerRig, seconds);
        this.setNest(this.isAtNest());
        final boolean isSwimming = this.worldWalker.isSwimming();
        this.setSurface(isSwimming ? SURFACE_WATER : this.worldWalker.isOnIce() ? SURFACE_ICE : this.worldWalker.getMode());
        this.forestWorldRenderer.setSwimmer(this.worldWalker.getX(), this.worldWalker.getZ(), isSwimming ? SWIM_WAVE + Math.abs(this.worldWalker.getSpeed()) * SWIM_WAVE / STANDING : 0);
        this.moveHunter(seconds);
    }

    private boolean isAtNest()
    {
        if (this.worldWalker.getMode() != WorldWalker.TRUNK) {
            return false;
        }
        //From every side of the trunk, the squirrel need not look for the hole
        return this.isOnHomeTree() && Math.abs(this.worldWalker.getY() - this.forestWorld.getNestY()) < NEST_HEIGHT;
    }

    /**
     * Only while the walker is on a trunk
     */
    private boolean isOnHomeTree()
    {
        final TreeTrunk treeTrunk = this.worldWalker.getTreeTrunk();
        return Math.abs(treeTrunk.x - this.forestWorld.getNestX()) < NEST_DISTANCE &&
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

    /**
     * The places of the trees are not the same on every platform, so a scene can not know the clear ones.
     */
    private void clearPlaces(final GDGameWorldModel model, final BasicArrayList layerList)
    {
        final int size = layerList.size();
        if (model.isPlaced || size == 0) {
            return;
        }
        model.isPlaced = true;
        if (model.getRoom() > 0) {
            final float[] placeArray = new float[2];
            for (int index = 0; index < size; index++) {
                final GDGameLayer gdGameLayer = (GDGameLayer) layerList.get(index);
                this.forestWorld.findClearPlace(-gdGameLayer.getXP(), -gdGameLayer.getYP(), model.getRoom(), placeArray);
                gdGameLayer.gdObject.setX(Math.round(-placeArray[0]));
                gdGameLayer.gdObject.setY(Math.round(-placeArray[1]));
                gdGameLayer.updatePosition();
            }
        }
    }

    private void placeModels(final GDGameWorldModel model)
    {
        final BasicArrayList layerList = model.getLayerList();
        this.clearPlaces(model, layerList);
        final float modelSize = model.getSize();
        final int size = Math.min(layerList.size(), model.partArray.length);
        for (int index = 0; index < model.partArray.length; index++) {
            final ActorPart actorPart = model.partArray[index];
            actorPart.setVisible(index < size);
            if (index < size) {
                final GDGameLayer gdGameLayer = (GDGameLayer) layerList.get(index);
                final float x = -gdGameLayer.getXP();
                final float z = -gdGameLayer.getYP();
                float turn = (float) Math.toRadians(-gdGameLayer.gdObject.Angle());
                float scale = model.pointer ? model.scale : model.scale * modelSize;
                float height = model.height * modelSize;
                if (model.isHalo() && this.worldWalker != null) {
                    turn = (float) Math.atan2(this.worldWalker.getX() - x, this.worldWalker.getZ() - z);
                }
                if (model.pointer) {
                    final float distance = this.getWalkerDistance(x, z);
                    actorPart.setVisible(distance <= model.getReach());
                    turn += this.pointerSeconds * POINTER_TURN;
                    scale *= (1 + Math.min(model.getReach(), POINTER_REACH) / POINTER_REACH) * Math.max(POINTER_NEAR, Math.min(POINTER_FAR, distance)) / POINTER_NEAR;
                    height += (1 + (float) Math.sin(this.pointerSeconds * POINTER_BEAT + index)) * scale * .15f;
                }
                MatrixUtil.getInstance().setPlace(x, this.forestWorld.getHeight(x, z) + height, z, turn, scale, actorPart.getMatrixArray());
            }
        }
    }

    /**
     * On the ground a pointer at the foot of the home tree that shows up, on a trunk one over the opening of the nest
     */
    private void placeNestPointer(final GDGameWorldModel model)
    {
        final boolean isShown = model.getGuide() == GDGameWorldModel.GUIDE_NEST && this.worldWalker != null;
        model.nestPart.setVisible(isShown);
        if (!isShown) {
            return;
        }
        final MatrixUtil matrixUtil = MatrixUtil.getInstance();
        final float[] resultArray = model.nestPart.getMatrixArray();
        float x = this.forestWorld.getNestX();
        float z = this.forestWorld.getNestZ();
        final float distance = Math.max(1, this.getWalkerDistance(x, z));
        final float scale = model.scale * 2 * Math.max(POINTER_NEAR, Math.min(POINTER_FAR, distance)) / POINTER_NEAR;
        final float beat = (1 + (float) Math.sin(this.pointerSeconds * POINTER_BEAT)) * scale * .15f;
        final float turn = this.pointerSeconds * POINTER_TURN;
        if (this.worldWalker.getMode() == WorldWalker.TRUNK) {
            matrixUtil.setPlace(x, this.forestWorld.getNestY() + NEST_POINTER_HEIGHT + beat, z, turn, scale, resultArray);
            return;
        }
        //On the side of the walker, or the trunk would hide it
        x += (this.worldWalker.getX() - x) / distance * NEST_POINTER_DISTANCE;
        z += (this.worldWalker.getZ() - z) / distance * NEST_POINTER_DISTANCE;
        matrixUtil.setPlace(x, this.forestWorld.getHeight(x, z) + NEST_POINTER_HEIGHT + scale + beat, z, turn, scale, resultArray);
        //The mesh points down: half a turn, so it points up
        for (int index = 4; index < 11; index++) {
            resultArray[index] = -resultArray[index];
        }
    }

    private void placeGuide(final GDGameWorldModel model)
    {
        final int guide = model.getGuide();
        float targetX = this.forestWorld.getNestX();
        float targetZ = this.forestWorld.getNestZ();
        boolean isShown = guide == GDGameWorldModel.GUIDE_NEST;
        if (guide == GDGameWorldModel.GUIDE_NEAREST) {
            final BasicArrayList layerList = model.getLayerList();
            final int size = layerList.size();
            float nearest = Float.MAX_VALUE;
            for (int index = 0; index < size; index++) {
                final GDGameLayer gdGameLayer = (GDGameLayer) layerList.get(index);
                final float distance = this.getWalkerDistance(-gdGameLayer.getXP(), -gdGameLayer.getYP());
                if (distance < nearest) {
                    nearest = distance;
                    targetX = -gdGameLayer.getXP();
                    targetZ = -gdGameLayer.getYP();
                }
            }
            isShown = size > 0;
        }
        final boolean isOnTrunk = this.worldWalker != null && this.worldWalker.getMode() == WorldWalker.TRUNK;
        isShown = isShown && this.worldWalker != null && (!isOnTrunk || guide == GDGameWorldModel.GUIDE_NEST);
        model.guidePart.setVisible(isShown);
        if (!isShown) {
            return;
        }
        this.setTint(model.guidePart, guide == GDGameWorldModel.GUIDE_NEST ? GREEN_ARRAY : GOLD_ARRAY);
        final float scale = model.scale * GUIDE_SCALE;
        final float[] resultArray = model.guidePart.getMatrixArray();
        if (isOnTrunk) {
            //Up or down the home tree to the nest, and down from every other tree
            final float way = this.isOnHomeTree() && this.worldWalker.getY() < this.forestWorld.getNestY() ? 1 : -1;
            final float[] aheadArray = this.worldWalker.getForwardArray();
            final float[] barkArray = this.worldWalker.getUpArray();
            this.placeArrow(0, way, 0, aheadArray[0], aheadArray[1], aheadArray[2], barkArray[0], barkArray[1], barkArray[2], CLIMB_TILT, scale,
                this.worldWalker.getX() + aheadArray[0] * GUIDE_AHEAD + barkArray[0] * GUIDE_BARK,
                this.worldWalker.getY() + aheadArray[1] * GUIDE_AHEAD + barkArray[1] * GUIDE_BARK,
                this.worldWalker.getZ() + aheadArray[2] * GUIDE_AHEAD + barkArray[2] * GUIDE_BARK, resultArray);
            return;
        }
        final float distance = Math.max(1, this.getWalkerDistance(targetX, targetZ));
        final float wayX = (targetX - this.worldWalker.getX()) / distance;
        final float wayZ = (targetZ - this.worldWalker.getZ()) / distance;
        final float[] forwardArray = this.worldWalker.getForwardArray();
        final float length = Math.max(.001f, (float) Math.sqrt(forwardArray[0] * forwardArray[0] + forwardArray[2] * forwardArray[2]));
        this.placeArrow(wayX, 0, wayZ, forwardArray[0] / length, 0, forwardArray[2] / length, 0, 1, 0, GUIDE_TILT, scale,
            this.worldWalker.getX(), this.worldWalker.getY() + GUIDE_HEIGHT, this.worldWalker.getZ(), resultArray);
    }

    /**
     * An arrow in a plane that is tilted to the camera behind the walker, so that ahead is up on the screen and behind is down
     *
     * @param wayX where it points to
     * @param forwardX where the camera looks
     * @param upX at a right angle to both
     * @param x its middle
     */
    private void placeArrow(final float wayX, final float wayY, final float wayZ, final float forwardX, final float forwardY, final float forwardZ,
        final float upX, final float upY, final float upZ, final float tilt, final float scale, final float x, final float y, final float z, final float[] resultArray)
    {
        final float sine = (float) Math.sin(tilt);
        final float cosine = (float) Math.cos(tilt);
        final float ahead = wayX * forwardX + wayY * forwardY + wayZ * forwardZ;
        final float less = ahead * (cosine - 1);
        final float rise = ahead * sine;
        final float pointX = wayX + forwardX * less + upX * rise;
        final float pointY = wayY + forwardY * less + upY * rise;
        final float pointZ = wayZ + forwardZ * less + upZ * rise;
        //The side of the plane that the camera sees
        final float sideX = upX * cosine - forwardX * sine;
        final float sideY = upY * cosine - forwardY * sine;
        final float sideZ = upZ * cosine - forwardZ * sine;
        MatrixUtil.getInstance().setIdentity(resultArray);
        //The mesh points down
        resultArray[0] = sideX * scale;
        resultArray[1] = sideY * scale;
        resultArray[2] = sideZ * scale;
        resultArray[4] = -pointX * scale;
        resultArray[5] = -pointY * scale;
        resultArray[6] = -pointZ * scale;
        resultArray[8] = (sideZ * pointY - sideY * pointZ) * scale;
        resultArray[9] = (sideX * pointZ - sideZ * pointX) * scale;
        resultArray[10] = (sideY * pointX - sideX * pointY) * scale;
        resultArray[12] = x + pointX * scale * .5f;
        resultArray[13] = y + pointY * scale * .5f;
        resultArray[14] = z + pointZ * scale * .5f;
    }

    private float getWalkerDistance(final float x, final float z)
    {
        if (this.worldWalker == null) {
            return 0;
        }
        final float distanceX = x - this.worldWalker.getX();
        final float distanceZ = z - this.worldWalker.getZ();
        return (float) Math.sqrt(distanceX * distanceX + distanceZ * distanceZ);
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
