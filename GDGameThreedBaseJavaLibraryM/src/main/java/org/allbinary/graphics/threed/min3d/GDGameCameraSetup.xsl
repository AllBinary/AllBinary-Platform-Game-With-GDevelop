<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />

    <xsl:output method="html" indent="yes" />
    
    <xsl:template match="/game">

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

import min3d.core.Object3d;
import min3d.vos.Camera;

import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.threed.ThreedAnimation;
import org.allbinary.game.canvas.GDGameGlobals;
<xsl:for-each select="//cameras/world[achievements]" ><xsl:if test="position() = 1" >import org.allbinary.game.canvas.GDVariableNames;
</xsl:if></xsl:for-each>
import org.allbinary.game.layer.CameraLayer;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.graphics.displayable.DisplayInfoSingleton;
import org.allbinary.graphics.threed.OpenGLRatioProcessor;
import org.allbinary.graphics.threed.OpenGLPortraitRatioProcessor;
import org.allbinary.graphics.threed.SWTJOGLProcessor;
<xsl:for-each select="//cameras/world[skills]" ><xsl:if test="position() = 1" >import org.allbinary.graphics.threed.world.WorldHunter;
import org.allbinary.graphics.threed.world.WorldWalker;
</xsl:if></xsl:for-each>import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.log.PreLogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.game.canvas.GD<GD_CURRENT_INDEX>SpecialAnimationGlobals;

public class GD<GD_CURRENT_INDEX>GameCameraSetup extends GDGameCameraSetup
{
    private static final GD<GD_CURRENT_INDEX>GameCameraSetup instance = new GD<GD_CURRENT_INDEX>GameCameraSetup();

    /**
     * @return the instance
     */
    public static GD<GD_CURRENT_INDEX>GameCameraSetup getInstance() {
        return GD<GD_CURRENT_INDEX>GameCameraSetup.instance;
    }

    protected final LogUtil logUtil = LogUtil.getInstance();
        
    private final SceneStrings sceneStrings = SceneStrings.getInstance();

    private float initNearOffset = 0.0f;
    private float initVerticalOffset = 0.0f;
    private float initHorizontalOffset = 0.0f;

    private GD<GD_CURRENT_INDEX>GameCameraSetup()
    {
        super(GDGameCameraSetup.<xsl:for-each select="properties" ><xsl:if test="not(cameras)" >NONE</xsl:if></xsl:for-each><xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:for-each select="properties" ><xsl:for-each select="cameras" ><xsl:if test="position() = <GD_CURRENT_INDEX> + 1" ><xsl:value-of select="type" /></xsl:if></xsl:for-each></xsl:for-each></xsl:with-param></xsl:call-template>);
        
        <xsl:for-each select="properties" >
            <xsl:for-each select="cameras" >
                <xsl:if test="position() = <GD_CURRENT_INDEX> + 1 and type = 'thirdperson'" >
                    <xsl:for-each select="thirdperson" >
            this.distance = <xsl:value-of select="distance" />;
            this.height = <xsl:value-of select="height" />;
            this.targetHeight = <xsl:value-of select="targetHeight" />;
            this.smooth = <xsl:value-of select="smooth" />;
                    </xsl:for-each>
                </xsl:if>
            </xsl:for-each>
        </xsl:for-each>

        <xsl:for-each select="properties" >
            <xsl:for-each select="cameras" >
            
                    <xsl:if test="ratioProcessor = 'both'" >
            //Consumed by the AllBinaryToMin3dRenderer using the DisplayInfo custom dimension
            SWTJOGLProcessor.getInstance().setRatioProcessor(OpenGLRatioProcessor.getInstance());
                    </xsl:if>
                    <xsl:if test="ratioProcessor != 'both'" >
            //Consumed by the AllBinaryToMin3dRenderer using the DisplayInfo custom dimension
            SWTJOGLProcessor.getInstance().setRatioProcessor(OpenGLPortraitRatioProcessor.getInstance());
                    </xsl:if>
            </xsl:for-each>
        </xsl:for-each>    
        
    }

