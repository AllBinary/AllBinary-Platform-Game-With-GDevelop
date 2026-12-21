<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:template match="/game">
<xsl:variable name="scene" select="layouts[position() = $GD_CURRENT_INDEX + 1]"/>
<xsl:variable name="external" select="externalLayouts[associatedLayout = $scene/name][last()]"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:variable name="symbolBOMB_MAX" select="(//variables)[18]/name"/>
<xsl:variable name="symbolBase" select="(//objects)[19]/name"/>
<xsl:variable name="symbolBomb" select="(//objects)[16]/name"/>
<xsl:variable name="symbolBullet" select="(//objects)[9]/name"/>
<xsl:variable name="symbolCount" select="(//objects)[17]/name"/>
<xsl:variable name="symbolEnemy" select="(//objectsGroups)[1]/name"/>
<xsl:variable name="symbolFire" select="(//objects)[12]/name"/>
<xsl:variable name="symbolInvader1" select="(//objects)[1]/name"/>
<xsl:variable name="symbolInvader2" select="(//objects)[2]/name"/>
<xsl:variable name="symbolInvader3" select="(//objects)[3]/name"/>
<xsl:variable name="symbolInvaderTimer" select="translate((//parameters)[238], '&quot;', '')"/>
<xsl:variable name="symbolLeft" select="(//objects)[10]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolRight" select="(//objects)[11]/name"/>
<xsl:variable name="symbolShip" select="(//objects)[7]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:variable name="symbolUFOTime" select="(//variables)[15]/name"/>
<xsl:variable name="symbolbombFrequency" select="(//variables)[19]/name"/>
<xsl:variable name="symbolcontrolsTimeoutTime" select="(//variables)[4]/name"/>
<xsl:variable name="symboldefaultDenominator" select="(//variables)[3]/name"/>
<xsl:variable name="symboldelayNominator" select="(//variables)[10]/name"/>
<xsl:variable name="symbolplayer_hold_num0_key" select="(//variables)[5]/name"/>
<xsl:variable name="symbolplayer_turnleft_key" select="(//variables)[7]/name"/>
<xsl:variable name="symbolplayer_turnright_key" select="(//variables)[6]/name"/>
<xsl:variable name="symbolrandomValue" select="(//variables)[17]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>//objectsGroupsAsString=,</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Canvas;
import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.input.GDRGameInputProcessor;
import org.allbinary.game.score.HighScore;
import org.allbinary.game.score.HighScores;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDCustomGameLayer;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.screen.DisplayPointScalar;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.input.motion.button.TouchScreenFactory;
import org.allbinary.math.LayerDistanceUtil;
import org.allbinary.math.RectangleCollisionUtil;
import org.allbinary.thread.NullRunnable;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.physics.velocity.VelocityProperties;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.logic.system.os.GenericOperatingSystem;
import org.allbinary.logic.system.os.OperatingSystemFactory;
import org.allbinary.thread.ABRunnable;
import org.allbinary.game.layout.GDUtil;

//LayoutCondition name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0SpecialAnimationConditionGDNodes extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0SpecialAnimationConditionGDNodes getInstance() {
        if (GD0SpecialAnimationConditionGDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0SpecialAnimationConditionGDNodes.instance = new GD0SpecialAnimationConditionGDNodes();
        }
        return ((GD0SpecialAnimationConditionGDNodes) GD0SpecialAnimationConditionGDNodes.instance);
    }

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final String EMPTY_STRING = this.stringUtil.@EMPTY_STRING;

    private final TouchScreenFactory touchScreenFactory = TouchScreenFactory.getInstance();

    private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();

    private final RectangleCollisionUtil rectangleCollisionUtil = RectangleCollisionUtil.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GroupLayerManagerListener groupLayerManagerListener = GroupLayerManagerListener.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDNodes gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(0);

    private final GDObjectStrings objectStrings = GDObjectStrings.getInstance();

    private final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();

    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

    private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

    private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

    private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

    private GD0SpecialAnimationConditionGDNodes() {
        super(AnimationBehavior.getInstance());
        try {
            this.@logUtil.putF(this.@commonStrings.START, this, this.@commonStrings.CONSTRUCTOR);
            //final int scale = scale2;
            final float scale = GD0LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = 1.0f;
            //departSceneConditionGDNode - //Condition - //DepartScene - GDNode
            final GDNode NODE_17119 = new GDNode(17119) {
                    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

                    private final String CONDITION_AS_STRING_17119 = 'Condition nodeId=N82655 - 17119 type=DepartScene parameters=,';

                    //SceneJustBegins - was //DepartScene - condition - At the beginning of the scene - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        if (this.gameGlobalsFactory.@newCanvas) {
                            this.logUtil.putF(this.CONDITION_AS_STRING_17119, this, this.commonStrings.@PROCESS);
                            return true;
                        }
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_17119 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_17119 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_17119, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17119] != null) {
                throw new RuntimeException('17119');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17119] = NODE_17119;
            //varSceneCnditionGDNode - //Condition - //VarScene - GDNode
            final GDNode NODE_17961 = new GDNode(17961) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_17961 = 'Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,9,: ';

                    //VarScene - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //this.logUtil.putF(CONDITION_AS_STRING_17961, this, this.commonStrings.PROCESS);
                        if (this.globals.@invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; 9) {
                            //this.logUtil.putF(CONDITION_AS_STRING_17961 + "VarScene processing", this, this.commonStrings.PROCESS);
                            super.processStatsE();
                            return true;
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_17961 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_17961 + "GD", this, this.commonStrings.PROCESS);
                            if (this.globals.@invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; 9) {
                                //this.logUtil.putF(CONDITION_AS_STRING_17961 + "VarScene processing", this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_17961, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17961] != null) {
                throw new RuntimeException('17961');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17961] = NODE_17961;
            //varSceneCnditionGDNode - //Condition - //VarScene - GDNode
            final GDNode NODE_17981 = new GDNode(17981) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_17981 = 'Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,9,: ';

                    //VarScene - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //this.logUtil.putF(CONDITION_AS_STRING_17981, this, this.commonStrings.PROCESS);
                        if (this.globals.@invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; 9) {
                            //this.logUtil.putF(CONDITION_AS_STRING_17981 + "VarScene processing", this, this.commonStrings.PROCESS);
                            super.processStatsE();
                            return true;
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_17981 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_17981 + "GD", this, this.commonStrings.PROCESS);
                            if (this.globals.@invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; 9) {
                                //this.logUtil.putF(CONDITION_AS_STRING_17981 + "VarScene processing", this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_17981, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17981] != null) {
                throw new RuntimeException('17981');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17981] = NODE_17981;
            //numberVariableConditionGDNode - //Condition - //NumberVariable - GDNode
            final GDNode NODE_18246 = new GDNode(18246) {
                    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_18246 = 'Condition nodeId=N83782 - 18246 type=NumberVariable parameters=</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text>,=,-1,';

                    //NumberVariable - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        boolean result = false;
                        //this.logUtil.putF(CONDITION_AS_STRING_18246, this, this.commonStrings.PROCESS);
                        if (this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text> == -1L) {
                            //this.logUtil.put(stringBuilder.append(CONDITION_AS_STRING_18246).toString(), this, this.commonStrings.PROCESS);
                            result = true;
                        } else {
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processIndex(final int index) throws Exception {
                        super.processIndexStats(index);
                        ////this.logUtil.putF(CONDITION_AS_STRING_18246 + "index", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_18246 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_18246 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18246, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18246] != null) {
                throw new RuntimeException('18246');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18246] = NODE_18246;
            //numberVariableConditionGDNode - //Condition - //NumberVariable - GDNode
            final GDNode NODE_18306 = new GDNode(18306) {
                    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_18306 = 'Condition nodeId=N83842 - 18306 type=NumberVariable parameters=</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text>,&lt;,gameTickTimeDelayHelper.startTime - 3000,';

                    //NumberVariable - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        boolean result = false;
                        //this.logUtil.putF(CONDITION_AS_STRING_18306, this, this.commonStrings.PROCESS);
                        if (this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text> &lt; gameTickTimeDelayHelper.@startTime - 3000) {
                            //this.logUtil.put(stringBuilder.append(CONDITION_AS_STRING_18306).toString(), this, this.commonStrings.PROCESS);
                            result = true;
                        } else {
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processIndex(final int index) throws Exception {
                        super.processIndexStats(index);
                        ////this.logUtil.putF(CONDITION_AS_STRING_18306 + "index", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_18306 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_18306 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18306, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18306] != null) {
                throw new RuntimeException('18306');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18306] = NODE_18306;
            //timerConditionGDNode - //Condition - //Timer - GDNode
            final GDNode NODE_18380 = new GDNode(18380) {
                    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

                    //2
                    private final String EVENT_AS_STRING_18375 = 'Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable=';

                    private final String CONDITION_AS_STRING_18380 = 'Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>),</xsl:text><xsl:value-of select="$symbolInvaderTimer"/><xsl:text>,';

                    //Timer - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        this.globals.@</xsl:text><xsl:value-of select="$symbolInvaderTimer"/><xsl:text>TimeDelayHelper.@delay = ((int) (1000 * this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>)));
                        //this.logUtil.put(new StringMaker().append(CONDITION_AS_STRING_18380).append(this.globals.</xsl:text><xsl:value-of select="$symbolInvaderTimer"/><xsl:text>TimeDelayHelper.getElapsed(this.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime)).append('/').append(this.globals.</xsl:text><xsl:value-of select="$symbolInvaderTimer"/><xsl:text>TimeDelayHelper.delay).toString(), this, this.commonStrings.PROCESS);
                        if (this.globals.@</xsl:text><xsl:value-of select="$symbolInvaderTimer"/><xsl:text>TimeDelayHelper.isTime(this.gameTickTimeDelayHelper.@startTime)) {
                            //this.logUtil.putF(CONDITION_AS_STRING_18380, this, this.commonStrings.PROCESS);                                
                            return true;
                        } else {
                            return false;
                        }
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_18380 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_18380 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18380, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18380] != null) {
                throw new RuntimeException('18380');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18380] = NODE_18380;
            //andConditionGDNode - //Condition - //BuiltinCommonInstructions::And - GDNode
            final GDNode NODE_18461 = new GDNode(18461) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_18461 = 'Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters=';

                    //BuiltinCommonInstructions::And - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        boolean result = true;
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18463].process()) {
                            result = false;
                        }
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18481].process()) {
                            result = false;
                        }
                        if (result) {
                            this.processSub();
                        }
                        return result;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        boolean result = true;
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18463].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                            result = false;
                        }
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18481].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                            result = false;
                        }
                        if (result) {
                            this.processMotionSub(motionGestureEvent, lastMotionGestureInput);
                        }
                        return result;
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        boolean result = true;
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18463].processGD(gameLayerArray)) {
                            result = false;
                        }
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18481].processGD(gameLayerArray)) {
                            result = false;
                        }
                        if (result) {
                            this.processArraySub(gameLayerArray);
                        }
                        return result;
                    }

                    @Override
                    public void processSub() throws Exception {
                        //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506].processCreate();
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18506].processCreate();
                        //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18528].process();
                        //Action nodeId=N84042 - 18506 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.Width(null) / 2),</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.Y(),,
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18506].processEnd();
                    }

                    @Override
                    public void processMotionSub(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506].processCreate();
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18506].processCreate();
                        //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18528].processMotion(motionGestureEvent, lastMotionGestureInput);
                        //Action nodeId=N84042 - 18506 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.Width(null) / 2),</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.Y(),,
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18506].processEnd();
                    }

                    @Override
                    public void processArraySub(final GDGameLayer[] gameLayerArray) throws Exception {
                        //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506].processGD(gameLayerArray);
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18506].processGD(this.gameGlobals.@tempGameLayerArray);
                        //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18528].processGD(gameLayerArray);
                        //Action nodeId=N84042 - 18506 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.Width(null) / 2),</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.Y(),,
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18506].processEnd();
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18461] != null) {
                throw new RuntimeException('18461');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18461] = NODE_18461;
            //varSceneCnditionGDNode - //Condition - //VarScene - GDNode
            final GDNode NODE_18463 = new GDNode(18463) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_18463 = 'Condition nodeId=N83999 - 18463 type=VarScene parameters=bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text>),: ';

                    //VarScene - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //this.logUtil.putF(CONDITION_AS_STRING_18463, this, this.commonStrings.PROCESS);
                        if (this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text>)) {
                            //this.logUtil.putF(CONDITION_AS_STRING_18463 + "VarScene processing", this, this.commonStrings.PROCESS);
                            super.processStatsE();
                            return true;
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_18463 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //Parent - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0 readOffset=0
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
                            //this.logUtil.putF(CONDITION_AS_STRING_18463 + "GD", this, this.commonStrings.PROCESS);
                            if (this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text>)) {
                                //this.logUtil.putF(CONDITION_AS_STRING_18463 + "VarScene processing", this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18463, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18463] != null) {
                throw new RuntimeException('18463');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18463] = NODE_18463;
            //varSceneCnditionGDNode - //Condition - //VarScene - GDNode
            final GDNode NODE_18481 = new GDNode(18481) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_18481 = 'Condition nodeId=N84017 - 18481 type=VarScene parameters=</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text>,&lt;,this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symbolbombFrequency"/><xsl:text>),: ';

                    //VarScene - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //this.logUtil.putF(CONDITION_AS_STRING_18481, this, this.commonStrings.PROCESS);
                        if (this.globals.@</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text> &lt; this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolbombFrequency"/><xsl:text>)) {
                            //this.logUtil.putF(CONDITION_AS_STRING_18481 + "VarScene processing", this, this.commonStrings.PROCESS);
                            super.processStatsE();
                            return true;
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_18481 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //Parent - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0 readOffset=0
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
                            //this.logUtil.putF(CONDITION_AS_STRING_18481 + "GD", this, this.commonStrings.PROCESS);
                            if (this.globals.@</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text> &lt; this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolbombFrequency"/><xsl:text>)) {
                                //this.logUtil.putF(CONDITION_AS_STRING_18481 + "VarScene processing", this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18481, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18481] != null) {
                throw new RuntimeException('18481');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18481] = NODE_18481;
            //andConditionGDNode - //Condition - //BuiltinCommonInstructions::And - GDNode
            final GDNode NODE_18615 = new GDNode(18615) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_18615 = 'Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters=';

                    //BuiltinCommonInstructions::And - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        boolean result = true;
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18617].process()) {
                            result = false;
                        }
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18635].process()) {
                            result = false;
                        }
                        if (result) {
                            this.processSub();
                        }
                        return result;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        boolean result = true;
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18617].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                            result = false;
                        }
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18635].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                            result = false;
                        }
                        if (result) {
                            this.processMotionSub(motionGestureEvent, lastMotionGestureInput);
                        }
                        return result;
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        boolean result = true;
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18617].processGD(gameLayerArray)) {
                            result = false;
                        }
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18635].processGD(gameLayerArray)) {
                            result = false;
                        }
                        if (result) {
                            this.processArraySub(gameLayerArray);
                        }
                        return result;
                    }

                    @Override
                    public void processSub() throws Exception {
                        //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660].processCreate();
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18660].processCreate();
                        //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18682].process();
                        //Action nodeId=N84196 - 18660 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.Width(null) / 2),</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.Y(),,
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18660].processEnd();
                    }

                    @Override
                    public void processMotionSub(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660].processCreate();
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18660].processCreate();
                        //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18682].processMotion(motionGestureEvent, lastMotionGestureInput);
                        //Action nodeId=N84196 - 18660 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.Width(null) / 2),</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.Y(),,
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18660].processEnd();
                    }

                    @Override
                    public void processArraySub(final GDGameLayer[] gameLayerArray) throws Exception {
                        //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660].processGD(gameLayerArray);
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18660].processGD(this.gameGlobals.@tempGameLayerArray);
                        //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18682].processGD(gameLayerArray);
                        //Action nodeId=N84196 - 18660 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.Width(null) / 2),</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.Y(),,
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18660].processEnd();
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18615] != null) {
                throw new RuntimeException('18615');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18615] = NODE_18615;
            //varSceneCnditionGDNode - //Condition - //VarScene - GDNode
            final GDNode NODE_18617 = new GDNode(18617) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_18617 = 'Condition nodeId=N84153 - 18617 type=VarScene parameters=bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text>),: ';

                    //VarScene - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //this.logUtil.putF(CONDITION_AS_STRING_18617, this, this.commonStrings.PROCESS);
                        if (this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text>)) {
                            //this.logUtil.putF(CONDITION_AS_STRING_18617 + "VarScene processing", this, this.commonStrings.PROCESS);
                            super.processStatsE();
                            return true;
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_18617 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //Parent - Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> offset=0 readOffset=0
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = gameLayerArray[5];
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.@gdObject);
                            //this.logUtil.putF(CONDITION_AS_STRING_18617 + "GD", this, this.commonStrings.PROCESS);
                            if (this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text>)) {
                                //this.logUtil.putF(CONDITION_AS_STRING_18617 + "VarScene processing", this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18617, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18617] != null) {
                throw new RuntimeException('18617');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18617] = NODE_18617;
            //varSceneCnditionGDNode - //Condition - //VarScene - GDNode
            final GDNode NODE_18635 = new GDNode(18635) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_18635 = 'Condition nodeId=N84171 - 18635 type=VarScene parameters=</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text>,&lt;,this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symbolbombFrequency"/><xsl:text>),: ';

                    //VarScene - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //this.logUtil.putF(CONDITION_AS_STRING_18635, this, this.commonStrings.PROCESS);
                        if (this.globals.@</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text> &lt; this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolbombFrequency"/><xsl:text>)) {
                            //this.logUtil.putF(CONDITION_AS_STRING_18635 + "VarScene processing", this, this.commonStrings.PROCESS);
                            super.processStatsE();
                            return true;
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_18635 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //Parent - Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> offset=0 readOffset=0
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = gameLayerArray[5];
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.@gdObject);
                            //this.logUtil.putF(CONDITION_AS_STRING_18635 + "GD", this, this.commonStrings.PROCESS);
                            if (this.globals.@</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text> &lt; this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolbombFrequency"/><xsl:text>)) {
                                //this.logUtil.putF(CONDITION_AS_STRING_18635 + "VarScene processing", this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18635, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18635] != null) {
                throw new RuntimeException('18635');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18635] = NODE_18635;
            //andConditionGDNode - //Condition - //BuiltinCommonInstructions::And - GDNode
            final GDNode NODE_18775 = new GDNode(18775) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_18775 = 'Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters=';

                    //BuiltinCommonInstructions::And - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        boolean result = true;
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18777].process()) {
                            result = false;
                        }
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18795].process()) {
                            result = false;
                        }
                        if (result) {
                            this.processSub();
                        }
                        return result;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        boolean result = true;
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18777].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                            result = false;
                        }
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18795].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                            result = false;
                        }
                        if (result) {
                            this.processMotionSub(motionGestureEvent, lastMotionGestureInput);
                        }
                        return result;
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        boolean result = true;
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18777].processGD(gameLayerArray)) {
                            result = false;
                        }
                        //subInstructions - //Condition - //VarScene - call
                        if (!this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18795].processGD(gameLayerArray)) {
                            result = false;
                        }
                        if (result) {
                            this.processArraySub(gameLayerArray);
                        }
                        return result;
                    }

                    @Override
                    public void processSub() throws Exception {
                        //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18820].processCreate();
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18820].processCreate();
                        //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18842].process();
                        //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18860].process();
                        //Action nodeId=N84356 - 18820 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.Width(null) / 2),</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.Y(),,
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18820].processEnd();
                    }

                    @Override
                    public void processMotionSub(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18820].processCreate();
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18820].processCreate();
                        //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18842].processMotion(motionGestureEvent, lastMotionGestureInput);
                        //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18860].processMotion(motionGestureEvent, lastMotionGestureInput);
                        //Action nodeId=N84356 - 18820 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.Width(null) / 2),</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.Y(),,
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18820].processEnd();
                    }

                    @Override
                    public void processArraySub(final GDGameLayer[] gameLayerArray) throws Exception {
                        //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18820].processGD(gameLayerArray);
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18820].processGD(this.gameGlobals.@tempGameLayerArray);
                        //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18842].processGD(gameLayerArray);
                        //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18860].processGD(gameLayerArray);
                        //Action nodeId=N84356 - 18820 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.Width(null) / 2),</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.Y(),,
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18820].processEnd();
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18775] != null) {
                throw new RuntimeException('18775');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18775] = NODE_18775;
            //varSceneCnditionGDNode - //Condition - //VarScene - GDNode
            final GDNode NODE_18777 = new GDNode(18777) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_18777 = 'Condition nodeId=N84313 - 18777 type=VarScene parameters=bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text>),: ';

                    //VarScene - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //this.logUtil.putF(CONDITION_AS_STRING_18777, this, this.commonStrings.PROCESS);
                        if (this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text>)) {
                            //this.logUtil.putF(CONDITION_AS_STRING_18777 + "VarScene processing", this, this.commonStrings.PROCESS);
                            super.processStatsE();
                            return true;
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_18777 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //Parent - Object - found - //id=15200 for </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> offset=0 readOffset=0
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer = gameLayerArray[6];
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.@gdObject);
                            //this.logUtil.putF(CONDITION_AS_STRING_18777 + "GD", this, this.commonStrings.PROCESS);
                            if (this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text>)) {
                                //this.logUtil.putF(CONDITION_AS_STRING_18777 + "VarScene processing", this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18777, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18777] != null) {
                throw new RuntimeException('18777');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18777] = NODE_18777;
            //varSceneCnditionGDNode - //Condition - //VarScene - GDNode
            final GDNode NODE_18795 = new GDNode(18795) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_18795 = 'Condition nodeId=N84331 - 18795 type=VarScene parameters=</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text>,&lt;,this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symbolbombFrequency"/><xsl:text>),: ';

                    //VarScene - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //this.logUtil.putF(CONDITION_AS_STRING_18795, this, this.commonStrings.PROCESS);
                        if (this.globals.@</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text> &lt; this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolbombFrequency"/><xsl:text>)) {
                            //this.logUtil.putF(CONDITION_AS_STRING_18795 + "VarScene processing", this, this.commonStrings.PROCESS);
                            super.processStatsE();
                            return true;
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_18795 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //Parent - Object - found - //id=15200 for </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> offset=0 readOffset=0
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer = gameLayerArray[6];
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.@gdObject);
                            //this.logUtil.putF(CONDITION_AS_STRING_18795 + "GD", this, this.commonStrings.PROCESS);
                            if (this.globals.@</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text> &lt; this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolbombFrequency"/><xsl:text>)) {
                                //this.logUtil.putF(CONDITION_AS_STRING_18795 + "VarScene processing", this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18795, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18795] != null) {
                throw new RuntimeException('18795');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18795] = NODE_18795;
            //posXConditionGDNode - //Condition - //PosX - GDNode
            final GDNode NODE_18975 = new GDNode(18975) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_18975 = 'Condition nodeId=N84511 - 18975 type=PosX parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,&lt;,60,';

                    //PosX - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //if(true) throw new RuntimeException();
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_18975 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //Parent - ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> offset=0 readOffset=0
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = gameLayerArray[0];
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
                            //this.logUtil.put(stringBuilder.append("18975 ").append(commonLabels.INDEX_LABEL).appendint(index).append(" </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.getXP()").append(</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.getXP()).append(" 60").append(60).toString(), this, this.commonStrings.PROCESS);
                            if (</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.getXP() &lt; 60) {
                                //this.logUtil.putF(CONDITION_AS_STRING_18975, this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18975, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18975] != null) {
                throw new RuntimeException('18975');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18975] = NODE_18975;
            //varSceneCnditionGDNode - //Condition - //VarScene - GDNode
            final GDNode NODE_19034 = new GDNode(19034) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19034 = 'Condition nodeId=N84570 - 19034 type=VarScene parameters=</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>,&amp;gt;,0.1,: ';

                    //VarScene - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //this.logUtil.putF(CONDITION_AS_STRING_19034, this, this.commonStrings.PROCESS);
                        if (this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> &gt; 0.1d) {
                            //this.logUtil.putF(CONDITION_AS_STRING_19034 + "VarScene processing", this, this.commonStrings.PROCESS);
                            super.processStatsE();
                            return true;
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_19034 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //Parent - ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> offset=0 readOffset=0
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = gameLayerArray[0];
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
                            //this.logUtil.putF(CONDITION_AS_STRING_19034 + "GD", this, this.commonStrings.PROCESS);
                            if (this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> &gt; 0.1d) {
                                //this.logUtil.putF(CONDITION_AS_STRING_19034 + "VarScene processing", this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19034, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19034] != null) {
                throw new RuntimeException('19034');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19034] = NODE_19034;
            //posXConditionGDNode - //Condition - //PosX - GDNode
            final GDNode NODE_19077 = new GDNode(19077) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19077 = 'Condition nodeId=N84613 - 19077 type=PosX parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,&amp;gt;,this.gdUtil.SceneWindowWidth(),';

                    //PosX - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //if(true) throw new RuntimeException();
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_19077 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //Parent - ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> offset=0 readOffset=0
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = gameLayerArray[0];
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
                            //this.logUtil.put(stringBuilder.append("19077 ").append(commonLabels.INDEX_LABEL).appendint(index).append(" </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.getXP()").append(</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.getXP()).append(" this.gdUtil.SceneWindowWidth()").append(this.gdUtil.SceneWindowWidth()).toString(), this, this.commonStrings.PROCESS);
                            if (</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.getXP() &gt; this.gdUtil.SceneWindowWidth()) {
                                //this.logUtil.putF(CONDITION_AS_STRING_19077, this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19077, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19077] != null) {
                throw new RuntimeException('19077');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19077] = NODE_19077;
            //CollisionNP - //collisionNPConditionGDNode
            final GDNode NODE_19171 = new GDNode(19171) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19171 = 'Condition nodeId=N84707 - 19171 type=CollisionNP parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,,';

                    //CollisionNP - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        boolean result = false;
                        //CollisionNP - objectsGroups - //</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>
                        final int </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Size2 = this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.size();
                        for (int </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index2 = 0; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index2 &lt; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Size2; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index2++) {
                            //final BasicArrayList gdObjectList2 = ((BasicArrayList) this.globals.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDObjectListOfList.get(</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index2));
                            final BasicArrayList gdGameLayerList2 = (((BasicArrayList) this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.get(</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index2)));
                            //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDObjectList;
                            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList;
                            //while instead of for since the index is changed in the loop
                            int index2 = 0;
                            while (index2 &lt; gdGameLayerList2.size()) {
                                final int initialSize2 = gdGameLayerList2.size();
                                final GDGameLayer gameLayer2 = ((GDGameLayer) gdGameLayerList2.get(index2));
                                //while instead of for since the index is changed in the loop
                                int index = 0;
                                while (index &lt; gdGameLayerList.size()) {
                                    final int initialSize = gdGameLayerList.size();
                                    final GDGameLayer gameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                                    if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                                        if (gameLayer2.isDestroyed()) {
                                            this.logUtil.putF(this.CONDITION_AS_STRING_19171 + ' Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                            return result;
                                        }
                                        //CollisionNP - </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>=14644 - parent or sibling usage 0 + 0
                                        this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                        this.gameGlobals.@tempGameLayerArray[1] = gameLayer;
                                        //</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer;
                                        this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                        //</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25;
                                        this.gameGlobals.@tempGameLayerArray[44] = gameLayer;
                                        //name=conditions
                                        result = true;
                                    }
                                    if (initialSize &gt; gdGameLayerList.size()) {
                                        index--;
                                    }
                                    index++;
                                }
                                if (initialSize2 &gt; gdGameLayerList2.size()) {
                                    index2--;
                                }
                                index2++;
                            }
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processIndex(final int index3) throws Exception {
                        super.processStats();
                        boolean result = false;
                        //CollisionNP - objectsGroups - //</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>
                        final int </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Size2 = this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.size();
                        for (int </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index2 = 0; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index2 &lt; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Size2; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index2++) {
                            //final BasicArrayList gdObjectList2 = ((BasicArrayList) this.globals.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDObjectListOfList.get(</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index2));
                            final BasicArrayList gdGameLayerList2 = (((BasicArrayList) this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.get(</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index2)));
                            //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDObjectList;
                            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList;
                            //final int </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Size2 = gdGameLayerList.size();
                            final GDGameLayer gameLayer2 = ((GDGameLayer) gdGameLayerList2.get(index3));
                            //while instead of for since the index is changed in the loop
                            int index = 0;
                            while (index &lt; gdGameLayerList.size()) {
                                final int initialSize = gdGameLayerList.size();
                                final GDGameLayer gameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                                    if (gameLayer2.isDestroyed()) {
                                        this.logUtil.putF(this.CONDITION_AS_STRING_19171 + ' Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                        return result;
                                    }
                                    //CollisionNP - </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>=14644 - parent or sibling usage 0 + 0
                                    this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                    this.gameGlobals.@tempGameLayerArray[1] = gameLayer;
                                    //</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer;
                                    this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                    //</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25;
                                    this.gameGlobals.@tempGameLayerArray[44] = gameLayer;
                                    //name=conditions
                                    result = true;
                                }
                                if (initialSize &gt; gdGameLayerList.size()) {
                                    index--;
                                }
                                index++;
                            }
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_19171 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        boolean result = false;
                        try {
                            //List - //Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>
                            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList;
                            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                            if (</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.size() == 0) {
                                return false;
                            }
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25 = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.get(0));
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>25 = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25.@gdObject);
                            //List - //ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>
                            final int sizeG = this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.size();
                            for (int indexG = 0; indexG &lt; sizeG; indexG++) {
                                final BasicArrayList </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerList = ((BasicArrayList) this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.get(indexG));
                                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                                if (</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerList.size() == 0) {
                                    return false;
                                }
                                final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerList.get(0));
                                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
                                if (</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25.getCollidableInferface().isCollision(</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25, </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer)) {
                                    if (</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25.isDestroyed()) {
                                        this.logUtil.putF(this.CONDITION_AS_STRING_19171 + ' GD Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                        return result;
                                    }
                                    //CollisionNP - </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>=14644 - parent or sibling usage 0 + 0
                                    gameLayerArray[0] = </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer;
                                    gameLayerArray[44] = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25;
                                    result = true;
                                }
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19171, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return result;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19171] != null) {
                throw new RuntimeException('19171');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19171] = NODE_19171;
            //varSceneCnditionGDNode - //Condition - //VarScene - GDNode
            final GDNode NODE_19241 = new GDNode(19241) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19241 = 'Condition nodeId=N84777 - 19241 type=VarScene parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,3,: ';

                    //VarScene - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //this.logUtil.putF(CONDITION_AS_STRING_19241, this, this.commonStrings.PROCESS);
                        if (this.globals.@enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; 3) {
                            //this.logUtil.putF(CONDITION_AS_STRING_19241 + "VarScene processing", this, this.commonStrings.PROCESS);
                            super.processStatsE();
                            return true;
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_19241 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_19241 + "GD", this, this.commonStrings.PROCESS);
                            if (this.globals.@enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; 3) {
                                //this.logUtil.putF(CONDITION_AS_STRING_19241 + "VarScene processing", this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19241, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19241] != null) {
                throw new RuntimeException('19241');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19241] = NODE_19241;
            //varSceneCnditionGDNode - //Condition - //VarScene - GDNode
            final GDNode NODE_19301 = new GDNode(19301) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19301 = 'Condition nodeId=N84837 - 19301 type=VarScene parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,7,: ';

                    //VarScene - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //this.logUtil.putF(CONDITION_AS_STRING_19301, this, this.commonStrings.PROCESS);
                        if (this.globals.@enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; 7) {
                            //this.logUtil.putF(CONDITION_AS_STRING_19301 + "VarScene processing", this, this.commonStrings.PROCESS);
                            super.processStatsE();
                            return true;
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_19301 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_19301 + "GD", this, this.commonStrings.PROCESS);
                            if (this.globals.@enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; 7) {
                                //this.logUtil.putF(CONDITION_AS_STRING_19301 + "VarScene processing", this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19301, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19301] != null) {
                throw new RuntimeException('19301');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19301] = NODE_19301;
            //varSceneCnditionGDNode - //Condition - //VarScene - GDNode
            final GDNode NODE_19361 = new GDNode(19361) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19361 = 'Condition nodeId=N84897 - 19361 type=VarScene parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,12,: ';

                    //VarScene - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //this.logUtil.putF(CONDITION_AS_STRING_19361, this, this.commonStrings.PROCESS);
                        if (this.globals.@enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; 12) {
                            //this.logUtil.putF(CONDITION_AS_STRING_19361 + "VarScene processing", this, this.commonStrings.PROCESS);
                            super.processStatsE();
                            return true;
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_19361 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_19361 + "GD", this, this.commonStrings.PROCESS);
                            if (this.globals.@enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; 12) {
                                //this.logUtil.putF(CONDITION_AS_STRING_19361 + "VarScene processing", this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19361, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19361] != null) {
                throw new RuntimeException('19361');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19361] = NODE_19361;
            //varSceneCnditionGDNode - //Condition - //VarScene - GDNode
            final GDNode NODE_19421 = new GDNode(19421) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19421 = 'Condition nodeId=N84957 - 19421 type=VarScene parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,18,: ';

                    //VarScene - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //this.logUtil.putF(CONDITION_AS_STRING_19421, this, this.commonStrings.PROCESS);
                        if (this.globals.@enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; 18) {
                            //this.logUtil.putF(CONDITION_AS_STRING_19421 + "VarScene processing", this, this.commonStrings.PROCESS);
                            super.processStatsE();
                            return true;
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_19421 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_19421 + "GD", this, this.commonStrings.PROCESS);
                            if (this.globals.@enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; 18) {
                                //this.logUtil.putF(CONDITION_AS_STRING_19421 + "VarScene processing", this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19421, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19421] != null) {
                throw new RuntimeException('19421');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19421] = NODE_19421;
            //varSceneCnditionGDNode - //Condition - //VarScene - GDNode
            final GDNode NODE_19481 = new GDNode(19481) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19481 = 'Condition nodeId=N85017 - 19481 type=VarScene parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,23,: ';

                    //VarScene - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //this.logUtil.putF(CONDITION_AS_STRING_19481, this, this.commonStrings.PROCESS);
                        if (this.globals.@enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; 23) {
                            //this.logUtil.putF(CONDITION_AS_STRING_19481 + "VarScene processing", this, this.commonStrings.PROCESS);
                            super.processStatsE();
                            return true;
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_19481 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_19481 + "GD", this, this.commonStrings.PROCESS);
                            if (this.globals.@enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> &lt; 23) {
                                //this.logUtil.putF(CONDITION_AS_STRING_19481 + "VarScene processing", this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19481, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19481] != null) {
                throw new RuntimeException('19481');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19481] = NODE_19481;
            //sourisBoutonConditionGDNode - //Condition - //SourisBouton - GDNode
            final GDNode NODE_19564 = new GDNode(19564) {
                    private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();

                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19564 = 'Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,';

                    //MouseButton - //SourisBouton - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //Action - //ShowLayer - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19578].process();
                        //Action - //Show - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19592].process();
                        //Action - //Show - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19606].process();
                        //Action - //Show - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19620].process();
                        //Action - //SetNumberVariable - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19634].process();
                        //Event nodeId=N85188 - 19652 position=1 type=BuiltinCommonInstructions::Standard disable=
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19652].process();
                        //Event nodeId=N85255 - 19719 position=2 type=BuiltinCommonInstructions::Standard disable=
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19719].process();
                        //Event nodeId=N85322 - 19786 position=3 type=BuiltinCommonInstructions::Standard disable=
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19786].process();
                        return true;
                    }

                    private boolean released = true;

                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_19564, this, this.commonStrings.PROCESS);
                        if (motionGestureEvent.getMotionGesture() == this.touchMotionGestureFactory.@RELEASED) {
                            //this.logUtil.putF(CONDITION_AS_STRING_19564 + "released", this, this.commonStrings.PROCESS);
                            this.released = true;
                            return false;
                        }
                        if (motionGestureEvent.getMotionGesture() == this.touchMotionGestureFactory.@PRESSED) {
                            //this.logUtil.putF(CONDITION_AS_STRING_19564 + "pressed", this, this.commonStrings.PROCESS);
                            this.released = false;
                        }
                        if (this.released) {
                            return false;
                        }
                        //Action - //ShowLayer - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19578].processMotion(motionGestureEvent, lastMotionGestureInput);
                        //Action - //Show - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19592].processMotion(motionGestureEvent, lastMotionGestureInput);
                        //Action - //Show - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19606].processMotion(motionGestureEvent, lastMotionGestureInput);
                        //Action - //Show - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19620].processMotion(motionGestureEvent, lastMotionGestureInput);
                        //Action - //SetNumberVariable - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19634].processMotion(motionGestureEvent, lastMotionGestureInput);
                        //Event nodeId=N85188 - 19652 position=1 type=BuiltinCommonInstructions::Standard disable=
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19652].processMotion(motionGestureEvent, lastMotionGestureInput);
                        //Event nodeId=N85255 - 19719 position=2 type=BuiltinCommonInstructions::Standard disable=
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19719].processMotion(motionGestureEvent, lastMotionGestureInput);
                        //Event nodeId=N85322 - 19786 position=3 type=BuiltinCommonInstructions::Standard disable=
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19786].processMotion(motionGestureEvent, lastMotionGestureInput);
                        return true;
                    }

                    public boolean processReleased() throws Exception {
                        this.processReleasedStats();
                        //Action - //ShowLayer - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19578].processReleased();
                        //Action - //Show - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19592].processReleased();
                        //Action - //Show - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19606].processReleased();
                        //Action - //Show - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19620].processReleased();
                        //Action - //SetNumberVariable - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19634].processReleased();
                        //Event nodeId=N85188 - 19652 position=1 type=BuiltinCommonInstructions::Standard disable=
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19652].processReleased();
                        //Event nodeId=N85255 - 19719 position=2 type=BuiltinCommonInstructions::Standard disable=
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19719].processReleased();
                        //Event nodeId=N85322 - 19786 position=3 type=BuiltinCommonInstructions::Standard disable=
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19786].processReleased();
                        return true;
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_19564 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19564, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19564] != null) {
                throw new RuntimeException('19564');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19564] = NODE_19564;
            //sourisSurObjetConditionGDNode - //Condition - //IsCursorOnObject - //release= - //press=found //inverted= - GDNode
            final GDNode NODE_19657 = new GDNode(19657) {
                    private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();

                    private final RectangleCollisionUtil rectangleCollisionUtil = RectangleCollisionUtil.getInstance();

                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19657 = 'Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,,yes,,';

                    //IsCursorOnObject - runnable
                    private final Runnable runnable = new ABRunnable() {
                        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                        private final LogUtil logUtil = LogUtil.getInstance();

                        private final CommonStrings commonStrings = CommonStrings.getInstance();

                        private final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();

                        private final GDUtil gdUtil = GDUtil.getInstance();

                        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                        @Override
                        public void run() {
                            try {
                                //this.logUtil.putF(CONDITION_AS_STRING_19657 + "run", this, this.commonStrings.PROCESS);
                                this.gdNodeStatsFactory.push(0, 19657);
                                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19676].process();
                                this.gdNodeStatsFactory.push(1, 19657);
                            } catch (Exception e_a2) {
                                this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + 'Runnable', this, this.commonStrings.@RUN, e_a2);
                            }
                        }

                    };

                    //IsCursorOnObject - was //SourisSurObjet - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //if(this.currentRunnable != this.runnable) {
                        this.currentRunnable = this.runnable;
                        //}
                        return true;
                    }

                    //lastPointGDNode
                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //Rectangle </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>Rectangle = null;                                        
                        final int size = this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.size();
                        //final int size = this.globals.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>RectangleList.size();
                        GDGameLayer gameLayer;
                        for (int index = 0; index &lt; size; index++) {
                            //final GPoint rectangePoint = </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>Rectangle.getPoint();
                            gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.get(index));
                            //this.logUtil.putF("this.globals.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer - Not Null", this, this.commonStrings.PROCESS);
                            final GPoint point = motionGestureEvent.getCurrentPoint();
                            //if (rectangleCollisionUtil.isInside(rectangePoint.getX(), rectangePoint.getY() - 2, </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>Rectangle.getMaxX(), </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>Rectangle.getMaxY() + 2, point.getX(), point.getY()))
                            if (this.rectangleCollisionUtil.isInside(gameLayer.getXP(), gameLayer.getYP() - 2, gameLayer.getX2(), gameLayer.getY2() + 2, point.getX(), point.getY())) {
                                //final MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
                                if (lastMotionGestureInput === this.touchMotionGestureFactory.@PRESSED) {
                                    //this.logUtil.putF(CONDITION_AS_STRING_19657 + "press", this, this.commonStrings.PROCESS);
                                    return this.process();
                                } else if (lastMotionGestureInput === this.touchMotionGestureFactory.@RELEASED) {
                                    //this.logUtil.putF(CONDITION_AS_STRING_19657 + "release", this, this.commonStrings.PROCESS);
                                    this.processReleased();
                                }
                            } else {
                                //Release button when not in button area
                                this.processReleased();
                            }
                        }
                        //Always false as the runnable does the real processing
                        return false;
                    }

                    @Override
                    public boolean processReleased() throws Exception {
                        super.processReleasedStats();
                        if (this.currentRunnable !== NullRunnable.getInstance()) {
                            //this.logUtil.putF(CONDITION_AS_STRING_19657 + "released", this, this.commonStrings.PROCESS);
                            this.currentRunnable = NullRunnable.getInstance();
                            //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19676].processReleased();
                        } else {
                        }
                        return true;
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_19657 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19657, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19657] != null) {
                throw new RuntimeException('19657');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19657] = NODE_19657;
            this.gdNodes.@runnableList.add(this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19657]);
            //posXConditionGDNode - //Condition - //PosX - GDNode
            final GDNode NODE_19681 = new GDNode(19681) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19681 = 'Condition nodeId=N85217 - 19681 type=PosX parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&amp;gt;,50,';

                    //PosX - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //gdObjectName=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
                        final int size = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size();
                        GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
                        GDObject </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>;
                        for (int index = 0; index &lt; size; index++) {
                            </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(index));
                            </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject;
                            //this.logUtil.putF(stringBuilder.append("19681 ").append(commonLabels.INDEX_LABEL).appendint(index).append(" </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.getXP()").appendint(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.getXP()).append(" 50").appendint(50).toString(), this, this.commonStrings.PROCESS);
                            if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.getXP() &gt; 50) {
                                //this.logUtil.putF(CONDITION_AS_STRING_19681, this, this.commonStrings.PROCESS);
                                return true;
                            }
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_19681 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_19681 + "GD", this, this.commonStrings.PROCESS);
                            if (true) {
                                throw new RuntimeException();
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19681, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19681] != null) {
                throw new RuntimeException('19681');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19681] = NODE_19681;
            //sourisSurObjetConditionGDNode - //Condition - //IsCursorOnObject - //release= - //press=found //inverted= - GDNode
            final GDNode NODE_19724 = new GDNode(19724) {
                    private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();

                    private final RectangleCollisionUtil rectangleCollisionUtil = RectangleCollisionUtil.getInstance();

                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19724 = 'Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>,,yes,,';

                    //IsCursorOnObject - runnable
                    private final Runnable runnable = new ABRunnable() {
                        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                        private final LogUtil logUtil = LogUtil.getInstance();

                        private final CommonStrings commonStrings = CommonStrings.getInstance();

                        private final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();

                        private final GDUtil gdUtil = GDUtil.getInstance();

                        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                        @Override
                        public void run() {
                            try {
                                //this.logUtil.putF(CONDITION_AS_STRING_19724 + "run", this, this.commonStrings.PROCESS);
                                this.gdNodeStatsFactory.push(0, 19724);
                                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19743].process();
                                this.gdNodeStatsFactory.push(1, 19724);
                            } catch (Exception e_a2) {
                                this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + 'Runnable', this, this.commonStrings.@RUN, e_a2);
                            }
                        }

                    };

                    //IsCursorOnObject - was //SourisSurObjet - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //if(this.currentRunnable != this.runnable) {
                        this.currentRunnable = this.runnable;
                        //}
                        return true;
                    }

                    //lastPointGDNode
                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //Rectangle </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>Rectangle = null;                                        
                        final int size = this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.size();
                        //final int size = this.globals.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>RectangleList.size();
                        GDGameLayer gameLayer;
                        for (int index = 0; index &lt; size; index++) {
                            //final GPoint rectangePoint = </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>Rectangle.getPoint();
                            gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.get(index));
                            //this.logUtil.putF("this.globals.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer - Not Null", this, this.commonStrings.PROCESS);
                            final GPoint point = motionGestureEvent.getCurrentPoint();
                            //if (rectangleCollisionUtil.isInside(rectangePoint.getX(), rectangePoint.getY() - 2, </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>Rectangle.getMaxX(), </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>Rectangle.getMaxY() + 2, point.getX(), point.getY()))
                            if (this.rectangleCollisionUtil.isInside(gameLayer.getXP(), gameLayer.getYP() - 2, gameLayer.getX2(), gameLayer.getY2() + 2, point.getX(), point.getY())) {
                                //final MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
                                if (lastMotionGestureInput === this.touchMotionGestureFactory.@PRESSED) {
                                    //this.logUtil.putF(CONDITION_AS_STRING_19724 + "press", this, this.commonStrings.PROCESS);
                                    return this.process();
                                } else if (lastMotionGestureInput === this.touchMotionGestureFactory.@RELEASED) {
                                    //this.logUtil.putF(CONDITION_AS_STRING_19724 + "release", this, this.commonStrings.PROCESS);
                                    this.processReleased();
                                }
                            } else {
                                //Release button when not in button area
                                this.processReleased();
                            }
                        }
                        //Always false as the runnable does the real processing
                        return false;
                    }

                    @Override
                    public boolean processReleased() throws Exception {
                        super.processReleasedStats();
                        if (this.currentRunnable !== NullRunnable.getInstance()) {
                            //this.logUtil.putF(CONDITION_AS_STRING_19724 + "released", this, this.commonStrings.PROCESS);
                            this.currentRunnable = NullRunnable.getInstance();
                            //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19743].processReleased();
                        } else {
                        }
                        return true;
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_19724 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19724, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19724] != null) {
                throw new RuntimeException('19724');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19724] = NODE_19724;
            this.gdNodes.@runnableList.add(this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19724]);
            //posXConditionGDNode - //Condition - //PosX - GDNode
            final GDNode NODE_19748 = new GDNode(19748) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19748 = 'Condition nodeId=N85284 - 19748 type=PosX parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&lt;,this.gdUtil.SceneWindowWidth(),';

                    //PosX - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //gdObjectName=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
                        final int size = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size();
                        GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
                        GDObject </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>;
                        for (int index = 0; index &lt; size; index++) {
                            </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(index));
                            </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject;
                            //this.logUtil.putF(stringBuilder.append("19748 ").append(commonLabels.INDEX_LABEL).appendint(index).append(" </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.getXP()").appendint(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.getXP()).append(" this.gdUtil.SceneWindowWidth()").appendint(this.gdUtil.SceneWindowWidth()).toString(), this, this.commonStrings.PROCESS);
                            if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.getXP() &lt; this.gdUtil.SceneWindowWidth()) {
                                //this.logUtil.putF(CONDITION_AS_STRING_19748, this, this.commonStrings.PROCESS);
                                return true;
                            }
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_19748 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_19748 + "GD", this, this.commonStrings.PROCESS);
                            if (true) {
                                throw new RuntimeException();
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19748, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19748] != null) {
                throw new RuntimeException('19748');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19748] = NODE_19748;
            //sourisSurObjetConditionGDNode - //Condition - //IsCursorOnObject - //release= - //press=found //inverted= - GDNode
            final GDNode NODE_19791 = new GDNode(19791) {
                    private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();

                    private final RectangleCollisionUtil rectangleCollisionUtil = RectangleCollisionUtil.getInstance();

                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19791 = 'Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>,,yes,,';

                    //IsCursorOnObject - runnable
                    private final Runnable runnable = new ABRunnable() {
                        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                        private final LogUtil logUtil = LogUtil.getInstance();

                        private final CommonStrings commonStrings = CommonStrings.getInstance();

                        private final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();

                        private final GDUtil gdUtil = GDUtil.getInstance();

                        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                        @Override
                        public void run() {
                            try {
                                //this.logUtil.putF(CONDITION_AS_STRING_19791 + "run", this, this.commonStrings.PROCESS);
                                this.gdNodeStatsFactory.push(0, 19791);
                                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19810].process();
                                this.gdNodeStatsFactory.push(1, 19791);
                            } catch (Exception e_a2) {
                                this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + 'Runnable', this, this.commonStrings.@RUN, e_a2);
                            }
                        }

                    };

                    //IsCursorOnObject - was //SourisSurObjet - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //if(this.currentRunnable != this.runnable) {
                        this.currentRunnable = this.runnable;
                        //}
                        return true;
                    }

                    //lastPointGDNode
                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //Rectangle </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>Rectangle = null;                                        
                        final int size = this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.size();
                        //final int size = this.globals.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>RectangleList.size();
                        GDGameLayer gameLayer;
                        for (int index = 0; index &lt; size; index++) {
                            //final GPoint rectangePoint = </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>Rectangle.getPoint();
                            gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.get(index));
                            //this.logUtil.putF("this.globals.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer - Not Null", this, this.commonStrings.PROCESS);
                            final GPoint point = motionGestureEvent.getCurrentPoint();
                            //if (rectangleCollisionUtil.isInside(rectangePoint.getX(), rectangePoint.getY() - 2, </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>Rectangle.getMaxX(), </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>Rectangle.getMaxY() + 2, point.getX(), point.getY()))
                            if (this.rectangleCollisionUtil.isInside(gameLayer.getXP(), gameLayer.getYP() - 2, gameLayer.getX2(), gameLayer.getY2() + 2, point.getX(), point.getY())) {
                                //final MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
                                if (lastMotionGestureInput === this.touchMotionGestureFactory.@PRESSED) {
                                    //this.logUtil.putF(CONDITION_AS_STRING_19791 + "press", this, this.commonStrings.PROCESS);
                                    return this.process();
                                } else if (lastMotionGestureInput === this.touchMotionGestureFactory.@RELEASED) {
                                    //this.logUtil.putF(CONDITION_AS_STRING_19791 + "release", this, this.commonStrings.PROCESS);
                                    this.processReleased();
                                }
                            } else {
                                //Release button when not in button area
                                this.processReleased();
                            }
                        }
                        //Always false as the runnable does the real processing
                        return false;
                    }

                    @Override
                    public boolean processReleased() throws Exception {
                        super.processReleasedStats();
                        if (this.currentRunnable !== NullRunnable.getInstance()) {
                            //this.logUtil.putF(CONDITION_AS_STRING_19791 + "released", this, this.commonStrings.PROCESS);
                            this.currentRunnable = NullRunnable.getInstance();
                            //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19810].processReleased();
                        } else {
                        }
                        return true;
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_19791 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19791, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19791] != null) {
                throw new RuntimeException('19791');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19791] = NODE_19791;
            this.gdNodes.@runnableList.add(this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19791]);
            //nbObjetConditionGDNode - //Condition - //NbObjet - GDNode
            final GDNode NODE_19815 = new GDNode(19815) {
                    private final GroupLayerManagerListener groupLayerManagerListener = GroupLayerManagerListener.getInstance();

                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19815 = 'Condition nodeId=N85351 - 19815 type=NbObjet parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,1,';

                    //NbObjet - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        final boolean result = this.processC();
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_19815 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_19815 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19815, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    //private int index = 0;
                    @Override
                    public boolean processC() throws Exception {
                        //final StringMaker stringBuilder = new StringMaker();
                        final int size = this.groupLayerManagerListener.getGroupSize(this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GroupInterface);
                        //index++;
                        if (size &lt; 1) {
                            //this.logUtil.put(stringBuilder.append(CONDITION_AS_STRING_19815).append(" groupLayerManagerListener.getGroupSize(this.globals.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GroupInterface) &lt; 1").toString(), this, this.commonStrings.PROCESS);
                            return true;
                        } else {
                            //this.logUtil.putF(this.commonStrings.START, this, "Else: groupLayerManagerListener.getGroupSize(this.globals.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GroupInterface) &lt; 1");
                            return false;
                        }
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19815] != null) {
                throw new RuntimeException('19815');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19815] = NODE_19815;
            //keyFromTextPressedConditionGDNode - //Condition - //KeyFromTextPressed - GDNode
            final GDNode NODE_19911 = new GDNode(19911) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19911 = 'Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.</xsl:text><xsl:value-of select="$symbolplayer_turnleft_key"/><xsl:text>),';

                    //KeyFromTextPressed - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        this.logUtil.putF(this.CONDITION_AS_STRING_19911, this, this.commonStrings.@PROCESS);
                        //this.gdUtil.GlobalVariableString(this.gameGlobals.</xsl:text><xsl:value-of select="$symbolplayer_turnleft_key"/><xsl:text>)
                        this.globals.@inputProcessorArray[Canvas.LEFT] = new GDRGameInputProcessor() {
                            private final GDUtil gdUtil = GDUtil.getInstance();

                            private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                            private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                            private boolean hasPressed = false;

                            @Override
                            public void processEvent(final AllBinaryLayerManager allbinaryLayerManager, final GameKeyEvent gameKeyEvent) throws Exception {
                                this.releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent);
                                //Event - //BuiltinCommonInstructions::Standard - call
                                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19925].process();
                            }

                            @Override
                            public void processReleasedEvent(final AllBinaryLayerManager allbinaryLayerManager, final GameKeyEvent gameKeyEvent) throws Exception {
                                //Event nodeId=N85461 - 19925 position=1 type=BuiltinCommonInstructions::Standard disable=
                                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19925].processReleased();
                                this.releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
                            }

                        };
                        final int size = InputFactory.getInstance().@MAX;
                        for (int index = 0; index &lt; size; index++) {
                            if (index != Canvas.LEFT) {
                                this.globals.@unmappedInputProcessorArray[index] = new GameInputProcessor() {
                                    private final GDUtil gdUtil = GDUtil.getInstance();

                                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                                    private boolean hasPressed = false;

                                    @Override
                                    public void processEvent(final AllBinaryLayerManager allbinaryLayerManager, final GameKeyEvent gameKeyEvent) throws Exception {
                                    }

                                    @Override
                                    public void processReleasedEvent(final AllBinaryLayerManager allbinaryLayerManager, final GameKeyEvent gameKeyEvent) throws Exception {
                                    }

                                    public void process(final AllBinaryLayerManager allbinaryLayerManager, final Integer keyAsInteger) throws Exception {
                                    }

                                    @Override
                                    public void processReleased(final AllBinaryLayerManager allbinaryLayerManager, final Integer keyAsInteger) throws Exception {
                                    }

                                };
                            }
                        }
                        //Make sure we only call this 1 time
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19911] = new GDNode(19911);
                        return true;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_19911 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_19911 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19911, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19911] != null) {
                throw new RuntimeException('19911');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19911] = NODE_19911;
            //posXConditionGDNode - //Condition - //PosX - GDNode
            final GDNode NODE_19930 = new GDNode(19930) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19930 = 'Condition nodeId=N85466 - 19930 type=PosX parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&amp;gt;,50,';

                    //PosX - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //gdObjectName=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
                        final int size = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size();
                        GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
                        GDObject </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>;
                        for (int index = 0; index &lt; size; index++) {
                            </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(index));
                            </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject;
                            //this.logUtil.putF(stringBuilder.append("19930 ").append(commonLabels.INDEX_LABEL).appendint(index).append(" </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.getXP()").appendint(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.getXP()).append(" 50").appendint(50).toString(), this, this.commonStrings.PROCESS);
                            if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.getXP() &gt; 50) {
                                //this.logUtil.putF(CONDITION_AS_STRING_19930, this, this.commonStrings.PROCESS);
                                return true;
                            }
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_19930 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_19930 + "GD", this, this.commonStrings.PROCESS);
                            if (true) {
                                throw new RuntimeException();
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19930, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19930] != null) {
                throw new RuntimeException('19930');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19930] = NODE_19930;
            //keyFromTextPressedConditionGDNode - //Condition - //KeyFromTextPressed - GDNode
            final GDNode NODE_19973 = new GDNode(19973) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19973 = 'Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.</xsl:text><xsl:value-of select="$symbolplayer_turnright_key"/><xsl:text>),';

                    //KeyFromTextPressed - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        this.logUtil.putF(this.CONDITION_AS_STRING_19973, this, this.commonStrings.@PROCESS);
                        //this.gdUtil.GlobalVariableString(this.gameGlobals.</xsl:text><xsl:value-of select="$symbolplayer_turnright_key"/><xsl:text>)
                        this.globals.@inputProcessorArray[Canvas.RIGHT] = new GDRGameInputProcessor() {
                            private final GDUtil gdUtil = GDUtil.getInstance();

                            private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                            private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                            private boolean hasPressed = false;

                            @Override
                            public void processEvent(final AllBinaryLayerManager allbinaryLayerManager, final GameKeyEvent gameKeyEvent) throws Exception {
                                this.releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent);
                                //Event - //BuiltinCommonInstructions::Standard - call
                                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19987].process();
                            }

                            @Override
                            public void processReleasedEvent(final AllBinaryLayerManager allbinaryLayerManager, final GameKeyEvent gameKeyEvent) throws Exception {
                                //Event nodeId=N85523 - 19987 position=1 type=BuiltinCommonInstructions::Standard disable=
                                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19987].processReleased();
                                this.releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
                            }

                        };
                        final int size = InputFactory.getInstance().@MAX;
                        for (int index = 0; index &lt; size; index++) {
                            if (index != Canvas.RIGHT) {
                                this.globals.@unmappedInputProcessorArray[index] = new GameInputProcessor() {
                                    private final GDUtil gdUtil = GDUtil.getInstance();

                                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                                    private boolean hasPressed = false;

                                    @Override
                                    public void processEvent(final AllBinaryLayerManager allbinaryLayerManager, final GameKeyEvent gameKeyEvent) throws Exception {
                                    }

                                    @Override
                                    public void processReleasedEvent(final AllBinaryLayerManager allbinaryLayerManager, final GameKeyEvent gameKeyEvent) throws Exception {
                                    }

                                    public void process(final AllBinaryLayerManager allbinaryLayerManager, final Integer keyAsInteger) throws Exception {
                                    }

                                    @Override
                                    public void processReleased(final AllBinaryLayerManager allbinaryLayerManager, final Integer keyAsInteger) throws Exception {
                                    }

                                };
                            }
                        }
                        //Make sure we only call this 1 time
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19973] = new GDNode(19973);
                        return true;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_19973 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_19973 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19973, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19973] != null) {
                throw new RuntimeException('19973');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19973] = NODE_19973;
            //posXConditionGDNode - //Condition - //PosX - GDNode
            final GDNode NODE_19992 = new GDNode(19992) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_19992 = 'Condition nodeId=N85528 - 19992 type=PosX parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&lt;,this.gdUtil.SceneWindowWidth() - 50,';

                    //PosX - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //gdObjectName=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
                        final int size = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size();
                        GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
                        GDObject </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>;
                        for (int index = 0; index &lt; size; index++) {
                            </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(index));
                            </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject;
                            //this.logUtil.putF(stringBuilder.append("19992 ").append(commonLabels.INDEX_LABEL).appendint(index).append(" </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.getXP()").appendint(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.getXP()).append(" this.gdUtil.SceneWindowWidth() - 50").appendint(this.gdUtil.SceneWindowWidth() - 50).toString(), this, this.commonStrings.PROCESS);
                            if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.getXP() &lt; this.gdUtil.SceneWindowWidth() - 50) {
                                //this.logUtil.putF(CONDITION_AS_STRING_19992, this, this.commonStrings.PROCESS);
                                return true;
                            }
                        }
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_19992 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_19992 + "GD", this, this.commonStrings.PROCESS);
                            if (true) {
                                throw new RuntimeException();
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19992, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19992] != null) {
                throw new RuntimeException('19992');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19992] = NODE_19992;
            //keyFromTextPressedConditionGDNode - //Condition - //KeyFromTextPressed - GDNode
            final GDNode NODE_20035 = new GDNode(20035) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_20035 = 'Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.</xsl:text><xsl:value-of select="$symbolplayer_hold_num0_key"/><xsl:text>),';

                    //KeyFromTextPressed - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        this.logUtil.putF(this.CONDITION_AS_STRING_20035, this, this.commonStrings.@PROCESS);
                        //this.gdUtil.GlobalVariableString(this.gameGlobals.</xsl:text><xsl:value-of select="$symbolplayer_hold_num0_key"/><xsl:text>)
                        this.globals.@inputProcessorArray[Canvas.KEY_NUM0] = new GDRGameInputProcessor() {
                            private final GDUtil gdUtil = GDUtil.getInstance();

                            private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                            private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                            private boolean hasPressed = false;

                            @Override
                            public void processEvent(final AllBinaryLayerManager allbinaryLayerManager, final GameKeyEvent gameKeyEvent) throws Exception {
                                this.releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent);
                                //Event - //BuiltinCommonInstructions::Standard - call
                                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20049].process();
                            }

                            @Override
                            public void processReleasedEvent(final AllBinaryLayerManager allbinaryLayerManager, final GameKeyEvent gameKeyEvent) throws Exception {
                                //Event nodeId=N85585 - 20049 position=1 type=BuiltinCommonInstructions::Standard disable=
                                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20049].processReleased();
                                this.releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
                            }

                        };
                        final int size = InputFactory.getInstance().@MAX;
                        for (int index = 0; index &lt; size; index++) {
                            if (index != Canvas.KEY_NUM0) {
                                this.globals.@unmappedInputProcessorArray[index] = new GameInputProcessor() {
                                    private final GDUtil gdUtil = GDUtil.getInstance();

                                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                                    private boolean hasPressed = false;

                                    @Override
                                    public void processEvent(final AllBinaryLayerManager allbinaryLayerManager, final GameKeyEvent gameKeyEvent) throws Exception {
                                    }

                                    @Override
                                    public void processReleasedEvent(final AllBinaryLayerManager allbinaryLayerManager, final GameKeyEvent gameKeyEvent) throws Exception {
                                    }

                                    public void process(final AllBinaryLayerManager allbinaryLayerManager, final Integer keyAsInteger) throws Exception {
                                    }

                                    @Override
                                    public void processReleased(final AllBinaryLayerManager allbinaryLayerManager, final Integer keyAsInteger) throws Exception {
                                    }

                                };
                            }
                        }
                        //Make sure we only call this 1 time
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20035] = new GDNode(20035);
                        return true;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_20035 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_20035 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20035, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20035] != null) {
                throw new RuntimeException('20035');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20035] = NODE_20035;
            //nbObjetConditionGDNode - //Condition - //NbObjet - GDNode
            final GDNode NODE_20054 = new GDNode(20054) {
                    private final GroupLayerManagerListener groupLayerManagerListener = GroupLayerManagerListener.getInstance();

                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_20054 = 'Condition nodeId=N85590 - 20054 type=NbObjet parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,1,';

                    //NbObjet - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        final boolean result = this.processC();
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_20054 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_20054 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20054, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    //private int index = 0;
                    @Override
                    public boolean processC() throws Exception {
                        //final StringMaker stringBuilder = new StringMaker();
                        final int size = this.groupLayerManagerListener.getGroupSize(this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GroupInterface);
                        //index++;
                        if (size &lt; 1) {
                            //this.logUtil.put(stringBuilder.append(CONDITION_AS_STRING_20054).append(" groupLayerManagerListener.getGroupSize(this.globals.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GroupInterface) &lt; 1").toString(), this, this.commonStrings.PROCESS);
                            return true;
                        } else {
                            //this.logUtil.putF(this.commonStrings.START, this, "Else: groupLayerManagerListener.getGroupSize(this.globals.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GroupInterface) &lt; 1");
                            return false;
                        }
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20054] != null) {
                throw new RuntimeException('20054');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20054] = NODE_20054;
            //CollisionNP - //collisionNPConditionGDNode
            final GDNode NODE_20149 = new GDNode(20149) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_20149 = 'Condition nodeId=N85685 - 20149 type=CollisionNP parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,,,';

                    //CollisionNP - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        boolean result = false;
                        //final BasicArrayList gdObjectList2 = this.globals.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList2 = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
                        //CollisionNP - objectsGroups - //</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> - 2
                        final int </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Size3 = this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.size();
                        for (int </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3 = 0; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3 &lt; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Size3; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3++) {
                            //final BasicArrayList gdObjectList = ((BasicArrayList) this.globals.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDObjectListOfList.get(</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3));
                            final BasicArrayList gdGameLayerList = (((BasicArrayList) this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.get(</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3)));
                            //while instead of for since the index is changed in the loop
                            int index2 = 0;
                            while (index2 &lt; gdGameLayerList2.size()) {
                                final int initialSize2 = gdGameLayerList2.size();
                                final GDGameLayer gameLayer2 = ((GDGameLayer) gdGameLayerList2.get(index2));
                                //while instead of for since the index is changed in the loop
                                int index = 0;
                                while (index &lt; gdGameLayerList.size()) {
                                    final int initialSize = gdGameLayerList.size();
                                    final GDGameLayer gameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                                    if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                                        if (gameLayer2.isDestroyed()) {
                                            this.logUtil.putF(this.CONDITION_AS_STRING_20149 + ' Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                            return result;
                                        }
                                        //CollisionNP - </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>=15489 - parent or sibling usage 1 + 8
                                        this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                        this.gameGlobals.@tempGameLayerArray[1] = gameLayer;
                                        //</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
                                        this.gameGlobals.@tempGameLayerArray[9] = gameLayer2;
                                        //</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer25;
                                        this.gameGlobals.@tempGameLayerArray[25] = gameLayer;
                                        //name=conditions
                                        result = true;
                                    }
                                    if (initialSize &gt; gdGameLayerList.size()) {
                                        index--;
                                    }
                                    index++;
                                }
                                if (initialSize2 &gt; gdGameLayerList2.size()) {
                                    index2--;
                                }
                                index2++;
                            }
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processIndex(final int index3) throws Exception {
                        super.processStats();
                        boolean result = false;
                        //final BasicArrayList gdObjectList2 = this.globals.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList2 = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
                        //CollisionNP - objectsGroups - //</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> - 2
                        final int </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Size3 = this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.size();
                        for (int </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3 = 0; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3 &lt; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Size3; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3++) {
                            //final BasicArrayList gdObjectList = ((BasicArrayList) this.globals.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDObjectListOfList.get(</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3));
                            final BasicArrayList gdGameLayerList = (((BasicArrayList) this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.get(</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3)));
                            //final int </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Size2 = gdGameLayerList.size();
                            final GDGameLayer gameLayer2 = ((GDGameLayer) gdGameLayerList2.get(index3));
                            //while instead of for since the index is changed in the loop
                            int index = 0;
                            while (index &lt; gdGameLayerList.size()) {
                                final int initialSize = gdGameLayerList.size();
                                final GDGameLayer gameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                                    if (gameLayer2.isDestroyed()) {
                                        this.logUtil.putF(this.CONDITION_AS_STRING_20149 + ' Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                        return result;
                                    }
                                    //CollisionNP - </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>=15489 - parent or sibling usage 1 + 8
                                    this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                    this.gameGlobals.@tempGameLayerArray[1] = gameLayer;
                                    //</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
                                    this.gameGlobals.@tempGameLayerArray[9] = gameLayer2;
                                    //</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer25;
                                    this.gameGlobals.@tempGameLayerArray[25] = gameLayer;
                                    //name=conditions
                                    result = true;
                                }
                                if (initialSize &gt; gdGameLayerList.size()) {
                                    index--;
                                }
                                index++;
                            }
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_20149 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        boolean result = false;
                        try {
                            //List - //Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
                            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
                            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                            if (</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.size() == 0) {
                                return false;
                            }
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.get(0));
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                            //List - //ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>
                            final int sizeG25 = this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.size();
                            for (int indexG25 = 0; indexG25 &lt; sizeG25; indexG25++) {
                                final BasicArrayList </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerList25 = ((BasicArrayList) this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.get(indexG25));
                                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                                if (</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerList25.size() == 0) {
                                    return false;
                                }
                                final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer25 = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerList25.get(0));
                                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>25 = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer25.@gdObject);
                                if (</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer25.getCollidableInferface().isCollision(</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer25, </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer)) {
                                    if (</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer25.isDestroyed()) {
                                        this.logUtil.putF(this.CONDITION_AS_STRING_20149 + ' GD Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                        return result;
                                    }
                                    //CollisionNP - </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>=15489 - parent or sibling usage 1 + 8
                                    gameLayerArray[9] = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
                                    gameLayerArray[25] = </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer25;
                                    result = true;
                                }
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20149, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return result;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20149] != null) {
                throw new RuntimeException('20149');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20149] = NODE_20149;
            //CollisionNP - //collisionNPConditionGDNode
            final GDNode NODE_20263 = new GDNode(20263) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_20263 = 'Condition nodeId=N85799 - 20263 type=CollisionNP parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,,,';

                    //CollisionNP - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        boolean result = false;
                        //final BasicArrayList gdObjectList2 = this.globals.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList2 = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
                        //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
                        //while instead of for since the index is changed in the loop
                        int index2 = 0;
                        while (index2 &lt; gdGameLayerList2.size()) {
                            final int initialSize2 = gdGameLayerList2.size();
                            final GDGameLayer gameLayer2 = ((GDGameLayer) gdGameLayerList2.get(index2));
                            //while instead of for since the index is changed in the loop
                            int index = 0;
                            while (index &lt; gdGameLayerList.size()) {
                                final int initialSize = gdGameLayerList.size();
                                final GDGameLayer gameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                                    if (gameLayer2.isDestroyed()) {
                                        this.logUtil.putF(this.CONDITION_AS_STRING_20263 + ' Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                        return result;
                                    }
                                    //CollisionNP - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>=15489 - parent or sibling usage 1 + 8
                                    this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                    this.gameGlobals.@tempGameLayerArray[1] = gameLayer;
                                    //</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
                                    this.gameGlobals.@tempGameLayerArray[9] = gameLayer2;
                                    //</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer25;
                                    this.gameGlobals.@tempGameLayerArray[41] = gameLayer;
                                    //name=conditions
                                    result = true;
                                }
                                if (initialSize &gt; gdGameLayerList.size()) {
                                    index--;
                                }
                                index++;
                            }
                            if (initialSize2 &gt; gdGameLayerList2.size()) {
                                index2--;
                            }
                            index2++;
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processIndex(final int index3) throws Exception {
                        super.processStats();
                        boolean result = false;
                        //final BasicArrayList gdObjectList2 = this.globals.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList2 = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
                        //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
                        //final int </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Size2 = gdGameLayerList.size();
                        final GDGameLayer gameLayer2 = ((GDGameLayer) gdGameLayerList2.get(index3));
                        //while instead of for since the index is changed in the loop
                        int index = 0;
                        while (index &lt; gdGameLayerList.size()) {
                            final int initialSize = gdGameLayerList.size();
                            final GDGameLayer gameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                            if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                                if (gameLayer2.isDestroyed()) {
                                    this.logUtil.putF(this.CONDITION_AS_STRING_20263 + ' Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                    return result;
                                }
                                //CollisionNP - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>=15489 - parent or sibling usage 1 + 8
                                this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                this.gameGlobals.@tempGameLayerArray[1] = gameLayer;
                                //</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
                                this.gameGlobals.@tempGameLayerArray[9] = gameLayer2;
                                //</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer25;
                                this.gameGlobals.@tempGameLayerArray[41] = gameLayer;
                                //name=conditions
                                result = true;
                            }
                            if (initialSize &gt; gdGameLayerList.size()) {
                                index--;
                            }
                            index++;
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_20263 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        boolean result = false;
                        try {
                            //List - //Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
                            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
                            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                            if (</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.size() == 0) {
                                return false;
                            }
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.get(0));
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                            //List - //Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
                            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
                            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                            if (</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.size() == 0) {
                                return false;
                            }
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer25 = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.get(0));
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>25 = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer25.@gdObject);
                            if (</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer25.getCollidableInferface().isCollision(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer25, </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer)) {
                                if (</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer25.isDestroyed()) {
                                    this.logUtil.putF(this.CONDITION_AS_STRING_20263 + ' GD Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                    return result;
                                }
                                //CollisionNP - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>=15489 - parent or sibling usage 1 + 8
                                gameLayerArray[9] = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
                                gameLayerArray[41] = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer25;
                                result = true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20263, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return result;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20263] != null) {
                throw new RuntimeException('20263');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20263] = NODE_20263;
            //CollisionNP - //collisionNPConditionGDNode
            final GDNode NODE_20359 = new GDNode(20359) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_20359 = 'Condition nodeId=N85895 - 20359 type=CollisionNP parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,,';

                    //CollisionNP - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        boolean result = false;
                        //final BasicArrayList gdObjectList2 = this.globals.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList2 = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
                        //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList;
                        //while instead of for since the index is changed in the loop
                        int index2 = 0;
                        while (index2 &lt; gdGameLayerList2.size()) {
                            final int initialSize2 = gdGameLayerList2.size();
                            final GDGameLayer gameLayer2 = ((GDGameLayer) gdGameLayerList2.get(index2));
                            //while instead of for since the index is changed in the loop
                            int index = 0;
                            while (index &lt; gdGameLayerList.size()) {
                                final int initialSize = gdGameLayerList.size();
                                final GDGameLayer gameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                                    if (gameLayer2.isDestroyed()) {
                                        this.logUtil.putF(this.CONDITION_AS_STRING_20359 + ' Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                        return result;
                                    }
                                    //CollisionNP - </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>=15489 - parent or sibling usage 1 + 8
                                    this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                    this.gameGlobals.@tempGameLayerArray[1] = gameLayer;
                                    //</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
                                    this.gameGlobals.@tempGameLayerArray[9] = gameLayer2;
                                    //</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25;
                                    this.gameGlobals.@tempGameLayerArray[44] = gameLayer;
                                    //name=conditions
                                    result = true;
                                }
                                if (initialSize &gt; gdGameLayerList.size()) {
                                    index--;
                                }
                                index++;
                            }
                            if (initialSize2 &gt; gdGameLayerList2.size()) {
                                index2--;
                            }
                            index2++;
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processIndex(final int index3) throws Exception {
                        super.processStats();
                        boolean result = false;
                        //final BasicArrayList gdObjectList2 = this.globals.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList2 = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
                        //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList;
                        //final int </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Size2 = gdGameLayerList.size();
                        final GDGameLayer gameLayer2 = ((GDGameLayer) gdGameLayerList2.get(index3));
                        //while instead of for since the index is changed in the loop
                        int index = 0;
                        while (index &lt; gdGameLayerList.size()) {
                            final int initialSize = gdGameLayerList.size();
                            final GDGameLayer gameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                            if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                                if (gameLayer2.isDestroyed()) {
                                    this.logUtil.putF(this.CONDITION_AS_STRING_20359 + ' Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                    return result;
                                }
                                //CollisionNP - </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>=15489 - parent or sibling usage 1 + 8
                                this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                this.gameGlobals.@tempGameLayerArray[1] = gameLayer;
                                //</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
                                this.gameGlobals.@tempGameLayerArray[9] = gameLayer2;
                                //</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25;
                                this.gameGlobals.@tempGameLayerArray[44] = gameLayer;
                                //name=conditions
                                result = true;
                            }
                            if (initialSize &gt; gdGameLayerList.size()) {
                                index--;
                            }
                            index++;
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_20359 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        boolean result = false;
                        try {
                            //List - //Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
                            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
                            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                            if (</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.size() == 0) {
                                return false;
                            }
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.get(0));
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                            //List - //Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>
                            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList;
                            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                            if (</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.size() == 0) {
                                return false;
                            }
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25 = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.get(0));
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>25 = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25.@gdObject);
                            if (</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25.getCollidableInferface().isCollision(</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25, </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer)) {
                                if (</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25.isDestroyed()) {
                                    this.logUtil.putF(this.CONDITION_AS_STRING_20359 + ' GD Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                    return result;
                                }
                                //CollisionNP - </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>=15489 - parent or sibling usage 1 + 8
                                gameLayerArray[9] = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
                                gameLayerArray[44] = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25;
                                result = true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20359, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return result;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20359] != null) {
                throw new RuntimeException('20359');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20359] = NODE_20359;
            //posYConditionGDNode - //Condition - //PosY - GDNode
            final GDNode NODE_20460 = new GDNode(20460) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_20460 = 'Condition nodeId=N85996 - 20460 type=PosY parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,-</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.Height(null),';

                    //PosY - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //if(true) throw new RuntimeException();
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_20460 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                            //this.logUtil.put(stringBuilder.append("</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.getYP()").append(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.getYP()).append("-</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.Height(null)").append(-</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.Height(null)).toString(), this, this.commonStrings.PROCESS);
                            if (</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.getYP() &lt; -</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.Height(null)) {
                                //this.logUtil.putF(CONDITION_AS_STRING_20460, this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20460, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20460] != null) {
                throw new RuntimeException('20460');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20460] = NODE_20460;
            //posYConditionGDNode - //Condition - //PosY - GDNode
            final GDNode NODE_20548 = new GDNode(20548) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_20548 = 'Condition nodeId=N86084 - 20548 type=PosY parameters=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,&amp;gt;,this.gdUtil.SceneWindowHeight(),';

                    //PosY - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //if(true) throw new RuntimeException();
                        super.processStatsE();
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_20548 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //Parent - Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> offset=0 readOffset=0
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = gameLayerArray[16];
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.@gdObject);
                            //this.logUtil.put(stringBuilder.append("</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.getYP()").append(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.getYP()).append("this.gdUtil.SceneWindowHeight()").append(this.gdUtil.SceneWindowHeight()).toString(), this, this.commonStrings.PROCESS);
                            if (</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.getYP() &gt; this.gdUtil.SceneWindowHeight()) {
                                //this.logUtil.putF(CONDITION_AS_STRING_20548, this, this.commonStrings.PROCESS);
                                return true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20548, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return false;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20548] != null) {
                throw new RuntimeException('20548');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20548] = NODE_20548;
            //CollisionNP - //collisionNPConditionGDNode
            final GDNode NODE_20608 = new GDNode(20608) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_20608 = 'Condition nodeId=N86144 - 20608 type=CollisionNP parameters=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,,';

                    //CollisionNP - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        boolean result = false;
                        //final BasicArrayList gdObjectList2 = this.globals.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList2 = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
                        //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList;
                        //while instead of for since the index is changed in the loop
                        int index2 = 0;
                        while (index2 &lt; gdGameLayerList2.size()) {
                            final int initialSize2 = gdGameLayerList2.size();
                            final GDGameLayer gameLayer2 = ((GDGameLayer) gdGameLayerList2.get(index2));
                            //while instead of for since the index is changed in the loop
                            int index = 0;
                            while (index &lt; gdGameLayerList.size()) {
                                final int initialSize = gdGameLayerList.size();
                                final GDGameLayer gameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                                    if (gameLayer2.isDestroyed()) {
                                        this.logUtil.putF(this.CONDITION_AS_STRING_20608 + ' Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                        return result;
                                    }
                                    //CollisionNP - </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>=16192 - parent or sibling usage 1 + 15
                                    this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                    this.gameGlobals.@tempGameLayerArray[1] = gameLayer;
                                    //</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
                                    this.gameGlobals.@tempGameLayerArray[16] = gameLayer2;
                                    //</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25;
                                    this.gameGlobals.@tempGameLayerArray[44] = gameLayer;
                                    //name=conditions
                                    result = true;
                                }
                                if (initialSize &gt; gdGameLayerList.size()) {
                                    index--;
                                }
                                index++;
                            }
                            if (initialSize2 &gt; gdGameLayerList2.size()) {
                                index2--;
                            }
                            index2++;
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processIndex(final int index3) throws Exception {
                        super.processStats();
                        boolean result = false;
                        //final BasicArrayList gdObjectList2 = this.globals.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList2 = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
                        //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList;
                        //final int </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Size2 = gdGameLayerList.size();
                        final GDGameLayer gameLayer2 = ((GDGameLayer) gdGameLayerList2.get(index3));
                        //while instead of for since the index is changed in the loop
                        int index = 0;
                        while (index &lt; gdGameLayerList.size()) {
                            final int initialSize = gdGameLayerList.size();
                            final GDGameLayer gameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                            if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                                if (gameLayer2.isDestroyed()) {
                                    this.logUtil.putF(this.CONDITION_AS_STRING_20608 + ' Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                    return result;
                                }
                                //CollisionNP - </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>=16192 - parent or sibling usage 1 + 15
                                this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                this.gameGlobals.@tempGameLayerArray[1] = gameLayer;
                                //</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
                                this.gameGlobals.@tempGameLayerArray[16] = gameLayer2;
                                //</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25;
                                this.gameGlobals.@tempGameLayerArray[44] = gameLayer;
                                //name=conditions
                                result = true;
                            }
                            if (initialSize &gt; gdGameLayerList.size()) {
                                index--;
                            }
                            index++;
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_20608 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        boolean result = false;
                        try {
                            //List - //Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
                            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
                            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                            if (</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.size() == 0) {
                                return false;
                            }
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.get(0));
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.@gdObject);
                            //List - //Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>
                            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList;
                            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                            if (</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.size() == 0) {
                                return false;
                            }
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25 = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.get(0));
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>25 = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25.@gdObject);
                            if (</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25.getCollidableInferface().isCollision(</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25, </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer)) {
                                if (</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25.isDestroyed()) {
                                    this.logUtil.putF(this.CONDITION_AS_STRING_20608 + ' GD Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                    return result;
                                }
                                //CollisionNP - </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>=16192 - parent or sibling usage 1 + 15
                                gameLayerArray[16] = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
                                gameLayerArray[44] = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer25;
                                result = true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20608, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return result;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20608] != null) {
                throw new RuntimeException('20608');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20608] = NODE_20608;
            //timerConditionGDNode - //Condition - //Timer - GDNode
            final GDNode NODE_20727 = new GDNode(20727) {
                    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

                    //2
                    private final String EVENT_AS_STRING_20722 = 'Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable=';

                    private final String CONDITION_AS_STRING_20727 = 'Condition nodeId=N86263 - 20727 type=Timer parameters=,15,</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>r,';

                    //Timer - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        this.globals.@</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>rTimeDelayHelper.@delay = ((int) (1000 * 15));
                        //this.logUtil.put(new StringMaker().append(CONDITION_AS_STRING_20727).append(this.globals.</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>rTimeDelayHelper.getElapsed(this.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime)).append('/').append(this.globals.</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>rTimeDelayHelper.delay).toString(), this, this.commonStrings.PROCESS);
                        if (this.globals.@</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>rTimeDelayHelper.isTime(this.gameTickTimeDelayHelper.@startTime)) {
                            //this.logUtil.putF(CONDITION_AS_STRING_20727, this, this.commonStrings.PROCESS);                                
                            return true;
                        } else {
                            return false;
                        }
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_20727 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_20727 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20727, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20727] != null) {
                throw new RuntimeException('20727');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20727] = NODE_20727;
            //nbObjetConditionGDNode - //Condition - //NbObjet - GDNode
            final GDNode NODE_20749 = new GDNode(20749) {
                    private final GroupLayerManagerListener groupLayerManagerListener = GroupLayerManagerListener.getInstance();

                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_20749 = 'Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,';

                    //NbObjet - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        final boolean result = this.processC();
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_20749 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_20749 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20749, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    //private int index = 0;
                    @Override
                    public boolean processC() throws Exception {
                        //final StringMaker stringBuilder = new StringMaker();
                        final int size = this.groupLayerManagerListener.getGroupSize(this.globals.@UFOGroupInterface);
                        //index++;
                        if (size &lt; 1) {
                            //this.logUtil.put(stringBuilder.append(CONDITION_AS_STRING_20749).append(" groupLayerManagerListener.getGroupSize(this.globals.UFOGroupInterface) &lt; 1").toString(), this, this.commonStrings.PROCESS);
                            return true;
                        } else {
                            //this.logUtil.putF(this.commonStrings.START, this, "Else: groupLayerManagerListener.getGroupSize(this.globals.UFOGroupInterface) &lt; 1");
                            return false;
                        }
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20749] != null) {
                throw new RuntimeException('20749');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20749] = NODE_20749;
            //soundStoppedConditionGDNode - //Condition - //SoundStopped - GDNode
            final GDNode NODE_20833 = new GDNode(20833) {
                    private final String CONDITION_AS_STRING_20833 = 'Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,';

                    //SoundStopped - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //this.logUtil.putF(CONDITION_AS_STRING_20833, this, this.commonStrings.PROCESS);
                        return true;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_20833 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_20833 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20833, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20833] != null) {
                throw new RuntimeException('20833');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20833] = NODE_20833;
            //CollisionNP - //collisionNPConditionGDNode
            final GDNode NODE_20882 = new GDNode(20882) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_20882 = 'Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,,,';

                    //CollisionNP - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        boolean result = false;
                        //final BasicArrayList gdObjectList2 = this.globals.UFOGDObjectList;
                        final BasicArrayList gdGameLayerList2 = this.globals.@UFOGDGameLayerList;
                        //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
                        //while instead of for since the index is changed in the loop
                        int index2 = 0;
                        while (index2 &lt; gdGameLayerList2.size()) {
                            final int initialSize2 = gdGameLayerList2.size();
                            final GDGameLayer gameLayer2 = ((GDGameLayer) gdGameLayerList2.get(index2));
                            //while instead of for since the index is changed in the loop
                            int index = 0;
                            while (index &lt; gdGameLayerList.size()) {
                                final int initialSize = gdGameLayerList.size();
                                final GDGameLayer gameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                                    if (gameLayer2.isDestroyed()) {
                                        this.logUtil.putF(this.CONDITION_AS_STRING_20882 + ' Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                        return result;
                                    }
                                    //CollisionNP - </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>=16071 - parent or sibling usage 1 + 14
                                    this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                    this.gameGlobals.@tempGameLayerArray[1] = gameLayer;
                                    //UFOGDGameLayer;
                                    this.gameGlobals.@tempGameLayerArray[15] = gameLayer2;
                                    //</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer25;
                                    this.gameGlobals.@tempGameLayerArray[34] = gameLayer;
                                    //name=conditions
                                    result = true;
                                }
                                if (initialSize &gt; gdGameLayerList.size()) {
                                    index--;
                                }
                                index++;
                            }
                            if (initialSize2 &gt; gdGameLayerList2.size()) {
                                index2--;
                            }
                            index2++;
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processIndex(final int index3) throws Exception {
                        super.processStats();
                        boolean result = false;
                        //final BasicArrayList gdObjectList2 = this.globals.UFOGDObjectList;
                        final BasicArrayList gdGameLayerList2 = this.globals.@UFOGDGameLayerList;
                        //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
                        //final int </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Size2 = gdGameLayerList.size();
                        final GDGameLayer gameLayer2 = ((GDGameLayer) gdGameLayerList2.get(index3));
                        //while instead of for since the index is changed in the loop
                        int index = 0;
                        while (index &lt; gdGameLayerList.size()) {
                            final int initialSize = gdGameLayerList.size();
                            final GDGameLayer gameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                            if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                                if (gameLayer2.isDestroyed()) {
                                    this.logUtil.putF(this.CONDITION_AS_STRING_20882 + ' Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                    return result;
                                }
                                //CollisionNP - </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>=16071 - parent or sibling usage 1 + 14
                                this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                this.gameGlobals.@tempGameLayerArray[1] = gameLayer;
                                //UFOGDGameLayer;
                                this.gameGlobals.@tempGameLayerArray[15] = gameLayer2;
                                //</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer25;
                                this.gameGlobals.@tempGameLayerArray[34] = gameLayer;
                                //name=conditions
                                result = true;
                            }
                            if (initialSize &gt; gdGameLayerList.size()) {
                                index--;
                            }
                            index++;
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_20882 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        boolean result = false;
                        try {
                            //List - //Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
                            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
                            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                            if (</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.size() == 0) {
                                return false;
                            }
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer25 = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.get(0));
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>25 = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer25.@gdObject);
                            //List - //Object - found - //id=16071 for UFO
                            final BasicArrayList UFOGDGameLayerList = this.globals.@UFOGDGameLayerList;
                            //this.logUtil.putF("UFO List was 0 so returning", this, this.commonStrings.PROCESS); 
                            if (UFOGDGameLayerList.size() == 0) {
                                return false;
                            }
                            final GDGameLayer UFOGDGameLayer = ((GDGameLayer) UFOGDGameLayerList.get(0));
                            final GD0GDObjectsFactory.UFO UFO = ((GD0GDObjectsFactory.UFO) UFOGDGameLayer.@gdObject);
                            if (</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer25.getCollidableInferface().isCollision(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer25, UFOGDGameLayer)) {
                                if (</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer25.isDestroyed()) {
                                    this.logUtil.putF(this.CONDITION_AS_STRING_20882 + ' GD Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                    return result;
                                }
                                //CollisionNP - </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>=16071 - parent or sibling usage 1 + 14
                                gameLayerArray[15] = UFOGDGameLayer;
                                gameLayerArray[34] = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer25;
                                result = true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20882, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return result;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20882] != null) {
                throw new RuntimeException('20882');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20882] = NODE_20882;
            //nbObjetConditionGDNode - //Condition - //NbObjet - GDNode
            final GDNode NODE_21019 = new GDNode(21019) {
                    private final GroupLayerManagerListener groupLayerManagerListener = GroupLayerManagerListener.getInstance();

                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_21019 = 'Condition nodeId=N86555 - 21019 type=NbObjet parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,=,0,';

                    //NbObjet - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        final boolean result = this.processC();
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_21019 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_21019 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_21019, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    //private int index = 0;
                    @Override
                    public boolean processC() throws Exception {
                        //final StringMaker stringBuilder = new StringMaker();
                        final int size = this.groupLayerManagerListener.getGroupSize(this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GroupInterface);
                        //index++;
                        if (size == 0) {
                            //this.logUtil.put(stringBuilder.append(CONDITION_AS_STRING_21019).append(" groupLayerManagerListener.getGroupSize(this.globals.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GroupInterface) == 0").toString(), this, this.commonStrings.PROCESS);
                            return true;
                        } else {
                            //this.logUtil.putF(this.commonStrings.START, this, "Else: groupLayerManagerListener.getGroupSize(this.globals.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GroupInterface) == 0");
                            return false;
                        }
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21019] != null) {
                throw new RuntimeException('21019');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21019] = NODE_21019;
            //orConditionGDNode - //Condition - //BuiltinCommonInstructions::Or - GDNode
            final GDNode NODE_21177 = new GDNode(21177) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_21177 = 'Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters=';

                    //BuiltinCommonInstructions::Or - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //this.logUtil.putF(CONDITION_AS_STRING_21177, this, this.commonStrings.PROCESS);
                        boolean result = false;
                        //subInstructions - //Condition - //CollisionNP - call
                        if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21179].process()) {
                            result = true;
                        }
                        if (result) {
                            this.processSub();
                            return result;
                        }
                        //subInstructions - //Condition - //CollisionNP - call
                        if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21198].process()) {
                            result = true;
                        }
                        if (result) {
                            this.processSub();
                            return result;
                        }
                        return result;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //subInstructions - //Condition - //CollisionNP - call
                        if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21179].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                            this.processMotionSub(motionGestureEvent, lastMotionGestureInput);
                            return true;
                        }
                        //subInstructions - //Condition - //CollisionNP - call
                        if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21198].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                            this.processMotionSub(motionGestureEvent, lastMotionGestureInput);
                            return true;
                        }
                        return false;
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        //subInstructions - //Condition - //CollisionNP - call
                        if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21179].processGD(gameLayerArray)) {
                            this.processArraySub(gameLayerArray);
                            return true;
                        }
                        //subInstructions - //Condition - //CollisionNP - call
                        if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21198].processGD(gameLayerArray)) {
                            this.processArraySub(gameLayerArray);
                            return true;
                        }
                        return false;
                    }

                    @Override
                    public void processSub() throws Exception {
                        //Action - //Scene - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21224].process();
                    }

                    @Override
                    public void processMotionSub(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        //Action - //Scene - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21224].processMotion(motionGestureEvent, lastMotionGestureInput);
                    }

                    @Override
                    public void processArraySub(final GDGameLayer[] gameLayerArray) throws Exception {
                        //Action - //Scene - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21224].processGD(gameLayerArray);
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21177] != null) {
                throw new RuntimeException('21177');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21177] = NODE_21177;
            //CollisionNP - //collisionNPConditionGDNode
            final GDNode NODE_21179 = new GDNode(21179) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_21179 = 'Condition nodeId=N86715 - 21179 type=CollisionNP parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,,,';

                    //CollisionNP - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        boolean result = false;
                        //final BasicArrayList gdObjectList2 = this.globals.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList2 = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                        //CollisionNP - objectsGroups - //</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> - 2
                        final int </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Size3 = this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.size();
                        for (int </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3 = 0; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3 &lt; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Size3; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3++) {
                            //final BasicArrayList gdObjectList = ((BasicArrayList) this.globals.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDObjectListOfList.get(</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3));
                            final BasicArrayList gdGameLayerList = (((BasicArrayList) this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.get(</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3)));
                            //while instead of for since the index is changed in the loop
                            int index2 = 0;
                            while (index2 &lt; gdGameLayerList2.size()) {
                                final int initialSize2 = gdGameLayerList2.size();
                                final GDGameLayer gameLayer2 = ((GDGameLayer) gdGameLayerList2.get(index2));
                                //while instead of for since the index is changed in the loop
                                int index = 0;
                                while (index &lt; gdGameLayerList.size()) {
                                    final int initialSize = gdGameLayerList.size();
                                    final GDGameLayer gameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                                    if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                                        if (gameLayer2.isDestroyed()) {
                                            this.logUtil.putF(this.CONDITION_AS_STRING_21179 + ' Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                            return result;
                                        }
                                        //CollisionNP - </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>=15309 - parent or sibling usage 1 + 6
                                        this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                        this.gameGlobals.@tempGameLayerArray[1] = gameLayer;
                                        //</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
                                        this.gameGlobals.@tempGameLayerArray[7] = gameLayer2;
                                        //</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer25;
                                        this.gameGlobals.@tempGameLayerArray[25] = gameLayer;
                                        //name=subInstructions
                                        result = true;
                                    }
                                    if (initialSize &gt; gdGameLayerList.size()) {
                                        index--;
                                    }
                                    index++;
                                }
                                if (initialSize2 &gt; gdGameLayerList2.size()) {
                                    index2--;
                                }
                                index2++;
                            }
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processIndex(final int index3) throws Exception {
                        super.processStats();
                        boolean result = false;
                        //final BasicArrayList gdObjectList2 = this.globals.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList2 = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                        //CollisionNP - objectsGroups - //</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> - 2
                        final int </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Size3 = this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.size();
                        for (int </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3 = 0; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3 &lt; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Size3; </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3++) {
                            //final BasicArrayList gdObjectList = ((BasicArrayList) this.globals.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDObjectListOfList.get(</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3));
                            final BasicArrayList gdGameLayerList = (((BasicArrayList) this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.get(</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Index3)));
                            //final int </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>Size2 = gdGameLayerList.size();
                            final GDGameLayer gameLayer2 = ((GDGameLayer) gdGameLayerList2.get(index3));
                            //while instead of for since the index is changed in the loop
                            int index = 0;
                            while (index &lt; gdGameLayerList.size()) {
                                final int initialSize = gdGameLayerList.size();
                                final GDGameLayer gameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                                    if (gameLayer2.isDestroyed()) {
                                        this.logUtil.putF(this.CONDITION_AS_STRING_21179 + ' Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                        return result;
                                    }
                                    //CollisionNP - </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>=15309 - parent or sibling usage 1 + 6
                                    this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                    this.gameGlobals.@tempGameLayerArray[1] = gameLayer;
                                    //</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
                                    this.gameGlobals.@tempGameLayerArray[7] = gameLayer2;
                                    //</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer25;
                                    this.gameGlobals.@tempGameLayerArray[25] = gameLayer;
                                    //name=subInstructions
                                    result = true;
                                }
                                if (initialSize &gt; gdGameLayerList.size()) {
                                    index--;
                                }
                                index++;
                            }
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_21179 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        boolean result = false;
                        try {
                            //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
                            final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                            if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size() == 0) {
                                return false;
                            }
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(0));
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
                            //List - //ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>
                            final int sizeG25 = this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.size();
                            for (int indexG25 = 0; indexG25 &lt; sizeG25; indexG25++) {
                                final BasicArrayList </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerList25 = ((BasicArrayList) this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.get(indexG25));
                                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                                if (</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerList25.size() == 0) {
                                    return false;
                                }
                                final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer25 = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerList25.get(0));
                                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>25 = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer25.@gdObject);
                                if (</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer25.getCollidableInferface().isCollision(</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer25, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer)) {
                                    if (</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer25.isDestroyed()) {
                                        this.logUtil.putF(this.CONDITION_AS_STRING_21179 + ' GD Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                        return result;
                                    }
                                    //CollisionNP - </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>=15309 - parent or sibling usage 1 + 6
                                    gameLayerArray[7] = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
                                    gameLayerArray[25] = </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer25;
                                    result = true;
                                }
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_21179, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return result;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21179] != null) {
                throw new RuntimeException('21179');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21179] = NODE_21179;
            //CollisionNP - //collisionNPConditionGDNode
            final GDNode NODE_21198 = new GDNode(21198) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_21198 = 'Condition nodeId=N86734 - 21198 type=CollisionNP parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,,,';

                    //CollisionNP - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        boolean result = false;
                        //final BasicArrayList gdObjectList2 = this.globals.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList2 = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                        //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
                        //while instead of for since the index is changed in the loop
                        int index2 = 0;
                        while (index2 &lt; gdGameLayerList2.size()) {
                            final int initialSize2 = gdGameLayerList2.size();
                            final GDGameLayer gameLayer2 = ((GDGameLayer) gdGameLayerList2.get(index2));
                            //while instead of for since the index is changed in the loop
                            int index = 0;
                            while (index &lt; gdGameLayerList.size()) {
                                final int initialSize = gdGameLayerList.size();
                                final GDGameLayer gameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                                    if (gameLayer2.isDestroyed()) {
                                        this.logUtil.putF(this.CONDITION_AS_STRING_21198 + ' Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                        return result;
                                    }
                                    //CollisionNP - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>=15309 - parent or sibling usage 1 + 6
                                    this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                    this.gameGlobals.@tempGameLayerArray[1] = gameLayer;
                                    //</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
                                    this.gameGlobals.@tempGameLayerArray[7] = gameLayer2;
                                    //</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer25;
                                    this.gameGlobals.@tempGameLayerArray[41] = gameLayer;
                                    //name=subInstructions
                                    result = true;
                                }
                                if (initialSize &gt; gdGameLayerList.size()) {
                                    index--;
                                }
                                index++;
                            }
                            if (initialSize2 &gt; gdGameLayerList2.size()) {
                                index2--;
                            }
                            index2++;
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processIndex(final int index3) throws Exception {
                        super.processStats();
                        boolean result = false;
                        //final BasicArrayList gdObjectList2 = this.globals.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList2 = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                        //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectList;
                        final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
                        //final int </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Size2 = gdGameLayerList.size();
                        final GDGameLayer gameLayer2 = ((GDGameLayer) gdGameLayerList2.get(index3));
                        //while instead of for since the index is changed in the loop
                        int index = 0;
                        while (index &lt; gdGameLayerList.size()) {
                            final int initialSize = gdGameLayerList.size();
                            final GDGameLayer gameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                            if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                                if (gameLayer2.isDestroyed()) {
                                    this.logUtil.putF(this.CONDITION_AS_STRING_21198 + ' Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                    return result;
                                }
                                //CollisionNP - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>=15309 - parent or sibling usage 1 + 6
                                this.gameGlobals.@tempGameLayerArray[0] = gameLayer2;
                                this.gameGlobals.@tempGameLayerArray[1] = gameLayer;
                                //</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
                                this.gameGlobals.@tempGameLayerArray[7] = gameLayer2;
                                //</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer25;
                                this.gameGlobals.@tempGameLayerArray[41] = gameLayer;
                                //name=subInstructions
                                result = true;
                            }
                            if (initialSize &gt; gdGameLayerList.size()) {
                                index--;
                            }
                            index++;
                        }
                        super.processStatsE();
                        return result;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_21198 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        boolean result = false;
                        try {
                            //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
                            final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                            if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size() == 0) {
                                return false;
                            }
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(0));
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
                            //List - //Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
                            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
                            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                            if (</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.size() == 0) {
                                return false;
                            }
                            final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer25 = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.get(0));
                            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>25 = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer25.@gdObject);
                            if (</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer25.getCollidableInferface().isCollision(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer25, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer)) {
                                if (</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer25.isDestroyed()) {
                                    this.logUtil.putF(this.CONDITION_AS_STRING_21198 + ' GD Collision not allowed is already destroyed', this, this.commonStrings.@PROCESS);
                                    return result;
                                }
                                //CollisionNP - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>=15309 - parent or sibling usage 1 + 6
                                gameLayerArray[7] = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
                                gameLayerArray[41] = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer25;
                                result = true;
                            }
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_21198, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return result;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21198] != null) {
                throw new RuntimeException('21198');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21198] = NODE_21198;
            //conditionLayout - //eventsCreateAssignGDObject - END
            this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.CONSTRUCTOR);
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1"><xsl:text>//objectsGroupsAsString=,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Canvas;
import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.input.GDRGameInputProcessor;
import org.allbinary.game.score.HighScore;
import org.allbinary.game.score.HighScores;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDCustomGameLayer;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.screen.DisplayPointScalar;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.input.motion.button.TouchScreenFactory;
import org.allbinary.math.LayerDistanceUtil;
import org.allbinary.math.RectangleCollisionUtil;
import org.allbinary.thread.NullRunnable;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.physics.velocity.VelocityProperties;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.logic.system.os.GenericOperatingSystem;
import org.allbinary.logic.system.os.OperatingSystemFactory;
import org.allbinary.thread.ABRunnable;
import org.allbinary.game.layout.GDUtil;

