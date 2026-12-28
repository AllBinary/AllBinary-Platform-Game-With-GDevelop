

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
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.form.CommandFormColors;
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
import org.allbinary.graphics.threed.world.WorldDeathScene;
import org.allbinary.graphics.threed.world.WorldHunter;
import org.allbinary.graphics.threed.world.WorldLake;
import org.allbinary.graphics.threed.world.WorldProwler;
import org.allbinary.graphics.threed.world.WorldResources;
import org.allbinary.graphics.threed.world.WorldSwimmer;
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
    private static final String SWIM = "swim";
    private static final String CHASE = "chase";
    private static final String BITE = "bite";
    //Counters of the achievements, with the name of the animal behind them
    private static final String ESCAPE = "escape_";
    private static final String CAUGHT = "caught_";
    //An animal on the ground was less than a metre behind the walker, and the most hunts in one level before the first catch
    private static final String CLOSE_ESCAPES = "close";
    private static final String LEVEL_ESCAPES = "level_escapes";

    //The leap clip crouches until here and lands from here on
    private static final float LEAP_START = .25f;
    private static final float LEAP_END = .6f;
    //So far from the opening of the nest, up or down and to the middle of the trunk
    private static final float NEST_HEIGHT = 90;
    private static final float NEST_DISTANCE = 100;
    //After a catch no hunter comes for so long
    private static final float PEACE_SECONDS = 8;
    //Of the scene after a catch: the parts with the mouth, and how far the camera is for the reach of an animal and for the one in the air
    private static final String HEAD = "_head";
    private static final String BODY = "_body";
    private static final float MOUTH_SHARE = .8f;
    private static final float DEATH_REACH = 2.35f;
    private static final float DEATH_DISTANCE = 90;
    private static final float DEATH_HEIGHT = 25;
    private static final float DEATH_DEPTH = 3;
    //So much higher the camera looks while a hunter comes
    private static final float HUNTER_LOOK = 13;

    //Half of the width of an animal in the lake, for each unit from its middle to its mouth
    private static final float SWIMMER_WIDTH = .4f;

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
    //Two of the same animal keep so far from each other, as a share of their reach
    private static final float BESIDE = 3;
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
    //Hunters in the lake
    private final List<GDGameWorldSwimmer> swimmerList = new ArrayList<GDGameWorldSwimmer>();

    //Hunters on the ground
    private final List<GDGameWorldProwler> prowlerList = new ArrayList<GDGameWorldProwler>();
    //Animals that hunt the walker now, to count those it escaped from
    private final List<Object> huntingList = new ArrayList<Object>();
    //In this level, and whether it was caught in it
    private int levelEscapes;
    private boolean isCaughtInLevel;

    private final float[] matrixArray = new float[MatrixUtil.SIZE];

    private WorldWalker worldWalker;
    private ActorRig walkerRig;
    //Hunters in the air
    private final List<GDGameWorldHunter> hunterList = new ArrayList<GDGameWorldHunter>();
    //Few trees of the canyon have limbs
    private static final int CANYON_LIMBS_LESS = 1;
    private int[] limbLevelArray = new int[0];
    //From this level on the animals do not get harder, 0 when they never do
    private int hardestLevel;

    private final GDGameOptions gdGameOptions = GDGameOptions.getInstance();
    private GDGameWalkerCounter gdGameWalkerCounter;
    private boolean isLoaded;
    private boolean isPlaced;
    //One scene after a catch, or none, and what is not shown in it
    private final List<WorldDeathScene> deathList = new ArrayList<WorldDeathScene>();
    private final List<Actor> hiddenList = new ArrayList<Actor>();
    //The events of the scene know of the catch
    private boolean isDeathSeen;
    //Where the walker was at the start of the scene
    private boolean isStarted;
    private float startX;
    private float startZ;
    private float startHeading;
    private float peaceSeconds;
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

    /**
     * @param kind 1 for the first bird of the settings that hunts the walker, 2 for the second. Not called while there is none
     */
    protected void setHunterKind(final int kind)
    {
    }

    /**
     * @param swimmer 1 for the first animal of the lake that hunts the walker, 2 for the second, 0 for none
     */
    protected void setSwimmerHunting(final int swimmer)
    {
    }

    /**
     * @param prowler 1 for the first animal on the ground that hunts the walker, 2 for the second, 0 for none
     */
    protected void setProwlerHunting(final int prowler)
    {
    }

    /**
     * @param isBarking an animal stands below the walker, can not get it, and barks
     */
    protected void setProwlerBarking(final boolean isBarking)
    {
    }

    protected void setCaught()
    {
    }

    /**
     * @return true when the events of the scene show a text after a catch and wait for a key: the hunter holds the walker in its teeth meanwhile
     */
    protected boolean hasDeathScene()
    {
        return false;
    }

    /**
     * @return true from the events that see the catch until the player goes on
     */
    protected boolean isDead()
    {
        return false;
    }

    /**
     * @return the level of the game, for animals that come later
     */
    protected int getLevel()
    {
        return 1;
    }

    /**
     * @return what was brought home in this level, for animals that come after it
     */
    protected int getStored()
    {
        return 0;
    }

    protected GDGameAchievementScene getAchievementScene()
    {
        return GDGameAchievementScene.NULL_OBJECT;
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
     * @return true for a scene that can show the options over it
     */
    protected boolean hasOptions()
    {
        return false;
    }

    /**
     * @return one of the values of GDGameOptions
     */
    protected int getOptions()
    {
        return GDGameOptions.CLOSED;
    }

    protected void setOptions(final int options)
    {
    }

    /**
     * Percent of the volumes the scene asks for
     */
    protected void setVolumes(final int musicShare, final int soundShare)
    {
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
        this.gdGameWalkerCounter = new GDGameWalkerCounter(this.getAchievementScene(), this.worldWalker);
        this.actorList.add(actorRig.getActor());
    }

    protected void addHunter(final String animal, final String texture, final float speed, final float diveSpeed, final float patience, final float rest) throws Exception
    {
        this.addHunter(animal, texture, speed, diveSpeed, patience, rest, 1);
    }

    /**
     * @param firstLevel it is not there in the levels before
     */
    protected void addHunter(final String animal, final String texture, final float speed, final float diveSpeed, final float patience, final float rest, final int firstLevel) throws Exception
    {
        final ActorRig actorRig = new ActorRig(this.worldResources, animal, texture);
        actorRig.getActor().setCutout(true);
        this.hunterList.add(new GDGameWorldHunter(new WorldHunter(this.forestWorld, speed, diveSpeed, patience, rest), actorRig, animal, firstLevel, this.hunterList.size() + 1));
        this.actorList.add(actorRig.getActor());
    }

    private GDGameWorldHunter getLastHunter()
    {
        return this.hunterList.get(this.hunterList.size() - 1);
    }

    /**
     * The hunter that was added last is only in these lands of ForestWorld
     */
    protected void setHunterLands(final int[] landArray)
    {
        this.getLastHunter().landArray = landArray;
    }

    /**
     * The hunter that was added last only comes at this time of the day, also over midnight
     */
    protected void setHunterHours(final float startHour, final float endHour)
    {
        this.getLastHunter().startHour = startHour;
        this.getLastHunter().endHour = endHour;
    }

    /**
     * For the hunter that was added last
     * @param radius of the circle that it flies
     * @param height of it over the walker
     */
    protected void setHunterCircle(final float radius, final float height)
    {
        this.getLastHunter().worldHunter.setCircle(radius, height);
    }

    /**
     * @param cover what saves the walker from the hunter that was added last, a number of WorldHunter
     */
    protected void setHunterCover(final int cover)
    {
        this.getLastHunter().worldHunter.setCover(cover);
    }

    /**
     * More animals like the one that was added last, one from each of these levels on
     */
    protected void setHunterMore(final int[] levelArray)
    {
        this.hunterList.get(this.hunterList.size() - 1).moreLevelArray = levelArray;
    }

    protected void setSwimmerMore(final int[] levelArray)
    {
        this.swimmerList.get(this.swimmerList.size() - 1).moreLevelArray = levelArray;
    }

    protected void setProwlerMore(final int[] levelArray)
    {
        this.prowlerList.get(this.prowlerList.size() - 1).moreLevelArray = levelArray;
    }

    /**
     * The animals that come in this level, when it begins. They share the meshes of the first one, so nothing has to be read
     */
    private void addMore()
    {
        final int actors = this.actorList.size();
        for (int index = 0; index < this.hunterList.size(); index++) {
            final GDGameWorldHunter hunter = this.hunterList.get(index);
            while (hunter.more < hunter.moreLevelArray.length && this.getLevel() >= hunter.moreLevelArray[hunter.more]) {
                hunter.more++;
                final ActorRig actorRig = new ActorRig(hunter.actorRig);
                actorRig.getActor().setCutout(true);
                final GDGameWorldHunter other = new GDGameWorldHunter(hunter.worldHunter.createOther(hunter.more), actorRig, hunter.animal, hunter.moreLevelArray[hunter.more - 1], hunter.kind);
                other.setTimes(hunter);
                this.hunterList.add(other);
                this.actorList.add(actorRig.getActor());
            }
        }
        for (int index = 0; index < this.swimmerList.size(); index++) {
            final GDGameWorldSwimmer swimmer = this.swimmerList.get(index);
            while (swimmer.more < swimmer.moreLevelArray.length && this.getLevel() >= swimmer.moreLevelArray[swimmer.more]) {
                swimmer.more++;
                final ActorRig actorRig = new ActorRig(swimmer.actorRig);
                this.swimmerList.add(new GDGameWorldSwimmer(swimmer.worldSwimmer.createOther(swimmer.reach * SWIMMER_WIDTH, swimmer.more), actorRig, swimmer.animal, swimmer.dryLand, swimmer.reach,
                    swimmer.kind, swimmer.moreLevelArray[swimmer.more - 1]));
                this.actorList.add(actorRig.getActor());
            }
        }
        for (int index = 0; index < this.prowlerList.size(); index++) {
            final GDGameWorldProwler prowler = this.prowlerList.get(index);
            while (prowler.more < prowler.moreLevelArray.length && this.getLevel() >= prowler.moreLevelArray[prowler.more]) {
                prowler.more++;
                final ActorRig actorRig = new ActorRig(prowler.actorRig);
                final GDGameWorldProwler otherProwler = new GDGameWorldProwler(prowler.worldProwler.createOther(prowler.more), actorRig, prowler.animal, prowler.dryLand,
                    prowler.moreLevelArray[prowler.more - 1], prowler.reach, prowler.kind, prowler.hardFromLevel);
                otherProwler.land = prowler.land;
                this.prowlerList.add(otherProwler);
                this.actorList.add(actorRig.getActor());
            }
        }
        if (this.actorList.size() > actors) {
            this.forestWorldRenderer.setActors(this.actorList);
        }
    }

    /**
     * The animals get harder from their first level to this one, up to the values of setHunterLast, setSwimmerLast and setProwlerLast
     */
    protected void setHardestLevel(final int hardestLevel)
    {
        this.hardestLevel = hardestLevel;
    }

    protected void setHunterLast(final float diveSpeed, final float patience, final float rest)
    {
        this.hunterList.get(this.hunterList.size() - 1).worldHunter.setLast(diveSpeed, patience, rest);
    }

    /**
     * For the swimmer that was added last
     */
    protected void setSwimmerLast(final float chaseSpeed, final float patience)
    {
        this.swimmerList.get(this.swimmerList.size() - 1).worldSwimmer.setLast(chaseSpeed, patience);
    }

    /**
     * The swimmer that was added last also runs after the walker on the land
     * @param distance so far from the water
     * @param lastSpeed on the hardest level
     * @param height from the ground to the middle of the animal
     */
    protected void setSwimmerLand(final float distance, final float speed, final float lastSpeed, final float height)
    {
        this.swimmerList.get(this.swimmerList.size() - 1).worldSwimmer.setLand(distance, speed, lastSpeed, height);
    }

    /**
     * The second and the third one of the swimmer that was added last live in the two parts of the stream
     */
    protected void setSwimmerStreamHomes()
    {
        this.swimmerList.get(this.swimmerList.size() - 1).worldSwimmer.setStreamHomes(true);
    }

    /**
     * The swimmer that was added last leaps over the water when it bites, but never on the land
     */
    protected void setSwimmerLeap(final float height)
    {
        this.swimmerList.get(this.swimmerList.size() - 1).worldSwimmer.setLeap(height);
    }

    /**
     * For the prowler that was added last
     */
    protected void setProwlerLast(final float chaseSpeed, final float rest)
    {
        this.prowlerList.get(this.prowlerList.size() - 1).worldProwler.setLast(chaseSpeed, rest);
    }

    private GDGameWorldProwler getLastProwler()
    {
        return this.prowlerList.get(this.prowlerList.size() - 1);
    }

    /**
     * The prowler that was added last is only in this land of ForestWorld
     */
    protected void setProwlerLand(final int land)
    {
        this.getLastProwler().land = land;
    }

    /**
     * For the prowler that was added last
     * @param sight so far it sees the walker
     * @param near so near it reacts at once
     * @param chaseSeconds then it is out of breath
     */
    protected void setProwlerSenses(final float sight, final float near, final float chaseSeconds)
    {
        this.getLastProwler().worldProwler.setSenses(sight, near, chaseSeconds);
    }

    /**
     * The prowler that was added last also comes in the levels from this one on, but there only after something was brought home
     */
    protected void setProwlerEarly(final int level)
    {
        this.getLastProwler().earlyLevel = level;
    }

    private boolean isProwlerHere(final GDGameWorldProwler prowler)
    {
        final int level = this.getLevel();
        return (prowler.land == GDGameWorldProwler.ANY_LAND ? this.isLandOf(prowler.dryLand) : prowler.land == this.forestWorld.getLand())
            && (level >= prowler.firstLevel || level >= prowler.earlyLevel && this.getStored() > 0);
    }

    /**
     * The prowler that was added last lies in wait
     */
    protected void setProwlerAmbush()
    {
        this.getLastProwler().worldProwler.setAmbush();
    }

    /**
     * The prowler that was added last barks below a tree
     */
    protected void setProwlerBarks()
    {
        this.getLastProwler().worldProwler.setBarking();
    }

    /**
     * @param height so far the prowler that was added last follows the walker up a tree
     * @param crossHeight it jumps over walls that are not higher
     */
    protected void setProwlerClimb(final float height, final float speed, final float crossHeight)
    {
        this.getLastProwler().worldProwler.setClimb(height, speed, crossHeight);
    }

    private float getHardness(final int firstLevel)
    {
        return this.hardestLevel > firstLevel ? Math.max(0, Math.min(1, (this.getLevel() - firstLevel) / (float) (this.hardestLevel - firstLevel))) : 0;
    }

    /**
     * The colors of the menu during the game, each with its alpha
     */
    protected void setMenuColors(final int textColor, final int buttonColor, final int selectedButtonColor)
    {
        final BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        CommandFormColors.getInstance().set(this.createColor(basicColorFactory, textColor), this.createColor(basicColorFactory, buttonColor),
            this.createColor(basicColorFactory, selectedButtonColor));
    }

    private BasicColor createColor(final BasicColorFactory basicColorFactory, final int color)
    {
        return basicColorFactory.createInstanceA(color & 0xFF000000, color & 0xFFFFFF);
    }

    /**
     * An animal that hunts the walker in the water of the lake, unless it is frozen
     * @param isDryLand true for the oasis and the canyon, false for the forest
     * @param patience seconds that the walker may swim
     * @param rest seconds after a catch
     * @param reach from the middle of the animal to its mouth
     */
    protected void addSwimmer(final String animal, final String texture, final boolean isDryLand, final float speed, final float chaseSpeed, final float patience, final float rest, final float reach) throws Exception
    {
        final ActorRig actorRig = new ActorRig(this.worldResources, animal, texture);
        this.swimmerList.add(new GDGameWorldSwimmer(new WorldSwimmer(this.forestWorld, reach * SWIMMER_WIDTH, speed, chaseSpeed, patience, rest, reach), actorRig, animal, isDryLand, reach, this.swimmerList.size() + 1, 1));
        this.actorList.add(actorRig.getActor());
    }

    /**
     * An animal that hunts the walker on the ground and can not climb
     * @param isDryLand true for the oasis and the canyon, false for the forest
     * @param rest seconds after a hunt
     * @param reach from the middle of the animal to its mouth
     * @param calm 1 for one that looks for a while before it runs, less for one that reacts faster
     * @param firstLevel it is not there in the levels before
     */
    protected void addProwler(final String animal, final String texture, final boolean isDryLand, final float speed, final float chaseSpeed, final float rest, final float reach,
        final float calm, final int firstLevel) throws Exception
    {
        final ActorRig actorRig = new ActorRig(this.worldResources, animal, texture);
        this.prowlerList.add(new GDGameWorldProwler(new WorldProwler(this.forestWorld, speed, chaseSpeed, rest, reach, calm), actorRig, animal, isDryLand, firstLevel, reach, this.prowlerList.size() + 1, firstLevel));
        this.actorList.add(actorRig.getActor());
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
        this.isStarted = false;
        this.endDeath();
        this.huntingList.clear();
        this.levelEscapes = 0;
        this.isCaughtInLevel = false;
        this.getAchievementScene().open();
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
        this.hidePointers();
        this.forestWorldRenderer.setDemo(false);
        this.forestWorldRenderer.setLight(LAST_LIGHT);
        WorldRendererFactory.getInstance().select(FOREST);
        return true;
    }

    private void hidePointers()
    {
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
    }

    /**
     * Shows the hunter with the walker in its teeth
     * @param head the end of the name of the part with the mouth
     * @param share how far the walker is to the tip of the mouth
     * @param place a place of WorldDeathScene
     */
    private void startDeath(final ActorRig actorRig, final String animal, final String head, final float share, final int place, final float x, final float y, final float z, final float heading,
        final float distance)
    {
        if (!this.hasDeathScene()) {
            return;
        }
        for (int index = 0; index < this.actorList.size(); index++) {
            final Actor actor = this.actorList.get(index);
            this.hiddenList.add(actor);
        }
        this.hiddenList.remove(actorRig.getActor());
        this.hiddenList.remove(this.walkerRig.getActor());
        this.deathList.add(new WorldDeathScene(this.walkerRig, actorRig, animal + head, share, place, x, y, z, heading, distance));
        this.isDeathSeen = false;
        this.setHunting(false);
        this.setSwimmerHunting(0);
        this.setProwlerHunting(0);
        this.setProwlerBarking(false);
        this.huntingList.clear();
    }

    private void endDeath()
    {
        this.deathList.clear();
        this.hiddenList.clear();
        for (int index = 0; index < this.hunterList.size(); index++) {
            this.setVisible(this.hunterList.get(index).actorRig, this.hunterList.get(index).isPresent);
        }
    }

    /**
     * @return true while the scene goes on
     */
    private boolean moveDeath(final float seconds)
    {
        if (this.deathList.size() == 0) {
            return false;
        }
        if (this.isDead()) {
            this.isDeathSeen = true;
        } else if (this.isDeathSeen) {
            this.endDeath();
            //Where it began, and all hunters are far away again
            this.isPlaced = false;
            return false;
        }
        this.showDeath(seconds);
        return true;
    }

    private void showDeath(final float seconds)
    {
        this.hidePointers();
        for (int index = 0; index < this.hiddenList.size(); index++) {
            this.setVisible(this.hiddenList.get(index), false);
        }
        this.deathList.get(0).move(seconds);
    }

    /**
     * The walker breathes on the ground and holds its pose on a trunk
     */
    void rest(final float seconds)
    {
        if (this.deathList.size() > 0) {
            this.showDeath(seconds);
            return;
        }
        if (this.isPlaced && this.forestWorld.isLoaded() && this.worldWalker.getMode() == WorldWalker.GROUND) {
            this.walkerRig.setClip(IDLE);
            this.worldWalker.getMatrix(this.matrixArray);
            this.walkerRig.move(seconds, 1, this.matrixArray);
        }
    }
    @Override
    public void processTick(final float seconds)
    {
        if (this.hasOptions()) {
            this.gdGameOptions.processTick(this, seconds);
        }
        if (!this.forestWorld.isLoaded()) {
            //The renderer still loads it in steps
            return;
        }
        this.getAchievementScene().processTick(seconds);
        this.forestWorldRenderer.setSeason(this.getSeason());
        this.forestWorldRenderer.setWeather(this.getWeather());
        this.forestWorldRenderer.setHour(this.getHour());
        final int season = this.getSeason();
        this.forestWorld.setFrozen(season == ForestClimate.WINTER);
        this.forestWorld.setLand(season == ForestClimate.DESERT ? ForestWorld.DESERT : season == ForestClimate.CANYON ? ForestWorld.CANYON : season == ForestClimate.NEIGHBORHOOD ? ForestWorld.NEIGHBORHOOD : ForestWorld.FOREST);
        if (this.moveDeath(seconds)) {
            this.forestWorldRenderer.setLight(1);
            return;
        }
        if ((this.isPaused() || (this.hasOptions() && this.gdGameOptions.isOpen())) && this.isPlaced) {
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
            this.peaceSeconds = PEACE_SECONDS;
            if (!this.isStarted) {
                this.isStarted = true;
                this.startX = -gdGameLayer.getXP();
                this.startZ = -gdGameLayer.getYP();
                this.startHeading = (float) Math.toRadians(gdGameLayer.gdObject.Angle());
            }
            this.worldWalker.place(this.startX, this.startZ, this.startHeading);
            this.addMore();
            for (int index = 0; index < this.hunterList.size(); index++) {
                this.hunterList.get(index).worldHunter.setHardness(this.getHardness(1));
                this.hunterList.get(index).worldHunter.place(this.worldWalker.getX(), this.worldWalker.getY(), this.worldWalker.getZ());
                this.hunterList.get(index).isPresent = this.isHunterHere(this.hunterList.get(index)) && this.hunterList.get(index).isAwake(this.getHour());
            }
            for (int index = 0; index < this.swimmerList.size(); index++) {
                this.swimmerList.get(index).worldSwimmer.setHardness(this.getHardness(1));
                this.swimmerList.get(index).worldSwimmer.place(this.worldWalker.getX(), this.worldWalker.getZ());
            }
            for (int index = 0; index < this.prowlerList.size(); index++) {
                this.prowlerList.get(index).worldProwler.setHardness(this.getHardness(this.prowlerList.get(index).hardFromLevel));
                this.prowlerList.get(index).worldProwler.place(this.worldWalker.getX(), this.worldWalker.getZ());
            }
        }

        final boolean isCounting = !this.isDemo() && this.getAchievementScene().isCounting();

        for (int index = 0; index < this.hunterList.size(); index++) {
            this.updateSkills(this.worldWalker, this.hunterList.get(index).worldHunter);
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
        this.peaceSeconds -= seconds;
        this.moveHunter(seconds);
        if (this.deathList.size() == 0) {
            this.moveSwimmers(seconds, isSwimming);
        }
        if (this.deathList.size() == 0) {
            this.moveProwlers(seconds, isSwimming);
        }
        if (isCounting) {
            this.gdGameWalkerCounter.count(seconds, this.forestWorld.getLand() == ForestWorld.CANYON);
        }
    }

    /**
     * One catch costs one life, also when two hunters come at the same time
     * @return false when another hunter just was here
     */
    private boolean catchWalker(final boolean isCaught)
    {
        if (!isCaught || this.isPeace()) {
            return false;
        }
        this.peaceSeconds = PEACE_SECONDS;
        //The others stop too, else one that gives up later would count as an escape
        for (int index = 0; index < this.prowlerList.size(); index++) {
            this.prowlerList.get(index).worldProwler.giveUp(this.worldWalker.getX(), this.worldWalker.getZ());
        }
        this.setCaught();
        return true;
    }

    private boolean isPeace()
    {
        return this.peaceSeconds > 0;
    }

    /**
     * A hunt that ends without a catch is an escape
     * @param hunter the one that hunts, so that two of the same animal are counted apart
     * @return whether it is one now
     */
    private boolean countHunt(final Object hunter, final String animal, final boolean isHunting, final boolean isCaught)
    {
        final boolean wasHunting = this.huntingList.contains(hunter);
        if (isHunting && !wasHunting) {
            this.huntingList.add(hunter);
        }
        if (!isHunting && wasHunting) {
            this.huntingList.remove(hunter);
        }
        if (isCaught) {
            this.isCaughtInLevel = true;
            this.getAchievementScene().add(CAUGHT + animal, 1);
        } else if (wasHunting && !isHunting && !this.isPeace()) {
            this.getAchievementScene().add(ESCAPE + animal, 1);
            if (!this.isCaughtInLevel) {
                this.levelEscapes++;
                this.getAchievementScene().setMost(LEVEL_ESCAPES, this.levelEscapes);
            }
            return true;
        }
        return false;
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

    /**
     * How many limbs have to be near the squirrel on a tree in this level, so that the hawk gives up: one less in the canyon. 0 when the trunk is enough
     */
    private int getLimbs()
    {
        int limbs = 0;
        for (int index = 0; index < this.limbLevelArray.length; index++) {
            limbs += this.getLevel() >= this.limbLevelArray[index] ? 1 : 0;
        }
        return this.forestWorld.getLand() == ForestWorld.CANYON ? Math.max(0, limbs - CANYON_LIMBS_LESS) : limbs;
    }

    /**
     * @param levelArray from the first of these levels one limb has to be near, from the second one two, and so on
     */
    protected void setHunterLimbs(final int[] levelArray)
    {
        this.limbLevelArray = levelArray;
    }

    private boolean isHunterHere(final GDGameWorldHunter hunter)
    {
        return this.getLevel() >= hunter.firstLevel && hunter.isInLand(this.forestWorld.getLand());
    }

    /**
     * It comes and goes with the time of the day
     * @return whether it is there
     */
    private boolean updateHunter(final GDGameWorldHunter hunter)
    {
        final boolean isWanted = this.isHunterHere(hunter) && hunter.isAwake(this.getHour());
        if (isWanted && !hunter.isPresent) {
            hunter.isPresent = true;
            hunter.worldHunter.arrive(this.worldWalker.getX(), this.worldWalker.getY(), this.worldWalker.getZ());
        } else if (isWanted) {
            hunter.worldHunter.comeBack();
        } else if (hunter.isPresent) {
            hunter.worldHunter.goAway();
            hunter.isPresent = !hunter.worldHunter.isGone(this.worldWalker.getX(), this.worldWalker.getZ());
        }
        this.setVisible(hunter.actorRig, hunter.isPresent);
        return hunter.isPresent;
    }

    private void moveHunter(final float seconds)
    {
        final int size = this.hunterList.size();
        if (size == 0) {
            return;
        }
        final boolean isSafe = this.isAtNest() || this.isPeace();
        final int limbs = this.getLimbs();
        boolean isHunting = false;
        for (int index = 0; index < size; index++) {
            final GDGameWorldHunter hunter = this.hunterList.get(index);
            final WorldHunter worldHunter = hunter.worldHunter;
            if (!this.updateHunter(hunter)) {
                continue;
            }
            worldHunter.setPreyHeading(this.worldWalker.getHeading());
            worldHunter.setCovered(this.worldWalker.getMode() == WorldWalker.TRUNK);
            worldHunter.move(seconds, this.worldWalker.getX(), this.worldWalker.getY(), this.worldWalker.getZ(), isSafe || worldHunter.isSafe(this.worldWalker, limbs));
            final boolean isCaught = this.catchWalker(worldHunter.isCaught());
            final int mode = worldHunter.getMode();
            if (worldHunter.isHunting() && !isHunting) {
                isHunting = true;
                this.setHunterKind(hunter.kind);
            }
            this.countHunt(hunter, hunter.animal, worldHunter.isHunting(), isCaught);
            hunter.actorRig.setClip(mode == WorldHunter.DIVE ? DIVE : (mode == WorldHunter.LEAVE || mode == WorldHunter.AWAY ? FLAP : GLIDE));
            MatrixUtil.getInstance().setPlace(worldHunter.getX(), worldHunter.getY(), worldHunter.getZ(), -worldHunter.getHeading(), ForestWorld.UNITS, this.matrixArray);
            hunter.actorRig.move(seconds, 1, this.matrixArray);
            if (isCaught) {
                isHunting = false;
                this.startDeath(hunter.actorRig, hunter.animal, BODY, 1, WorldDeathScene.IN_AIR, worldHunter.getX(), this.worldWalker.getY() + DEATH_HEIGHT, worldHunter.getZ(),
                    worldHunter.getHeading(), DEATH_DISTANCE);
                break;
            }
        }
        this.setHunting(isHunting);
    }

    private boolean isHunterHunting()
    {
        for (int index = 0; index < this.hunterList.size(); index++) {
            if (this.hunterList.get(index).isPresent && this.hunterList.get(index).worldHunter.isHunting()) {
                return true;
            }
        }
        return false;
    }

    /**
     * Only those of this land are in the lake, and none under the ice
     */
    private void moveSwimmers(final float seconds, final boolean isSwimming)
    {
        final int size = this.swimmerList.size();
        if (size == 0) {
            return;
        }
        int hunting = 0;
        float x = 0;
        float z = 0;
        float wave = 0;
        float nearest = Float.MAX_VALUE;
        //All in the lake come at once, so they are one hunt together. It only counts when one of them came near
        final boolean wasAfterWalker = this.huntingList.contains(SWIM);
        boolean isAfterWalker = false;
        boolean isAnyCaught = false;
        String animal = null;
        for (int index = 0; index < size; index++) {
            final GDGameWorldSwimmer swimmer = this.swimmerList.get(index);
            final WorldSwimmer worldSwimmer = swimmer.worldSwimmer;
            final boolean isHere = this.isLandOf(swimmer.dryLand) && !this.forestWorld.isFrozen() && this.getLevel() >= swimmer.firstLevel;
            this.setVisible(swimmer.actorRig, isHere);
            if (isHere) {
                for (int other = 0; other < index; other++) {
                    if (this.swimmerList.get(other).kind == swimmer.kind) {
                        worldSwimmer.keepAway(this.swimmerList.get(other).worldSwimmer.getX(), this.swimmerList.get(other).worldSwimmer.getZ(), swimmer.reach * BESIDE);
                    }
                }
                worldSwimmer.move(seconds, this.worldWalker.getX(), this.worldWalker.getY(), this.worldWalker.getZ(), isSwimming && !this.worldWalker.isInStream() && !this.isPeace(),
                    this.isOnGround(isSwimming) && !this.isPeace());
                final boolean isCaught = this.catchWalker(worldSwimmer.isCaught());
                if (worldSwimmer.isHunting()) {
                    hunting = swimmer.kind;
                }
                animal = swimmer.animal;
                isAfterWalker |= worldSwimmer.isHunting() && (wasAfterWalker || worldSwimmer.isClose());
                isAnyCaught |= isCaught;
                swimmer.actorRig.setClip(worldSwimmer.isNear() ? BITE : worldSwimmer.getMode() == WorldSwimmer.PATROL ? SWIM : CHASE);
                worldSwimmer.getMatrix(this.matrixArray);
                swimmer.actorRig.move(seconds, 1, this.matrixArray);
                if (isCaught) {
                    final boolean isAshore = worldSwimmer.isAshore();
                    this.startDeath(swimmer.actorRig, swimmer.animal, HEAD, MOUTH_SHARE, isAshore ? WorldDeathScene.LOW_ON_GROUND : WorldDeathScene.IN_WATER, worldSwimmer.getX(),
                        isAshore ? worldSwimmer.getY() : WorldLake.LEVEL * ForestWorld.UNITS - DEATH_DEPTH, worldSwimmer.getZ(),
                        worldSwimmer.getHeading(), swimmer.reach * DEATH_REACH);
                    hunting = 0;
                }
                //The water moves round the one next to the walker
                final float distance = Math.abs(worldSwimmer.getX() - this.worldWalker.getX()) + Math.abs(worldSwimmer.getZ() - this.worldWalker.getZ());
                if (isCaught || !worldSwimmer.isAshore() && distance < nearest) {
                    nearest = distance;
                    x = worldSwimmer.getX();
                    z = worldSwimmer.getZ();
                    wave = worldSwimmer.isAshore() ? 0 : SWIM_WAVE + worldSwimmer.getSpeed() * SWIM_WAVE / STANDING / 4;
                }
                if (isCaught) {
                    break;
                }
            }
        }
        if (animal != null) {
            this.countHunt(SWIM, animal, isAfterWalker && !isAnyCaught, isAnyCaught);
        }
        this.setSwimmerHunting(hunting);
        this.forestWorldRenderer.setOtherSwimmer(x, z, wave);
    }

    /**
     * @param isDryLand true for an animal of the oasis and the canyon, false for one of the forest. The neighborhood has others
     */
    private boolean isLandOf(final boolean isDryLand)
    {
        final int land = this.forestWorld.getLand();
        return isDryLand ? land == ForestWorld.DESERT || land == ForestWorld.CANYON : land == ForestWorld.FOREST;
    }

    /**
     * Also in the stream, where the animals of the land can wade
     */
    private boolean isOnGround(final boolean isSwimming)
    {
        return this.worldWalker.getMode() == WorldWalker.GROUND && (!isSwimming || this.worldWalker.isInStream());
    }

    /**
     * Only those of this land
     */
    private void moveProwlers(final float seconds, final boolean isSwimming)
    {
        final int size = this.prowlerList.size();
        if (size == 0) {
            return;
        }
        final boolean isOnGround = this.isOnGround(isSwimming);
        //There it can stand on fences, cars and roofs
        final float height = this.forestWorld.getLand() == ForestWorld.NEIGHBORHOOD ? this.worldWalker.getHeightOverGround() : 0;
        final TreeTrunk preyTrunk = this.worldWalker.getMode() == WorldWalker.TRUNK && !this.isAtNest() && !this.isPeace() ? this.worldWalker.getTreeTrunk() : TreeTrunk.NULL_OBJECT;
        int hunting = 0;
        int lastKind = 0;
        boolean isBarking = false;
        for (int index = 0; index < size; index++) {
            lastKind = Math.max(lastKind, this.prowlerList.get(index).kind);
        }
        for (int index = 0; index < size; index++) {
            final GDGameWorldProwler prowler = this.prowlerList.get(index);
            final WorldProwler worldProwler = prowler.worldProwler;
            final boolean isHere = this.isProwlerHere(prowler);
            this.setVisible(prowler.actorRig, isHere);
            if (isHere && !prowler.isPresent) {
                //It comes from far away, also when it comes later in a level
                worldProwler.place(this.worldWalker.getX(), this.worldWalker.getZ());
            }
            prowler.isPresent = isHere;
            if (isHere) {
                for (int other = 0; other < index; other++) {
                    if (this.prowlerList.get(other).kind == prowler.kind) {
                        worldProwler.keepAway(this.prowlerList.get(other).worldProwler.getX(), this.prowlerList.get(other).worldProwler.getZ(), prowler.reach * BESIDE);
                    }
                }
                worldProwler.setPreyTrunk(preyTrunk);
                worldProwler.move(seconds, this.worldWalker.getX(), this.worldWalker.getY(), this.worldWalker.getZ(), isOnGround && height < worldProwler.getReachHeight() && !this.isPeace());
                final boolean isCaught = this.catchWalker(worldProwler.isCaught());
                if (worldProwler.isHunting()) {
                    //One number more than the last kind when two kinds hunt at the same time
                    hunting = hunting == 0 || hunting == prowler.kind ? prowler.kind : lastKind + 1;
                }
                isBarking = isBarking || worldProwler.isBarking();
                //While it waits for the walker the hunt is not over
                final boolean isAfterWalker = worldProwler.isHunting() || worldProwler.isWaiting() && this.huntingList.contains(prowler);
                if (this.countHunt(prowler, prowler.animal, isAfterWalker, isCaught) && worldProwler.wasClose()) {
                    this.getAchievementScene().add(CLOSE_ESCAPES, 1);
                }
                worldProwler.getMatrix(this.matrixArray);
                prowler.worldProwlerMotion.move(seconds, worldProwler, this.worldWalker.getX(), this.worldWalker.getZ(), this.matrixArray);
                if (isCaught) {
                    prowler.worldProwlerMotion.clear();
                    this.startDeath(prowler.actorRig, prowler.animal, HEAD, MOUTH_SHARE, WorldDeathScene.ON_GROUND, worldProwler.getX(), worldProwler.getY(), worldProwler.getZ(),
                        worldProwler.getHeading(), prowler.reach * DEATH_REACH);
                    hunting = 0;
                    break;
                }
            }
        }
        this.setProwlerHunting(hunting);
        this.setProwlerBarking(isBarking);
    }

    private void setVisible(final ActorRig actorRig, final boolean isVisible)
    {
        this.setVisible(actorRig.getActor(), isVisible);
    }

    private void setVisible(final Actor actor, final boolean isVisible)
    {
        final ActorPart[] partArray = actor.getPartArray();
        for (int index = 0; index < partArray.length; index++) {
            partArray[index].setVisible(isVisible);
        }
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
        if (this.deathList.size() > 0) {
            this.deathList.get(0).getCamera(positionArray, targetArray);
            this.worldWalker.keepClear(targetArray, positionArray);
            return true;
        }
        float distance = cameraDistance;
        float height = cameraHeight;
        if (this.worldWalker.getMode() == WorldWalker.TRUNK || this.worldWalker.isOnWall()) {
            //Looks up along the trunk or the wall from the side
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
        if (this.isHunterHunting() && this.worldWalker.getMode() == WorldWalker.GROUND) {
            //Up to the sky, where the hunter comes from
            targetArray[1] += HUNTER_LOOK;
        }
        return true;
    }
}