        <xsl:for-each select="properties" >
    public void process(final Camera camera, final StringMaker stringMaker) {
            
            final DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();
            
            //camera.frustum.frustrumWidthOffset(NoFrustrumWidthOffset.getInstance());
            
            <xsl:for-each select="cameras" >
                <xsl:if test="position() = <GD_CURRENT_INDEX> + 1 and type != 'none' and type != 'thirdperson'" >
                //camera position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" />
            //x is height, y is distance from game area, z is width            
            //if(CameraMotionGestureInputProcessor.getInstance().restore(scene, stringMaker)) {

            //} else 
            if(displayInfoSingleton.isPortrait()) {
            
                stringMaker.append("portrait: ");

                //MyCanvas aLastWidth: 385 aLastHeight: 639 Display Info: fullWidth: 1440 fullHeight: 2392 lastWidth: 385 lastHeight: 639 lastHalfWidth: 192 lastHalfHeight: 319
                //319.0, 900.0, -639.0->319.0, 0.0, -629.0
                //319.0, 815.0, -779.0->319.0, -625.0, -629.0
                
                //MyCanvas aLastWidth: 470 aLastHeight: 640 Display Info: fullWidth: 1800 fullHeight: 2448 lastWidth: 470 lastHeight: 640 lastHalfWidth: 235 lastHalfHeight: 320
                //195.0, 740.0, -835.0->205.0, -785.0, -765.0

            <xsl:for-each select="portrait" >
                <xsl:for-each select="position" >
                camera.position.x = <xsl:value-of select="x" />;
                camera.position.y = <xsl:value-of select="y" />;
                camera.position.z = <xsl:value-of select="z" />;
                </xsl:for-each>

                <xsl:for-each select="target" >
                camera.target.getPosition().x = <xsl:value-of select="x" />;
                camera.target.getPosition().y = <xsl:value-of select="y" />;
                camera.target.getPosition().z = <xsl:value-of select="z" />;
                </xsl:for-each>

                <xsl:for-each select="init" >
                initVerticalOffset = <xsl:value-of select="verticalOffset" />;
                initHorizontalOffset = <xsl:value-of select="horizontalOffset" />;
                initNearOffset = <xsl:value-of select="nearOffset" />;
                </xsl:for-each>

            </xsl:for-each>

            } else {
                stringMaker.append("landscape: ");
                
                //MyCanvas aLastWidth: 640 aLastHeight: 422 Display Info: fullWidth: 2560 fullHeight: 1688 lastWidth: 640 lastHeight: 422 lastHalfWidth: 320 lastHalfHeight: 211
                //-84.0, 640.0, -650.0->-54.0, -1980.0, 70.0
                
            <xsl:for-each select="landscape" >
                <xsl:for-each select="position" >
                camera.position.x = <xsl:value-of select="x" />;
                camera.position.y = <xsl:value-of select="y" />;
                camera.position.z = <xsl:value-of select="z" />;
                </xsl:for-each>

                <xsl:for-each select="target" >
                camera.target.getPosition().x = <xsl:value-of select="x" />;
                camera.target.getPosition().y = <xsl:value-of select="y" />;
                camera.target.getPosition().z = <xsl:value-of select="z" />;
                </xsl:for-each>
                
                <xsl:for-each select="init" >
                initVerticalOffset = <xsl:value-of select="verticalOffset" />;
                initHorizontalOffset = <xsl:value-of select="horizontalOffset" />;
                initNearOffset = <xsl:value-of select="nearOffset" />;
                </xsl:for-each>
                
            </xsl:for-each>

            }
            </xsl:if>
            </xsl:for-each>
    }
    
            <xsl:for-each select="cameras" >
                <xsl:if test="position() = <GD_CURRENT_INDEX> + 1 and type = 'thirdperson'" >
                    <xsl:for-each select="thirdperson" >
                    <xsl:if test="object" >
    @Override
    public BasicArrayList getTargetList() {
        return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="object" />GDGameLayerList;
    }
                    </xsl:if>
                    </xsl:for-each>
                    <xsl:for-each select="world[type = 'forest' and last = 'true']" >