//LayoutCondition name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1SpecialAnimationConditionGDNodes extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1SpecialAnimationConditionGDNodes getInstance() {
        if (GD1SpecialAnimationConditionGDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1SpecialAnimationConditionGDNodes.instance = new GD1SpecialAnimationConditionGDNodes();
        }
        return ((GD1SpecialAnimationConditionGDNodes) GD1SpecialAnimationConditionGDNodes.instance);
    }

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final String EMPTY_STRING = this.stringUtil.@EMPTY_STRING;

    private final TouchScreenFactory touchScreenFactory = TouchScreenFactory.getInstance();

    private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();

    private final RectangleCollisionUtil rectangleCollisionUtil = RectangleCollisionUtil.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GroupLayerManagerListener groupLayerManagerListener = GroupLayerManagerListener.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDNodes gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(1);

    private final GDObjectStrings objectStrings = GDObjectStrings.getInstance();

    private final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();

    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

    private final GD1SpecialAnimationImageResources imageResources = GD1SpecialAnimationImageResources.getInstance();

    private final GD1SpecialAnimationGDResources resources = GD1SpecialAnimationGDResources.getInstance();

    private GD1SpecialAnimationConditionGDNodes() {
        super(AnimationBehavior.getInstance());
        try {
            this.@logUtil.putF(this.@commonStrings.START, this, this.@commonStrings.CONSTRUCTOR);
            //final int scale = scale2;
            final float scale = GD1LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
            //departSceneConditionGDNode - //Condition - //DepartScene - GDNode
            final GDNode NODE_22255 = new GDNode(22255) {
                    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

                    private final String CONDITION_AS_STRING_22255 = 'Condition nodeId=N87791 - 22255 type=DepartScene parameters=,';

                    //SceneJustBegins - was //DepartScene - condition - At the beginning of the scene - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        if (this.gameGlobalsFactory.@newCanvas) {
                            this.logUtil.putF(this.CONDITION_AS_STRING_22255, this, this.commonStrings.@PROCESS);
                            return true;
                        }
                        return false;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_22255 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_22255 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_22255, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22255] != null) {
                throw new RuntimeException('22255');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22255] = NODE_22255;
            //sourisBoutonConditionGDNode - //Condition - //SourisBouton - GDNode
            final GDNode NODE_22392 = new GDNode(22392) {
                    private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();

                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_22392 = 'Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,';

                    //MouseButton - //SourisBouton - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        //Action - //Scene - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22406].process();
                        return true;
                    }

                    private boolean released = true;

                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_22392, this, this.commonStrings.PROCESS);
                        if (motionGestureEvent.getMotionGesture() == this.touchMotionGestureFactory.@RELEASED) {
                            //this.logUtil.putF(CONDITION_AS_STRING_22392 + "released", this, this.commonStrings.PROCESS);
                            this.released = true;
                            return false;
                        }
                        if (motionGestureEvent.getMotionGesture() == this.touchMotionGestureFactory.@PRESSED) {
                            //this.logUtil.putF(CONDITION_AS_STRING_22392 + "pressed", this, this.commonStrings.PROCESS);
                            this.released = false;
                        }
                        if (this.released) {
                            return false;
                        }
                        //Action - //Scene - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22406].processMotion(motionGestureEvent, lastMotionGestureInput);
                        return true;
                    }

                    public boolean processReleased() throws Exception {
                        this.processReleasedStats();
                        //Action - //Scene - call
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22406].processReleased();
                        return true;
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_22392 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_22392, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22392] != null) {
                throw new RuntimeException('22392');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22392] = NODE_22392;
            //anykeyPressedConditionGDNode - //Condition - //AnyKeyPressed - GDNode
            final GDNode NODE_22429 = new GDNode(22429) {
                    private final GDUtil gdUtil = GDUtil.getInstance();

                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

                    private final String CONDITION_AS_STRING_22429 = 'Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,';

                    //AnyKeyPressed - condition - //forExtension=
                    @Override
                    public boolean process() throws Exception {
                        super.processStats();
                        this.logUtil.putF(this.CONDITION_AS_STRING_22429, this, this.commonStrings.@PROCESS);
                        //
                        this.globals.@anyKeyProcessorArray[0] = new GDRGameInputProcessor() {
                            private final GDUtil gdUtil = GDUtil.getInstance();

                            private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                            private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

                            public void process(final AllBinaryLayerManager allbinaryLayerManager, final Integer keyAsInteger) throws Exception {
                                this.releasedGameInputProcessor.process(allbinaryLayerManager, keyAsInteger);
                                //Action - //Scene - call
                                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22440].process();
                            }

                            public void processReleased(final AllBinaryLayerManager allbinaryLayerManager, final Integer keyAsInteger) throws Exception {
                                //Action - //Scene - call
                                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22440].processReleased();
                                this.releasedGameInputProcessor.processReleased(allbinaryLayerManager, keyAsInteger);
                            }

                        };
                        //Make sure we only call this 1 time
                        this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22429] = new GDNode(22429);
                        return true;
                    }

                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        //this.logUtil.putF(CONDITION_AS_STRING_22429 + "motion", this, this.commonStrings.PROCESS);
                        return this.process();
                    }

                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);
                        try {
                            //this.logUtil.putF(CONDITION_AS_STRING_22429 + "GD", this, this.commonStrings.PROCESS);
                            return this.process();
                        } catch (Exception e_a1) {
                            this.logUtil.put(String.valueOf(this.commonStrings.@EXCEPTION_LABEL) + this.CONDITION_AS_STRING_22429, this, this.commonStrings.@PROCESS, e_a1);
                        }
                        return true;
                    }

                    @Override
                    public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                        final GDObject gdObject = gameLayer.@gdObject;
                        this.processGDObject(gdObject, x, y);
                    }

                    @Override
                    public void processGDObject(final GDObject gdObject, final int x, final int y) {
                        throw new RuntimeException();
                    }

                };
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22429] != null) {
                throw new RuntimeException('22429');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22429] = NODE_22429;
            //conditionLayout - //eventsCreateAssignGDObject - END
            this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.CONSTRUCTOR);
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDLayoutConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