    //The texts of this scene are over the forest of the scene before it
    private final GDGameWorld gdGameWorld = new GDGameLastForestWorld()<xsl:if test="achievements" > {
<xsl:call-template name="achievements" />
    }</xsl:if>;

    @Override
    public GDGameWorld getWorld() {
        return this.gdGameWorld;
    }
                    </xsl:for-each>
                    <xsl:for-each select="world[type = 'forest' and not(last = 'true')]" >

    private final GDGameWorld gdGameWorld = new GDGameForestWorld() {
        <xsl:if test="demo = 'true'" >
        @Override
        protected boolean isDemo() {
            return true;
        }

        </xsl:if>
<xsl:call-template name="achievements" />
        <xsl:for-each select="walker" >
        @Override
        protected BasicArrayList getWalkerList() {
            return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="object" />GDGameLayerList;
        }

        @Override
        protected float getForward() {
            return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="forward" />;
        }

        @Override
        protected float getTurn() {
            return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="turn" />;
        }

        @Override
        protected boolean isLeap() {
            return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="leap" /> != 0;
        }

        @Override
        protected void setNest(final boolean isAtNest) {
            GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="nest" /> = isAtNest ? 1 : 0;
        }

        <xsl:if test="surface" >
        @Override
        protected void setSurface(final int surface) {
            GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="surface" /> = surface;
        }
        </xsl:if>
        </xsl:for-each>
        <xsl:if test="pause" >
        @Override
        protected boolean isPaused() {
            return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="pause" /> != 0;
        }
        </xsl:if>
        <!-- Options with sliders for the volumes, only when the settings of the world name a scene variable for them -->
        <xsl:if test="options" >
        @Override
        protected boolean hasOptions() {
            return true;
        }

        @Override
        protected int getOptions() {
            return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="options" />;
        }

        @Override
        protected void setOptions(final int options) {
            GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="options" /> = options;
        }

        @Override
        protected void setVolumes(final int musicShare, final int soundShare) {
            GDGameGlobals.getInstance().setVolumeShares(musicShare, soundShare);
        }
        </xsl:if>
        <xsl:if test="dead" >
        @Override
        protected boolean hasDeathScene() {
            return true;
        }

        @Override
        protected boolean isDead() {
            return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="dead" /> != 0;
        }
        </xsl:if>
        <xsl:if test="level" >
        @Override
        protected int getLevel() {
            return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="level" />;
        }
        </xsl:if>
        <xsl:if test="stored" >
        @Override
        protected int getStored() {
            return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="stored" />;
        }
        </xsl:if>
        <xsl:if test="season" >
        @Override
        protected int getSeason() {
            return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="season" />;
        }
        </xsl:if>
        <xsl:if test="weather" >
        @Override
        protected int getWeather() {
            return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="weather" />;
        }
        </xsl:if>
        <xsl:if test="minutes" >
        @Override
        protected float getHour() {
            return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="minutes" /> / 60f;
        }
        </xsl:if>
        <xsl:for-each select="skills" >
        //Percent and seconds
        @Override
        protected void updateSkills(final WorldWalker worldWalker, final WorldHunter worldHunter) {
            final GD<GD_CURRENT_INDEX>SpecialAnimationGlobals globals = GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate();
            worldWalker.setShares(globals.<xsl:value-of select="run" /> / 100f<xsl:if test="weatherRun" > * globals.<xsl:value-of select="weatherRun" /> / 100f</xsl:if>, globals.<xsl:value-of select="climb" /> / 100f<xsl:if test="weatherClimb" > * globals.<xsl:value-of select="weatherClimb" /> / 100f</xsl:if>, globals.<xsl:value-of select="turn" /> / 100f, globals.<xsl:value-of select="leap" /> / 100f, globals.<xsl:value-of select="fall" /> / 100f);
            worldHunter.setMore(globals.<xsl:value-of select="patience" /><xsl:if test="weatherPatience" > + globals.<xsl:value-of select="weatherPatience" /></xsl:if>, globals.<xsl:value-of select="rest" />);
            <xsl:if test="safe" >worldWalker.setSafeShare(globals.<xsl:value-of select="safe" /> / 100f);</xsl:if>
            <xsl:if test="dive" >worldHunter.setDiveShare(globals.<xsl:value-of select="dive" /> / 100f);</xsl:if>
        }
        </xsl:for-each>
        <xsl:for-each select="(hunter | hunters)[hunting][1]" >
        @Override
        protected void setHunting(final boolean isHunting) {
            GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="hunting" /> = isHunting ? 1 : 0;
        }

        @Override
        protected void setCaught() {
            GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="caught" /> = 1;
        }
        <xsl:if test="kind" >
        //The number of the bird that hunts
        @Override
        protected void setHunterKind(final int kind) {
            GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="kind" /> = kind;
        }
        </xsl:if>
        </xsl:for-each>
        <xsl:if test="swimmers" >
        //The number of the animal of the lake that hunts
        @Override
        protected void setSwimmerHunting(final int swimmer) {
            GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="swimmers[1]/hunting" /> = swimmer;
        }
        </xsl:if>
        <xsl:if test="prowlers" >
        //The number of the animal on the ground that hunts
        @Override
        protected void setProwlerHunting(final int prowler) {
            GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="prowlers[1]/hunting" /> = prowler;
        }
        </xsl:if>
        <xsl:for-each select="prowlers[barking]" >
        <xsl:if test="position() = 1" >
        //1 while an animal stands below the walker and barks
        @Override
        protected void setProwlerBarking(final boolean isBarking) {
            GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="barking" /> = isBarking ? 1 : 0;
        }
        </xsl:if>
        </xsl:for-each>
        @Override
        protected void load() throws Exception {
        <xsl:if test="hardestLevel" >
            this.setHardestLevel(<xsl:value-of select="hardestLevel" />);
        </xsl:if>
        <xsl:for-each select="menuColors" >
            this.setMenuColors(<xsl:value-of select="text" />, <xsl:value-of select="button" />, <xsl:value-of select="selected" />);
        </xsl:for-each>
        <xsl:for-each select="walker" >
            this.addWalker("<xsl:value-of select="animal" />", "<xsl:value-of select="texture" />", <xsl:value-of select="size" />, <xsl:value-of select="runSpeed" />, <xsl:value-of select="climbSpeed" />, <xsl:value-of select="turnSpeed" />, <xsl:value-of select="leapSpeed" />, <xsl:value-of select="furLength" />, <xsl:value-of select="furShells" />, <xsl:value-of select="furDensity" />, <xsl:value-of select="furDroop" />);
        </xsl:for-each>
        <xsl:for-each select="hunter | hunters" >
            this.addHunter("<xsl:value-of select="animal" />", "<xsl:value-of select="texture" />", <xsl:value-of select="speed" />, <xsl:value-of select="diveSpeed" />, <xsl:value-of select="patience" />, <xsl:value-of select="rest" /><xsl:if test="firstLevel" >, <xsl:value-of select="firstLevel" /></xsl:if>);
            <xsl:if test="lands" >this.setHunterLands(new int[] {<xsl:value-of select="lands" />});</xsl:if>
            <xsl:if test="startHour" >this.setHunterHours(<xsl:value-of select="startHour" />, <xsl:value-of select="endHour" />);</xsl:if>
            <xsl:if test="circleRadius" >this.setHunterCircle(<xsl:value-of select="circleRadius" />, <xsl:value-of select="circleHeight" />);</xsl:if>
            <xsl:if test="cover" >this.setHunterCover(<xsl:value-of select="cover" />);</xsl:if>
            <xsl:if test="limbLevels" >this.setHunterLimbs(new int[] {<xsl:value-of select="limbLevels" />});</xsl:if>
            <xsl:if test="moreLevels" >this.setHunterMore(new int[] {<xsl:value-of select="moreLevels" />});</xsl:if>
            <xsl:if test="lastDiveSpeed" >this.setHunterLast(<xsl:value-of select="lastDiveSpeed" />, <xsl:value-of select="lastPatience" />, <xsl:value-of select="lastRest" />);</xsl:if>
        </xsl:for-each>
        <xsl:for-each select="swimmers" >
            this.addSwimmer("<xsl:value-of select="animal" />", "<xsl:value-of select="texture" />", <xsl:value-of select="dryLand" />, <xsl:value-of select="speed" />, <xsl:value-of select="chaseSpeed" />, <xsl:value-of select="patience" />, <xsl:value-of select="rest" />, <xsl:value-of select="reach" />);
            <xsl:if test="moreLevels" >this.setSwimmerMore(new int[] {<xsl:value-of select="moreLevels" />});</xsl:if>
            <xsl:if test="lastChaseSpeed" >this.setSwimmerLast(<xsl:value-of select="lastChaseSpeed" />, <xsl:value-of select="lastPatience" />);</xsl:if>
            <xsl:if test="leapHeight" >this.setSwimmerLeap(<xsl:value-of select="leapHeight" />);</xsl:if>
            <xsl:if test="streamHomes" >this.setSwimmerStreamHomes();</xsl:if>
            <xsl:if test="landSpeed" >this.setSwimmerLand(<xsl:value-of select="landDistance" />, <xsl:value-of select="landSpeed" />, <xsl:value-of select="lastLandSpeed" />, <xsl:value-of select="landHeight" />);</xsl:if>
        </xsl:for-each>
        <xsl:for-each select="prowlers" >
            this.addProwler("<xsl:value-of select="animal" />", "<xsl:value-of select="texture" />", <xsl:value-of select="dryLand" />, <xsl:value-of select="speed" />, <xsl:value-of select="chaseSpeed" />, <xsl:value-of select="rest" />, <xsl:value-of select="reach" />, <xsl:value-of select="calm" />, <xsl:value-of select="firstLevel" />);
            <xsl:if test="moreLevels" >this.setProwlerMore(new int[] {<xsl:value-of select="moreLevels" />});</xsl:if>
            <xsl:if test="lastChaseSpeed" >this.setProwlerLast(<xsl:value-of select="lastChaseSpeed" />, <xsl:value-of select="lastRest" />);</xsl:if>
            <xsl:if test="land" >this.setProwlerLand(<xsl:value-of select="land" />);</xsl:if>
            <xsl:if test="sight" >this.setProwlerSenses(<xsl:value-of select="sight" />, <xsl:value-of select="near" />, <xsl:value-of select="chaseSeconds" />);</xsl:if>
            <xsl:if test="earlyLevel" >this.setProwlerEarly(<xsl:value-of select="earlyLevel" />);</xsl:if>
            <xsl:if test="ambush" >this.setProwlerAmbush();</xsl:if>
            <xsl:if test="barking" >this.setProwlerBarks();</xsl:if>
            <xsl:if test="climbHeight" >this.setProwlerClimb(<xsl:value-of select="climbHeight" />, <xsl:value-of select="climbSpeed" />, <xsl:value-of select="crossHeight" />);</xsl:if>
        </xsl:for-each>
        <xsl:for-each select="models" >
            this.addModel(new GDGameWorldModel(<xsl:value-of select="scale" />, <xsl:value-of select="height" /><xsl:if test="pointer" >, true</xsl:if>) {
                <xsl:if test="pointer" >
                //The scene variable has meters
                @Override
                public float getReach() {
                    return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="pointer" /> * 100;
                }
                </xsl:if>
                <xsl:if test="size" >
                //The scene variable has percent
                @Override
                public float getSize() {
                    return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="size" /> / 100f;
                }
                </xsl:if>
                <xsl:if test="halo" >
                @Override
                public boolean isHalo() {
                    return <xsl:value-of select="halo" />;
                }
                </xsl:if>
                <xsl:if test="room" >
                @Override
                public float getRoom() {
                    return <xsl:value-of select="room" />;
                }
                </xsl:if>
                <xsl:if test="guide" >
                @Override
                public int getGuide() {
                    return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="guide" />;
                }
                </xsl:if>
                @Override
                public BasicArrayList getLayerList() {
                    return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="object" />GDGameLayerList;
                }
            }, "<xsl:value-of select="mesh" />", "<xsl:value-of select="texture" />", <xsl:value-of select="total" />);
        </xsl:for-each>
        }
    };

    @Override
    public GDGameWorld getWorld() {
        return this.gdGameWorld;
    }
                    </xsl:for-each>
                </xsl:if>
            </xsl:for-each>

    @Override
    public void updateFrustrum(final Camera camera, final float ratio) {
        
            <xsl:for-each select="cameras" >
                <xsl:if test="position() = <GD_CURRENT_INDEX> + 1 and type = 'thirdperson'" >
                    <xsl:for-each select="thirdperson" >
        camera.frustum.horizontalCenter(0.0f);
        camera.frustum.verticalCenter(0.0f);
        camera.frustum.shortSideLength(<xsl:value-of select="shortSideLength" />);
        camera.frustum.zNear(<xsl:value-of select="zNear" />);
        camera.frustum.zFar(<xsl:value-of select="zFar" />);
                    </xsl:for-each>
                </xsl:if>
            </xsl:for-each>

            <xsl:for-each select="cameras" >
                <xsl:if test="position() = <GD_CURRENT_INDEX> + 1 and type != 'none' and type != 'thirdperson'" >
                //camera position=<xsl:value-of select="position()" /> type=<xsl:value-of select="type" />
        //logUtil.put("ratio: " + ratio, this, "updateFrustrum");

        //Wider screen means horizontal center is larger.        
        //If ratio is more than 0.36 it is fine

            final DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();

            float horizontalOffset = 0.0f;
            float verticalOffset = 0.0f;
            float nearOffset = 0.0f;

            if(AndroidUtil.isAndroid()) {
                horizontalOffset = -0.08f;
                verticalOffset = 0.07f;
                nearOffset = 0.35f;
            }
                    
            //x is height, y is distance from game area, z is width            
            //if(CameraMotionGestureInputProcessor.getInstance().restore(scene, stringMaker)) {            

            //} else 
            if(displayInfoSingleton.isPortrait()) {
            
                //stringMaker.append("portrait: ");

                //MyCanvas aLastWidth: 385 aLastHeight: 639 Display Info: fullWidth: 1440 fullHeight: 2392 lastWidth: 385 lastHeight: 639 lastHalfWidth: 192 lastHalfHeight: 319
                //319.0, 900.0, -639.0->319.0, 0.0, -629.0
                //319.0, 815.0, -779.0->319.0, -625.0, -629.0
                
                //MyCanvas aLastWidth: 470 aLastHeight: 640 Display Info: fullWidth: 1800 fullHeight: 2448 lastWidth: 470 lastHeight: 640 lastHalfWidth: 235 lastHalfHeight: 320
                //195.0, 740.0, -835.0->205.0, -785.0, -765.0

            <xsl:for-each select="portrait" >
                <xsl:for-each select="frustrum" >
                camera.frustum.horizontalCenter(<xsl:value-of select="horizontalCenter" /> + horizontalOffset + (initHorizontalOffset * ratio));
                camera.frustum.verticalCenter(<xsl:value-of select="verticalCenter" /> + verticalOffset + (initVerticalOffset * ratio));
                <xsl:if test="zNear" >
                camera.frustum.zNear(<xsl:value-of select="zNear" /> + nearOffset + initNearOffset);
                </xsl:if>
                </xsl:for-each>

            </xsl:for-each>

            } else {
                //stringMaker.append("landscape: ");
                
                //MyCanvas aLastWidth: 640 aLastHeight: 422 Display Info: fullWidth: 2560 fullHeight: 1688 lastWidth: 640 lastHeight: 422 lastHalfWidth: 320 lastHalfHeight: 211
                //-84.0, 640.0, -650.0->-54.0, -1980.0, 70.0
                
            <xsl:for-each select="landscape" >
                <xsl:for-each select="frustrum" >
                camera.frustum.horizontalCenter(<xsl:value-of select="horizontalCenter" /> + horizontalOffset + (initHorizontalOffset * ratio));
                camera.frustum.verticalCenter(<xsl:value-of select="verticalCenter" /> + verticalOffset + (initVerticalOffset * ratio));
                <xsl:if test="zNear" >
                camera.frustum.zNear(<xsl:value-of select="zNear" /> + nearOffset + initNearOffset);
                </xsl:if>
                </xsl:for-each>
                
            </xsl:for-each>

            }
            </xsl:if>
            </xsl:for-each>
                
    }
    
        </xsl:for-each>
                
    public void processTarget(final CameraLayer cameraLayer, final Camera camera) {

        <xsl:for-each select="properties" >
            <xsl:for-each select="camera" >
                
        <xsl:choose>
            <xsl:when test="type='follow'" >
                
                //camera/type - follow
                //cameraLayer.updateCamera();
                
                final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
                
                if(this.gameGlobals.PlayerGDGameLayerList.size() <xsl:text disable-output-escaping="yes" >&gt;</xsl:text> 0) {
                    final GDGameLayer playerGDGameLayer = (GDGameLayer) this.gameGlobals.PlayerGDGameLayerList.get(0);

                    final ThreedAnimation threedAnimation = (ThreedAnimation) playerGDGameLayer.getIndexedAnimationInterface();

                    final Object3d object3d = threedAnimation.getObject3d();

                    camera.target = object3d;
                    
                    PreLogUtil.put("Player set as Follow Camera Target", this, this.sceneStrings.BUILD_SCENE);

                } else {
                    
                    camera.target = new Object3d(0, 0);
                    
                    PreLogUtil.put("Default Object set as Follow Camera Target", this, this.sceneStrings.BUILD_SCENE);
                }
                
            </xsl:when>

            <xsl:otherwise>
                //camera/type - simple or not set
                camera.target = new Object3d(0, 0);
                
                PreLogUtil.put("Default Object set as Simple Camera Target", this, this.sceneStrings.BUILD_SCENE);
            </xsl:otherwise>
        </xsl:choose>
                
            </xsl:for-each>
        </xsl:for-each>

    }            
        
}

    </xsl:template>

    <!-- What a world shows of the achievements, only when its settings have some -->
    <xsl:template name="achievements" >
        <xsl:for-each select="achievements" >
        private final GDGameAchievementScene gdGameAchievementScene = new GDGameAchievementScene() {
            @Override
            protected String getFile() {
                return "<xsl:value-of select="file" />";
            }

            @Override
            protected GDVariableNames getGlobals() {
                return GDGameGlobals.getInstance();
            }

            @Override
            protected GDVariableNames getScene() {
                return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate();
            }
            <xsl:if test="message" >
            @Override
            protected BasicArrayList getMessageList() {
                return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="message" />GDGameLayerList;
            }
            </xsl:if>
            <xsl:if test="rows" >
            @Override
            protected BasicArrayList getSummaryList() {
                return GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate().<xsl:value-of select="summary" />GDGameLayerList;
            }

            @Override
            protected BasicArrayList[] getNameArray() {
                final GD<GD_CURRENT_INDEX>SpecialAnimationGlobals globals = GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate();
                return new BasicArrayList[] {<xsl:for-each select="rows" ><xsl:if test="position() != 1" >, </xsl:if>globals.<xsl:value-of select="name" />GDGameLayerList</xsl:for-each>};
            }

            @Override
            protected BasicArrayList[] getTextArray() {
                final GD<GD_CURRENT_INDEX>SpecialAnimationGlobals globals = GD<GD_CURRENT_INDEX>SpecialAnimationGlobals.getInstanceOrCreate();
                return new BasicArrayList[] {<xsl:for-each select="rows" ><xsl:if test="position() != 1" >, </xsl:if>globals.<xsl:value-of select="text" />GDGameLayerList</xsl:for-each>};
            }
            </xsl:if>
        };

        @Override
        protected GDGameAchievementScene getAchievementScene() {
            return this.gdGameAchievementScene;
        }
        </xsl:for-each>
    </xsl:template>

</xsl:stylesheet>
