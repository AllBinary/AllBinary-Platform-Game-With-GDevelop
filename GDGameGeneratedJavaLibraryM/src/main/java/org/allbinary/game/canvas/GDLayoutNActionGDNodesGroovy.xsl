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
<xsl:variable name="symbolBackground" select="(//objects)[8]/name"/>
<xsl:variable name="symbolBase" select="(//objects)[19]/name"/>
<xsl:variable name="symbolBomb" select="(//objects)[16]/name"/>
<xsl:variable name="symbolBullet" select="(//objects)[9]/name"/>
<xsl:variable name="symbolCount" select="(//objects)[17]/name"/>
<xsl:variable name="symbolEnemy" select="(//objectsGroups)[1]/name"/>
<xsl:variable name="symbolFire" select="(//objects)[12]/name"/>
<xsl:variable name="symbolInstruction1" select="(//objects)[22]/name"/>
<xsl:variable name="symbolInstruction2" select="(//objects)[23]/name"/>
<xsl:variable name="symbolInvader1" select="(//objects)[1]/name"/>
<xsl:variable name="symbolInvader2" select="(//objects)[2]/name"/>
<xsl:variable name="symbolInvader3" select="(//objects)[3]/name"/>
<xsl:variable name="symbolInvaderTimer" select="translate((//parameters)[238], '&quot;', '')"/>
<xsl:variable name="symbolLeft" select="(//objects)[10]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolRight" select="(//objects)[11]/name"/>
<xsl:variable name="symbolScoreNUM" select="(//objects)[14]/name"/>
<xsl:variable name="symbolShip" select="(//objects)[7]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:variable name="symbolUFOTime" select="(//variables)[15]/name"/>
<xsl:variable name="symbolbombFrequency" select="(//variables)[19]/name"/>
<xsl:variable name="symbolcontrolsTimeoutTime" select="(//variables)[4]/name"/>
<xsl:variable name="symboldefaultDenominator" select="(//variables)[3]/name"/>
<xsl:variable name="symboldelayNominator" select="(//variables)[10]/name"/>
<xsl:variable name="symboldifficultyNominator" select="(//variables)[2]/name"/>
<xsl:variable name="symbolenemyDirection" select="(//variables)[8]/name"/>
<xsl:variable name="symbolenemyRow" select="(//variables)[11]/name"/>
<xsl:variable name="symbolplayer_hold_num0_key" select="(//variables)[5]/name"/>
<xsl:variable name="symbolplayer_turnleft_key" select="(//variables)[7]/name"/>
<xsl:variable name="symbolplayer_turnright_key" select="(//variables)[6]/name"/>
<xsl:variable name="symbolrandomValue" select="(//variables)[17]/name"/>
<xsl:variable name="symbolscoreLong" select="(//variables)[1]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0 and $partition = 0"><xsl:text>//objectsGroupsAsString=,</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas.node.action;

import javax.microedition.lcdui.Canvas;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.TsUtil;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.ABToGBUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGDResources;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory;
import org.allbinary.game.canvas.GDGlobalsGDResources;
import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.GDGameCommandFactory;
import org.allbinary.game.GameInfo;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.physics.velocity.DragVelocityBehavior;
import org.allbinary.game.physics.velocity.NoDragVelocityBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.game.score.BasicHighScoresFactory;
import org.allbinary.game.score.HighScore;
import org.allbinary.game.score.HighScoreNamePersistanceSingleton;
import org.allbinary.game.score.HighScores;
import org.allbinary.game.score.HighScoresHelper</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>;
import org.allbinary.game.score.HighScoresResultsListener;
import org.allbinary.game.score.displayable.HighScoreUtil;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.command.MyCommandsFactory;
import org.allbinary.input.event.VirtualKeyboardEventHandler;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.media.audio.Sound;
import org.allbinary.math.NoDecimalTrigTable;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.thread.SecondaryThreadPool;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layer.behavior.PathFindingBehavior;
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GD0SpecialAnimationExternalLayoutGDNodes;
import org.allbinary.game.canvas.GD0SpecialAnimationExternalLayoutGDNodes;
import org.allbinary.game.canvas.GD0SpecialAnimationExternalLayoutGDNodes;
import org.allbinary.game.gd.resource.GD</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Laserretro003Sound;
import org.allbinary.game.gd.resource.GDLowrandomSound;
import org.allbinary.game.gd.resource.GDLaserretro004Sound;
import org.allbinary.game.gd.resource.GDLaserretro004Sound;
import org.allbinary.game.gd.resource.GDRetroExplosionShort08Sound;
import org.allbinary.game.gd.resource.GDRetroExplosionShort07Sound;
import org.allbinary.game.gd.resource.GDRetroExplosionShort10Sound;
import org.allbinary.game.gd.resource.GDRetroExplosionShort10Sound;
import org.allbinary.game.gd.resource.GDTwotone2Sound;
import org.allbinary.game.gd.resource.GDRetroExplosionShort08Sound;

//LayoutAction name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0Action0GDNodes {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0Action0GDNodes getInstance() {
        if (GD0Action0GDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0Action0GDNodes.instance = new GD0Action0GDNodes();
        }
        return ((GD0Action0GDNodes) GD0Action0GDNodes.instance);
    }

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final String EMPTY_STRING = this.stringUtil.@EMPTY_STRING;

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDStrings gdStrings = GDStrings.getInstance();

    private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

    private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

    private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

    private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

    private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

    private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

    //scaleProperty
    private final float scale = GD0LayoutUtil.getInstance().@scale;

    private final float halfScale = ((float) ((((float) this.scale)) / 2));

    //same as AndroidUtil.isAndroid ? scale : scale / 2.0f;
    private final float scaleTouchButtons = 1;

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
    public class GD17130GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17130GDNode() {
            super(17130);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17130 = 'B: Action nodeId=N82666 - 17130 type=ResetTimer parameters=,</xsl:text><xsl:value-of select="$symbolInvaderTimer"/><xsl:text>,';

        //ResetTimer - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_17130, this, this.commonStrings.PROCESS);
            this.globals.@</xsl:text><xsl:value-of select="$symbolInvaderTimer"/><xsl:text>TimeDelayHelper.setStartTime(this.gdUtil.@globalsGameTickTimeDelayHelper.@lastStartTime);
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            //this.processStats();
            return this.process();
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17130, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_17130, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17130, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD17130GDNode NODE_17130 = new GD17130GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
    public class GD17144GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17144GDNode() {
            super(17144);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17144 = 'B: Action nodeId=N82680 - 17144 type=ResetTimer parameters=,</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>r,';

        //ResetTimer - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_17144, this, this.commonStrings.PROCESS);
            this.globals.@</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>rTimeDelayHelper.setStartTime(this.gdUtil.@globalsGameTickTimeDelayHelper.@lastStartTime);
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            //this.processStats();
            return this.process();
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17144, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_17144, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17144, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD17144GDNode NODE_17144 = new GD17144GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
    public class GD17194GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17194GDNode() {
            super(17194);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17194 = 'B: Action nodeId=N82730 - 17194 type=ModVarScene parameters=invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,=,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17194, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17194, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17194, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD17194GDNode NODE_17194 = new GD17194GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
    public class GD17212GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17212GDNode() {
            super(17212);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17212 = 'B: Action nodeId=N82748 - 17212 type=ModVarScene parameters=invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,=,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17212, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17212, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17212, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD17212GDNode NODE_17212 = new GD17212GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
    public class GD17230GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17230GDNode() {
            super(17230);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17230 = 'B: Action nodeId=N82766 - 17230 type=ModVarScene parameters=invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,=,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17230, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17230, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17230, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD17230GDNode NODE_17230 = new GD17230GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
    public class GD17284GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17284GDNode() {
            super(17284);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17284 = 'B: Action nodeId=N82820 - 17284 type=ModVarScene parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,=,24,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 24;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17284, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17284, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 24;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17284, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD17284GDNode NODE_17284 = new GD17284GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
    public class GD17302GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17302GDNode() {
            super(17302);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17302 = 'B: Action nodeId=N82838 - 17302 type=ModVarScene parameters=bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,=,0,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 0;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17302, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17302, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = 0;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17302, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD17302GDNode NODE_17302 = new GD17302GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
    public class GD17320GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17320GDNode() {
            super(17320);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17320 = 'B: Action nodeId=N82856 - 17320 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text>,=,4,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text> = 4;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17320, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17320, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text> = 4;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17320, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD17320GDNode NODE_17320 = new GD17320GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=2 
    public class GD17421GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17421GDNode() {
            super(17421);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17421 = 'B: Action nodeId=N82957 - 17421 type=SetX parameters=</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,=,0,';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_17421, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=15610 for </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_17421 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_17421 + </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>.setX(0);
                    </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17421, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17421, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15610 for </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer = gameLayerArray[10];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_17421 + </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>.setX(0);
                </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17421, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD17421GDNode NODE_17421 = new GD17421GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=4 conditionEventPosition=2 
    public class GD17484GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17484GDNode() {
            super(17484);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17484 = 'B: Action nodeId=N83020 - 17484 type=SetY parameters=</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>,=,this.gdUtil.SceneWindowHeight() - </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>.Height(null),';

        //SetY - was //MettreY - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_17484, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=15680 for </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_17484 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_17484 + </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>.setY(this.gdUtil.SceneWindowHeight() - </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>.Height(null));
                    </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17484, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17484, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15680 for </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer = gameLayerArray[11];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_17484 + </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>.setY(this.gdUtil.SceneWindowHeight() - </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>.Height(null));
                </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17484, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setY(y);
        }

    }

    public final GD17484GDNode NODE_17484 = new GD17484GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=5 conditionEventPosition=2 
    public class GD17511GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17511GDNode() {
            super(17511);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17511 = 'B: Action nodeId=N83047 - 17511 type=SetX parameters=</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>,=,this.gdUtil.SceneWindowWidth() - </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.Width(null),';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_17511, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=15789 for </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_17511 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_17511 + </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.setX(this.gdUtil.SceneWindowWidth() - </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.Width(null));
                    </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17511, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17511, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15789 for </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer = gameLayerArray[12];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_17511 + </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.setX(this.gdUtil.SceneWindowWidth() - </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.Width(null));
                </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17511, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD17511GDNode NODE_17511 = new GD17511GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=6 conditionEventPosition=2 
    public class GD17574GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17574GDNode() {
            super(17574);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17574 = 'B: Action nodeId=N83110 - 17574 type=SetY parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,=,this.gdUtil.SceneWindowHeight() - </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Height(null) - (this.gdUtil.SceneWindowHeight() / 10),';

        //SetY - was //MettreY - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_17574, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_17574 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_17574 + </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.setY(this.gdUtil.SceneWindowHeight() - </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Height(null) - (Math.divideExact(this.gdUtil.SceneWindowHeight(), 10)));
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17574, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17574, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = gameLayerArray[7];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_17574 + </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.setY(this.gdUtil.SceneWindowHeight() - </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Height(null) - (Math.divideExact(this.gdUtil.SceneWindowHeight(), 10)));
                </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17574, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setY(y);
        }

    }

    public final GD17574GDNode NODE_17574 = new GD17574GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=8 conditionEventPosition=2 
    public class GD17634GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17634GDNode() {
            super(17634);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17634 = 'B: Action nodeId=N83170 - 17634 type=BuiltinExternalLayouts::CreateObjectsFromExternalLayout parameters=,Landscape</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>s,0,0,1,';

        //BuiltinExternalLayouts::CreateObjectsFromExternalLayout
        @Override
        public boolean process() throws Exception {
            super.processStats();
            final GD0SpecialAnimationExternalLayoutGDNodes gdLayoutGDNodes = GD0SpecialAnimationExternalLayoutGDNodes.getInstance();
            final String LAYOUT = 'Landscape</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>s';
            final int size = gdLayoutGDNodes.@layoutNameList.size();
            String key;
            int index = 0;
            while (index &lt; size) {
                key = ((String) gdLayoutGDNodes.@layoutNameList.get(index));
                //stringMaker.append(key);
                if (this.tsUtil.compareTo(key, LAYOUT) == 0) {
                    break;
                }
                index++;
            }
            //logUtil.putF(ACTION_AS_STRING_17634 + LAYOUT, this, commonStrings.PROCESS);
            final GDNode layoutGDNode = ((GDNode) gdLayoutGDNodes.@layoutGDNodeList.get(index));
            //externalLinkLayoutGDNode - process
            layoutGDNode.process();
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(ACTION_AS_STRING_17634, this, commonStrings.PROCESS);
            return this.process();
        }

    }

    public final GD17634GDNode NODE_17634 = new GD17634GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=12 
    public class GD17864GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17864GDNode() {
            super(17864);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17864 = 'B: Action nodeId=N83400 - 17864 type=ResizableCapability::ResizableBehavior::SetSize parameters=</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>,Resizable,this.gdUtil.SceneWindowWidth() + 30,this.gdUtil.SceneWindowHeight() + 30,';

        //ResizableCapability::ResizableBehavior::SetSize - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //this.logUtil.putF(ACTION_AS_STRING_17864, this, this.commonStrings.PROCESS);
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList;
                final int size = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.size();
                GDGameLayer </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>;
                for (int index = 0; index &lt; size; index++) {
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.get(index));
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.@gdObject);
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.updateSize(this.gdUtil.SceneWindowWidth() + 30, ((int) this.gdUtil.SceneWindowHeight()) + 30);
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateSize();
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.setScalable();
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17864, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            super.processStats();
            try {
                //this.logUtil.putF(ACTION_AS_STRING_AT_17864 + index, this, this.commonStrings.PROCESS);
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList;
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.get(index));
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.@gdObject);
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.updateSize(this.gdUtil.SceneWindowWidth() + 30, ((int) this.gdUtil.SceneWindowHeight()) + 30);
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateSize();
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.setScalable();
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17864, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17864, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15419 for </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer = gameLayerArray[8];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>,
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.updateSize(this.gdUtil.SceneWindowWidth() + 30, ((int) this.gdUtil.SceneWindowHeight()) + 30);
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateSize();
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.setScalable();
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17864, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD17864GDNode NODE_17864 = new GD17864GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=12 
    public class GD17933GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17933GDNode() {
            super(17933);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17933 = 'B: Action nodeId=N83469 - 17933 type=SetX parameters=</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,+,75,';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_17933, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_17933 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_17933 + </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.@xP + 75);
                    </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17933, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17933, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = gameLayerArray[19];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_17933 + </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.@xP + 75);
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17933, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD17933GDNode NODE_17933 = new GD17933GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=14 conditionEventPosition=2 
    public class GD18132GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18132GDNode() {
            super(18132);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18132 = 'B: Action nodeId=N83668 - 18132 type=ModVarGlobalTxt parameters=</xsl:text><xsl:value-of select="$symbolplayer_hold_num0_key"/><xsl:text>,=,w,';

        //GDStringLiteral - BuiltinCommonInstructions::CompareStrings
        private final String __W = 'w';

        //ModVarGlobalTxt - //</xsl:text><xsl:value-of select="$symbolplayer_hold_num0_key"/><xsl:text>,=,"w", - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //objectInParam=
            this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolplayer_hold_num0_key"/><xsl:text> = this.__W;
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18132, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //objectInParam=
                this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolplayer_hold_num0_key"/><xsl:text> = 'w';
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18132, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18132GDNode NODE_18132 = new GD18132GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=14 conditionEventPosition=2 
    public class GD18150GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18150GDNode() {
            super(18150);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18150 = 'B: Action nodeId=N83686 - 18150 type=ModVarGlobalTxt parameters=</xsl:text><xsl:value-of select="$symbolplayer_turnright_key"/><xsl:text>,=,d,';

        //GDStringLiteral - BuiltinCommonInstructions::CompareStrings
        private final String __D = 'd';

        //ModVarGlobalTxt - //</xsl:text><xsl:value-of select="$symbolplayer_turnright_key"/><xsl:text>,=,"d", - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //objectInParam=
            this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolplayer_turnright_key"/><xsl:text> = this.__D;
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18150, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //objectInParam=
                this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolplayer_turnright_key"/><xsl:text> = 'd';
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18150, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18150GDNode NODE_18150 = new GD18150GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=5 conditionEventPosition= 
    public class GD18264GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18264GDNode() {
            super(18264);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18264 = 'B: Action nodeId=N83800 - 18264 type=SetNumberVariable parameters=</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text>,=,gameTickTimeDelayHelper.startTime,';

        //SetNumberVariable was //ModVarGlobal - //</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text>,=,gameTickTimeDelayHelper.startTime, - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //objectInParam=gameTickTimeDelayHelper
            this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text> = gameTickTimeDelayHelper.@startTime;
            //paramsMappedFromParents=
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18264, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //objectInParam=gameTickTimeDelayHelper
                this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text> = gameTickTimeDelayHelper.@startTime;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18264, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18264GDNode NODE_18264 = new GD18264GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=5 conditionEventPosition= 
    public class GD18282GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18282GDNode() {
            super(18282);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18282 = 'B: Action nodeId=N83818 - 18282 type=SetX parameters=</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>,=,this.gdUtil.SceneWindowWidth() - </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.Width(null),';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_18282, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //List - //Object - found - //id=15789 for </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList;
                //final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> = (GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.gdObject;
                final int size2 = </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_18282 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_18282 + </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.setX(this.gdUtil.SceneWindowWidth() - </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.Width(null));
                    </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18282, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18282, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //List - //Object - found - //id=15789 for </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList;
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                if (</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.size() == 0) {
                    return false;
                }
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.get(0));
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_18282 + </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.setX(this.gdUtil.SceneWindowWidth() - </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.Width(null));
                </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18282, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD18282GDNode NODE_18282 = new GD18282GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=6 conditionEventPosition= 
    public class GD18324GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18324GDNode() {
            super(18324);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18324 = 'B: Action nodeId=N83860 - 18324 type=HideLayer parameters=,Overlay,';

        //HideLayer - action - do not confuse with show/hide gameLayer - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18324 + this.commonStrings.NOT_IMPLEMENTED, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18324, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_18324, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18324, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18324GDNode NODE_18324 = new GD18324GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=6 conditionEventPosition= 
    public class GD18350GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18350GDNode() {
            super(18350);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18350 = 'B: Action nodeId=N83886 - 18350 type=Hide parameters=</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>,';

        //Cache - action - Release to cache to hide - hide gameLayer - not to be confused with a named UI Layer for that you need ShowLayer/HideLayer - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18350, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList;
            final int size2 = gdGameLayerList.size();
            GDGameLayer gdGameLayer;
            for (int index2 = 0; index2 &lt; size2; index2++) {
                gdGameLayer = ((GDGameLayer) gdGameLayerList.get(index2));
                gdGameLayer.setVisible(false);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processIndexStats(index3);
            //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDObjectList;
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList;
            final GDGameLayer gdGameLayer = ((GDGameLayer) gdGameLayerList.get(index3));
            gdGameLayer.setVisible(false);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18350, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //List - //Object - found - //id=15680 for </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList;
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                if (</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.size() == 0) {
                    return false;
                }
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.get(0));
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer.@gdObject);
                </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer.setVisible(false);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18350, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18350GDNode NODE_18350 = new GD18350GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=6 conditionEventPosition= 
    public class GD18362GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18362GDNode() {
            super(18362);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18362 = 'B: Action nodeId=N83898 - 18362 type=Hide parameters=</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>,';

        //Cache - action - Release to cache to hide - hide gameLayer - not to be confused with a named UI Layer for that you need ShowLayer/HideLayer - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18362, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList;
            final int size2 = gdGameLayerList.size();
            GDGameLayer gdGameLayer;
            for (int index2 = 0; index2 &lt; size2; index2++) {
                gdGameLayer = ((GDGameLayer) gdGameLayerList.get(index2));
                gdGameLayer.setVisible(false);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processIndexStats(index3);
            //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDObjectList;
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList;
            final GDGameLayer gdGameLayer = ((GDGameLayer) gdGameLayerList.get(index3));
            gdGameLayer.setVisible(false);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18362, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //List - //Object - found - //id=15789 for </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList;
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                if (</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.size() == 0) {
                    return false;
                }
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.get(0));
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.@gdObject);
                </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.setVisible(false);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18362, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18362GDNode NODE_18362 = new GD18362GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=7 
    public class GD18402GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18402GDNode() {
            super(18402);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18402 = 'B: Action nodeId=N83938 - 18402 type=MettreX parameters=</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>,+,20 * this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text>),';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_18402, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_18402 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_18402 + </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.@xP + 20 * this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text>));
                    </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18402, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18402, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_18402 + </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.@xP + 20 * this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text>));
                </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18402, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD18402GDNode NODE_18402 = new GD18402GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=7 
    public class GD18420GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18420GDNode() {
            super(18420);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18420 = 'B: Action nodeId=N83956 - 18420 type=MettreY parameters=</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>,=,24 + (20 * this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text>)),';

        //SetY - was //MettreY - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_18420, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_18420 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_18420 + </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.setY(24 + (20 * this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text>)));
                    </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18420, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18420, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_18420 + </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.setY(24 + (20 * this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text>)));
                </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18420, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setY(y);
        }

    }

    public final GD18420GDNode NODE_18420 = new GD18420GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=2 conditionEventPosition=7 
    public class GD18574GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18574GDNode() {
            super(18574);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18574 = 'B: Action nodeId=N84110 - 18574 type=MettreY parameters=</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>,=,88 + (20 * this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text>)),';

        //SetY - was //MettreY - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_18574, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_18574 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_18574 + </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.setY(88 + (20 * this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text>)));
                    </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18574, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18574, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = gameLayerArray[5];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_18574 + </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.setY(88 + (20 * this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text>)));
                </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18574, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setY(y);
        }

    }

    public final GD18574GDNode NODE_18574 = new GD18574GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=2 conditionEventPosition=7 
    public class GD18592GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18592GDNode() {
            super(18592);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18592 = 'B: Action nodeId=N84128 - 18592 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text>,=,this.gdUtil.Random(30),';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text> = this.gdUtil.Random(30);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18592, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18592, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = gameLayerArray[5];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text> = this.gdUtil.Random(30);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18592, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18592GDNode NODE_18592 = new GD18592GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=2 
    public class GD18660GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18660GDNode() {
            super(18660);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18660 = 'B: Action nodeId=N84196 - 18660 type=Create parameters=,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.Width(null) / 2),</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.Y(),,';

        //createActionProcess - //Create - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> - GDObject - START - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18660, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //Parent - Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> offset=0 readOffset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = gameLayerArray[5];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), this.globals.@BOMB_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.Width(null), 2)), </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.Y(), 6);
            //createGDObject - //Create - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>);
            this.processEnd();
            //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>,
            return true;
        }

        private CollidableDestroyableDamageableLayer createdGameLayer = CollidableDestroyableDamageableLayer.getNullInstance();

        @Override
        public boolean processCreate() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18660, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //Parent - Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> offset=0 readOffset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = gameLayerArray[5];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), this.globals.@BOMB_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.Width(null), 2)), </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.Y(), 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>);
            //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>,
            return true;
        }

        @Override
        public boolean processCreateWithGDObject(final GDObject gdObject) throws Exception {
            super.processCreateStats(gdObject);
            //this.globals.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectList.add(gdObject);
            final StringMaker stringBuilder = new StringMaker();
            //final int index = this.globals.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>CacheGDGameLayerList.size() &lt; 1) {
                if (this.gameGlobals.@creationIndex[16] == Integer.MAX_VALUE) {
                    this.gameGlobals.@creationIndex[16] = 0;
                }
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = this.resources.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerFactory.create(0, stringBuilder.append(this.globals.@BOMB_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(this.gameGlobals.@creationIndex[16]).toString(), gdObject, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                //Increment after use since Kotlin can not increment an array element inside an expression
                this.gameGlobals.@creationIndex[16] = this.gameGlobals.@creationIndex[16] + 1;
            } else {
                //stringBuilder.append("Cached: ");
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>CacheGDGameLayerList.removeAt(0));
                //</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.setInitialScale(scale, scale);
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.setGDObject(gdObject);
            }
            //Create - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>=16192 - parent or sibling usage 1 + 15
            final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
            //Using param that is not from the first 2 GameLayers - set
            this.gameGlobals.@tempGameLayerArray[16] = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
            </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer);
            this.@createdGameLayer = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
            //this.logUtil.putF(ACTION_AS_STRING_18660 + stringBuilder.toString(), this, this.commonStrings.PROCESS);
            return false;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18660, this, this.commonStrings.PROCESS);
            return this.process();
        }

        //totalRecursions=2
        @Override
        public boolean processCreateGD(final GDGameLayer[] gameLayerArray) throws Exception {
            //Parent - Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> offset=0 readOffset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = gameLayerArray[5];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), this.globals.@BOMB_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.Width(null), 2)), </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.Y(), 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>);
            //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>,
            return false;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = gameLayerArray[5];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.@gdObject);
                //List - //Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
                //createActionProcess - //GDEventCreatedAssignGDObject
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), this.globals.@BOMB_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.Width(null), 2)), </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.Y(), 6);
                //createGDObject - //Create
                this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18660, this, this.@commonStrings.@PROCESS, e);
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

        @Override
        public void processEnd() throws Exception {
            super.processEndStats();
            //this.logUtil.putF(ACTION_AS_STRING_18660 + index, this, this.commonStrings.END);
            if (this.createdGameLayer !== CollidableDestroyableDamageableLayer.getNullInstance()) {
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = ((GDGameLayer) this.createdGameLayer);
                //updateGDObject - 3
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer);
            } else {
            }
        }

    }

    public final GD18660GDNode NODE_18660 = new GD18660GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=2 
    public class GD18682GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18682GDNode() {
            super(18682);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18682 = 'B: Action nodeId=N84218 - 18682 type=ModVarScene parameters=bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,+,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> += 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18682, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18682, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = gameLayerArray[5];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=
                this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> += 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18682, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18682GDNode NODE_18682 = new GD18682GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=7 
    public class GD18734GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18734GDNode() {
            super(18734);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18734 = 'B: Action nodeId=N84270 - 18734 type=MettreY parameters=</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>,=,152 + (20 * this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text>)),';

        //SetY - was //MettreY - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_18734, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=15200 for </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_18734 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_18734 + </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.setY(152 + (20 * this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text>)));
                    </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18734, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18734, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15200 for </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer = gameLayerArray[6];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_18734 + </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.setY(152 + (20 * this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text>)));
                </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18734, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setY(y);
        }

    }

    public final GD18734GDNode NODE_18734 = new GD18734GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=7 
    public class GD18752GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18752GDNode() {
            super(18752);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18752 = 'B: Action nodeId=N84288 - 18752 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text>,=,this.gdUtil.Random(30),';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text> = this.gdUtil.Random(30);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18752, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18752, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15200 for </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer = gameLayerArray[6];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text> = this.gdUtil.Random(30);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18752, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18752GDNode NODE_18752 = new GD18752GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3 
    public class GD18820GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18820GDNode() {
            super(18820);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18820 = 'B: Action nodeId=N84356 - 18820 type=Create parameters=,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.Width(null) / 2),</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.Y(),,';

        //createActionProcess - //Create - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> - GDObject - START - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18820, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //Parent - Object - found - //id=15200 for </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> offset=0 readOffset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer = gameLayerArray[6];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), this.globals.@BOMB_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.Width(null), 2)), </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.Y(), 6);
            //createGDObject - //Create - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>);
            this.processEnd();
            //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>,
            return true;
        }

        private CollidableDestroyableDamageableLayer createdGameLayer = CollidableDestroyableDamageableLayer.getNullInstance();

        @Override
        public boolean processCreate() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18820, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //Parent - Object - found - //id=15200 for </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> offset=0 readOffset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer = gameLayerArray[6];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), this.globals.@BOMB_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.Width(null), 2)), </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.Y(), 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>);
            //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>,
            return true;
        }

        @Override
        public boolean processCreateWithGDObject(final GDObject gdObject) throws Exception {
            super.processCreateStats(gdObject);
            //this.globals.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectList.add(gdObject);
            final StringMaker stringBuilder = new StringMaker();
            //final int index = this.globals.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>CacheGDGameLayerList.size() &lt; 1) {
                if (this.gameGlobals.@creationIndex[16] == Integer.MAX_VALUE) {
                    this.gameGlobals.@creationIndex[16] = 0;
                }
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = this.resources.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerFactory.create(0, stringBuilder.append(this.globals.@BOMB_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(this.gameGlobals.@creationIndex[16]).toString(), gdObject, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                //Increment after use since Kotlin can not increment an array element inside an expression
                this.gameGlobals.@creationIndex[16] = this.gameGlobals.@creationIndex[16] + 1;
            } else {
                //stringBuilder.append("Cached: ");
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>CacheGDGameLayerList.removeAt(0));
                //</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.setInitialScale(scale, scale);
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.setGDObject(gdObject);
            }
            //Create - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>=16192 - parent or sibling usage 1 + 15
            final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
            //Using param that is not from the first 2 GameLayers - set
            this.gameGlobals.@tempGameLayerArray[16] = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
            </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer);
            this.@createdGameLayer = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
            //this.logUtil.putF(ACTION_AS_STRING_18820 + stringBuilder.toString(), this, this.commonStrings.PROCESS);
            return false;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18820, this, this.commonStrings.PROCESS);
            return this.process();
        }

        //totalRecursions=2
        @Override
        public boolean processCreateGD(final GDGameLayer[] gameLayerArray) throws Exception {
            //Parent - Object - found - //id=15200 for </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> offset=0 readOffset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer = gameLayerArray[6];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), this.globals.@BOMB_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.Width(null), 2)), </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.Y(), 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>);
            //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>,
            return false;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15200 for </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer = gameLayerArray[6];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.@gdObject);
                //List - //Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
                //createActionProcess - //GDEventCreatedAssignGDObject
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), this.globals.@BOMB_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.Width(null), 2)), </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.Y(), 6);
                //createGDObject - //Create
                this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18820, this, this.@commonStrings.@PROCESS, e);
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

        @Override
        public void processEnd() throws Exception {
            super.processEndStats();
            //this.logUtil.putF(ACTION_AS_STRING_18820 + index, this, this.commonStrings.END);
            if (this.createdGameLayer !== CollidableDestroyableDamageableLayer.getNullInstance()) {
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = ((GDGameLayer) this.createdGameLayer);
                //updateGDObject - 3
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer);
            } else {
            }
        }

    }

    public final GD18820GDNode NODE_18820 = new GD18820GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3 
    public class GD18842GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18842GDNode() {
            super(18842);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18842 = 'B: Action nodeId=N84378 - 18842 type=ModVarScene parameters=bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,+,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> += 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18842, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18842, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15200 for </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer = gameLayerArray[6];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=
                this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> += 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18842, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18842GDNode NODE_18842 = new GD18842GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3 
    public class GD18860GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18860GDNode() {
            super(18860);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18860 = 'B: Action nodeId=N84396 - 18860 type=PlaySoundOnChannel parameters=,bomb_laserretro_003.ogg,3,30,100,,';

        //PlaySoundOnChannel - was //PlaySoundCanal - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18860, this, this.commonStrings.PROCESS);
            try {
                final Sound sound = GD</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Laserretro003Sound.getInstance();
                final PlayerComposite player = ((PlayerComposite) sound.getPlayerP());
                int leftVolume = 100;
                int rightVolume = 100;
                final int volume = 100;
                //this.logUtil.putF(ACTION_AS_STRING_18860 + volume, this, this.commonStrings.PROCESS);
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume(leftVolume, rightVolume);
                if (!this.gameGlobals.@channelSoundArray[3].contains(sound)) {
                    this.gameGlobals.@channelSoundArray[3].add(sound);
                }
                player.start();
            } catch (Exception e) {
                this.@logUtil.put(this.ACTION_AS_STRING_18860, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            //this.processStats();
            return this.process();
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18860, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_18860, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18860, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18860GDNode NODE_18860 = new GD18860GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=6 
    public class GD18993GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18993GDNode() {
            super(18993);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18993 = 'B: Action nodeId=N84529 - 18993 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text>,=,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text> = 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18993, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18993, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = gameLayerArray[0];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text> = 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18993, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18993GDNode NODE_18993 = new GD18993GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=6 
    public class GD19011GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19011GDNode() {
            super(19011);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19011 = 'B: Action nodeId=N84547 - 19011 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text>,+,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text> += 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19011, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19011, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = gameLayerArray[0];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text> += 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19011, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19011GDNode NODE_19011 = new GD19011GDNode();

    //Action - GDNode - for Condition totalRecursions=3 eventPosition=1 conditionEventPosition=1 
    public class GD19052GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19052GDNode() {
            super(19052);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19052 = 'B: Action nodeId=N84588 - 19052 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>,-,100,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> -= 100;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19052, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19052, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = gameLayerArray[0];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> -= 100;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19052, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19052GDNode NODE_19052 = new GD19052GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=6 
    public class GD19113GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19113GDNode() {
            super(19113);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19113 = 'B: Action nodeId=N84649 - 19113 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text>,+,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text> += 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19113, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19113, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = gameLayerArray[0];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text> += 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19113, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19113GDNode NODE_19113 = new GD19113GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=8 conditionEventPosition=7 
    public class GD19190GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19190GDNode() {
            super(19190);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19190 = 'B: Action nodeId=N84726 - 19190 type=Delete parameters=</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,';

        //Delete - action - </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> - //forExtension=
        @Override
        public boolean process() throws Exception {
            final BasicArrayList gdGameLayerRemoveList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>RemoveList;
            final int size = gdGameLayerRemoveList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer;
            for (int index = 0; index &lt; size; index++) {
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerRemoveList.get(index));
                this.gameGlobals.@tempGameLayerArray[19] = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer;
                this.processGD2(this.gameGlobals.@tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear();
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19190, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = gameLayerArray[0];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = gameLayerArray[44];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.@gdObject);
                //</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19190, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        public boolean processGD2(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = gameLayerArray[0];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = gameLayerArray[44];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_19190 + "GD2" + </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer, this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19190, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19190GDNode NODE_19190 = new GD19190GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition= 
    public class GD19592GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19592GDNode() {
            super(19592);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19592 = 'B: Action nodeId=N85128 - 19592 type=Show parameters=</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,,';

        //Montre - action - show gameLayer - not to be confused with a named UI Layer for that you need ShowLayer/HideLayer - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_19592, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList;
            final int size2 = gdGameLayerList.size();
            GDGameLayer gdGameLayer;
            for (int index2 = 0; index2 &lt; size2; index2++) {
                gdGameLayer = ((GDGameLayer) gdGameLayerList.get(index2));
                gdGameLayer.setVisible(true);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processIndexStats(index3);
            //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDObjectList;
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList;
            final GDGameLayer gdGameLayer = ((GDGameLayer) gdGameLayerList.get(index3));
            gdGameLayer.setVisible(true);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19592, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //List - //Object - found - //id=15610 for </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList;
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                if (</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.size() == 0) {
                    return false;
                }
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.get(0));
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer.@gdObject);
                </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer.setVisible(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19592, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19592GDNode NODE_19592 = new GD19592GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition= 
    public class GD19620GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19620GDNode() {
            super(19620);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19620 = 'B: Action nodeId=N85156 - 19620 type=Show parameters=</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>,,';

        //Montre - action - show gameLayer - not to be confused with a named UI Layer for that you need ShowLayer/HideLayer - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_19620, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList;
            final int size2 = gdGameLayerList.size();
            GDGameLayer gdGameLayer;
            for (int index2 = 0; index2 &lt; size2; index2++) {
                gdGameLayer = ((GDGameLayer) gdGameLayerList.get(index2));
                gdGameLayer.setVisible(true);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processIndexStats(index3);
            //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDObjectList;
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList;
            final GDGameLayer gdGameLayer = ((GDGameLayer) gdGameLayerList.get(index3));
            gdGameLayer.setVisible(true);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19620, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //List - //Object - found - //id=15789 for </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList;
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                if (</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.size() == 0) {
                    return false;
                }
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.get(0));
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.@gdObject);
                </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.setVisible(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19620, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19620GDNode NODE_19620 = new GD19620GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition= 
    public class GD19634GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19634GDNode() {
            super(19634);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19634 = 'B: Action nodeId=N85170 - 19634 type=SetNumberVariable parameters=</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text>,=,gameTickTimeDelayHelper.startTime,';

        //SetNumberVariable was //ModVarGlobal - //</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text>,=,gameTickTimeDelayHelper.startTime, - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //objectInParam=gameTickTimeDelayHelper
            this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text> = gameTickTimeDelayHelper.@startTime;
            //paramsMappedFromParents=
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19634, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //objectInParam=gameTickTimeDelayHelper
                this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text> = gameTickTimeDelayHelper.@startTime;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19634, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19634GDNode NODE_19634 = new GD19634GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3 
    public class GD19833GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19833GDNode() {
            super(19833);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19833 = 'B: Action nodeId=N85369 - 19833 type=Create parameters=,</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null) / 2) - 4,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(),,';

        //createActionProcess - //Create - </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> - GDObject - START - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_19833, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
            if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size() == 0) {
                return false;
            }
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(0));
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Height(0)))), this.globals.@BULLET_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null), 2)) - 4, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(), 6);
            //createGDObject - //Create - </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>);
            this.processEnd();
            //paramsMappedFromParents=
            return true;
        }

        private CollidableDestroyableDamageableLayer createdGameLayer = CollidableDestroyableDamageableLayer.getNullInstance();

        @Override
        public boolean processCreate() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_19833, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
            if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size() == 0) {
                return false;
            }
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(0));
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Height(0)))), this.globals.@BULLET_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null), 2)) - 4, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(), 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>);
            //paramsMappedFromParents=
            return true;
        }

        @Override
        public boolean processCreateWithGDObject(final GDObject gdObject) throws Exception {
            super.processCreateStats(gdObject);
            //this.globals.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectList.add(gdObject);
            final StringMaker stringBuilder = new StringMaker();
            //final int index = this.globals.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>CacheGDGameLayerList.size() &lt; 1) {
                if (this.gameGlobals.@creationIndex[9] == Integer.MAX_VALUE) {
                    this.gameGlobals.@creationIndex[9] = 0;
                }
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = this.resources.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerFactory.create(0, stringBuilder.append(this.globals.@BULLET_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(this.gameGlobals.@creationIndex[9]).toString(), gdObject, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                //Increment after use since Kotlin can not increment an array element inside an expression
                this.gameGlobals.@creationIndex[9] = this.gameGlobals.@creationIndex[9] + 1;
            } else {
                //stringBuilder.append("Cached: ");
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>CacheGDGameLayerList.removeAt(0));
                //</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.setInitialScale(scale, scale);
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.setGDObject(gdObject);
            }
            //Create - </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>=15489 - parent or sibling usage 1 + 8
            final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
            //Using param that is not from the first 2 GameLayers - set
            this.gameGlobals.@tempGameLayerArray[9] = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
            </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer);
            this.@createdGameLayer = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
            //this.logUtil.putF(ACTION_AS_STRING_19833 + stringBuilder.toString(), this, this.commonStrings.PROCESS);
            return false;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19833, this, this.commonStrings.PROCESS);
            return this.process();
        }

        //processCreateGD
        @Override
        public boolean processCreateGD(final GDGameLayer[] gameLayerArray) throws Exception {
            //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
            if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size() == 0) {
                return false;
            }
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(0));
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Height(0)))), this.globals.@BULLET_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null), 2)) - 4, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(), 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>);
            //paramsMappedFromParents=
            return false;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size() == 0) {
                    return false;
                }
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(0));
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
                //List - //Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
                //createActionProcess - //GDEventCreatedAssignGDObject
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Height(0)))), this.globals.@BULLET_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null), 2)) - 4, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(), 6);
                //createGDObject - //Create
                this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19833, this, this.@commonStrings.@PROCESS, e);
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

        @Override
        public void processEnd() throws Exception {
            super.processEndStats();
            //this.logUtil.putF(ACTION_AS_STRING_19833 + index, this, this.commonStrings.END);
            if (this.createdGameLayer !== CollidableDestroyableDamageableLayer.getNullInstance()) {
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = ((GDGameLayer) this.createdGameLayer);
                //updateGDObject - 3
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer);
            } else {
            }
        }

    }

    public final GD19833GDNode NODE_19833 = new GD19833GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=18 
    public class GD20010GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20010GDNode() {
            super(20010);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20010 = 'B: Action nodeId=N85546 - 20010 type=MettreX parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,+,180 * this.gdUtil.TimeDelta(),';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_20010, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                //final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = (GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.gdObject;
                final int size2 = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_20010 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_20010 + </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.@xP + 180 * this.gdUtil.TimeDelta());
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20010, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20010, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size() == 0) {
                    return false;
                }
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(0));
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_20010 + </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.@xP + 180 * this.gdUtil.TimeDelta());
                </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20010, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD20010GDNode NODE_20010 = new GD20010GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=19 
    public class GD20072GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20072GDNode() {
            super(20072);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20072 = 'B: Action nodeId=N85608 - 20072 type=Create parameters=,</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null) / 2) - 4,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(),,';

        //createActionProcess - //Create - </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> - GDObject - START - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_20072, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
            if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size() == 0) {
                return false;
            }
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(0));
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Height(0)))), this.globals.@BULLET_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null), 2)) - 4, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(), 6);
            //createGDObject - //Create - </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>);
            this.processEnd();
            //paramsMappedFromParents=
            return true;
        }

        private CollidableDestroyableDamageableLayer createdGameLayer = CollidableDestroyableDamageableLayer.getNullInstance();

        @Override
        public boolean processCreate() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_20072, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
            if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size() == 0) {
                return false;
            }
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(0));
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Height(0)))), this.globals.@BULLET_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null), 2)) - 4, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(), 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>);
            //paramsMappedFromParents=
            return true;
        }

        @Override
        public boolean processCreateWithGDObject(final GDObject gdObject) throws Exception {
            super.processCreateStats(gdObject);
            //this.globals.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectList.add(gdObject);
            final StringMaker stringBuilder = new StringMaker();
            //final int index = this.globals.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>CacheGDGameLayerList.size() &lt; 1) {
                if (this.gameGlobals.@creationIndex[9] == Integer.MAX_VALUE) {
                    this.gameGlobals.@creationIndex[9] = 0;
                }
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = this.resources.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerFactory.create(0, stringBuilder.append(this.globals.@BULLET_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(this.gameGlobals.@creationIndex[9]).toString(), gdObject, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                //Increment after use since Kotlin can not increment an array element inside an expression
                this.gameGlobals.@creationIndex[9] = this.gameGlobals.@creationIndex[9] + 1;
            } else {
                //stringBuilder.append("Cached: ");
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>CacheGDGameLayerList.removeAt(0));
                //</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.setInitialScale(scale, scale);
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.setGDObject(gdObject);
            }
            //Create - </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>=15489 - parent or sibling usage 1 + 8
            final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
            //Using param that is not from the first 2 GameLayers - set
            this.gameGlobals.@tempGameLayerArray[9] = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
            </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer);
            this.@createdGameLayer = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
            //this.logUtil.putF(ACTION_AS_STRING_20072 + stringBuilder.toString(), this, this.commonStrings.PROCESS);
            return false;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20072, this, this.commonStrings.PROCESS);
            return this.process();
        }

        //processCreateGD
        @Override
        public boolean processCreateGD(final GDGameLayer[] gameLayerArray) throws Exception {
            //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
            if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size() == 0) {
                return false;
            }
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(0));
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Height(0)))), this.globals.@BULLET_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null), 2)) - 4, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(), 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>);
            //paramsMappedFromParents=
            return false;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size() == 0) {
                    return false;
                }
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(0));
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
                //List - //Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
                //createActionProcess - //GDEventCreatedAssignGDObject
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>Height(0)))), this.globals.@BULLET_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null), 2)) - 4, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(), 6);
                //createGDObject - //Create
                this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20072, this, this.@commonStrings.@PROCESS, e);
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

        @Override
        public void processEnd() throws Exception {
            super.processEndStats();
            //this.logUtil.putF(ACTION_AS_STRING_20072 + index, this, this.commonStrings.END);
            if (this.createdGameLayer !== CollidableDestroyableDamageableLayer.getNullInstance()) {
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = ((GDGameLayer) this.createdGameLayer);
                //updateGDObject - 3
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer);
            } else {
            }
        }

    }

    public final GD20072GDNode NODE_20072 = new GD20072GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=19 
    public class GD20094GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20094GDNode() {
            super(20094);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20094 = 'B: Action nodeId=N85630 - 20094 type=PlaySoundOnChannel parameters=,laserretro_004.ogg,1,30,100,,';

        //PlaySoundOnChannel - was //PlaySoundCanal - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_20094, this, this.commonStrings.PROCESS);
            try {
                final Sound sound = GDLaserretro004Sound.getInstance();
                final PlayerComposite player = ((PlayerComposite) sound.getPlayerP());
                int leftVolume = 100;
                int rightVolume = 100;
                final int volume = 100;
                //this.logUtil.putF(ACTION_AS_STRING_20094 + volume, this, this.commonStrings.PROCESS);
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume(leftVolume, rightVolume);
                if (!this.gameGlobals.@channelSoundArray[1].contains(sound)) {
                    this.gameGlobals.@channelSoundArray[1].add(sound);
                }
                player.start();
            } catch (Exception e) {
                this.@logUtil.put(this.ACTION_AS_STRING_20094, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            //this.processStats();
            return this.process();
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20094, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_20094, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20094, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20094GDNode NODE_20094 = new GD20094GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition= 
    public class GD20182GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20182GDNode() {
            super(20182);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20182 = 'B: Action nodeId=N85718 - 20182 type=Delete parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,,';

        //Delete - action - </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> - //forExtension=
        @Override
        public boolean process() throws Exception {
            final int size3 = this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.size();
            for (int index3 = 0; index3 &lt; size3; index3++) {
                final BasicArrayList gdGameLayerRemoveList = (((BasicArrayList) this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerRemoveListOfList.get(index3)));
                final int size = gdGameLayerRemoveList.size();
                GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer;
                for (int index = 0; index &lt; size; index++) {
                    </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerRemoveList.get(index));
                    this.gameGlobals.@tempGameLayerArray[0] = </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer;
                    this.processGD2(this.gameGlobals.@tempGameLayerArray);
                }
                gdGameLayerRemoveList.clear();
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20182, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = gameLayerArray[25];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
                //</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>
                </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20182, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        public boolean processGD2(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = gameLayerArray[25];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_20182 + "GD2" + </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer, this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20182, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20182GDNode NODE_20182 = new GD20182GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition= 
    public class GD20214GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20214GDNode() {
            super(20214);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20214 = 'B: Action nodeId=N85750 - 20214 type=ModVarGlobal parameters=</xsl:text><xsl:value-of select="$symbolscoreLong"/><xsl:text>,+,10000 * this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>),';

        //SetNumberVariable was //ModVarGlobal - //</xsl:text><xsl:value-of select="$symbolscoreLong"/><xsl:text>,+,10000 * this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>), - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
            //Parent - ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> offset=0 readOffset=25
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = gameLayerArray[25];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
            //objectInParam=10000 * this
            this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolscoreLong"/><xsl:text> += (long) (10000 * this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>));
            //paramsMappedFromParents=
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20214, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = gameLayerArray[25];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
                //objectInParam=10000 * this
                this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolscoreLong"/><xsl:text> += (long) (10000 * this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>));
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20214, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20214GDNode NODE_20214 = new GD20214GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition= 
    public class GD20232GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20232GDNode() {
            super(20232);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20232 = 'B: Action nodeId=N85768 - 20232 type=PlaySoundOnChannel parameters=,retro_explosion_short_08.ogg,2,30,100,,';

        //PlaySoundOnChannel - was //PlaySoundCanal - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_20232, this, this.commonStrings.PROCESS);
            try {
                final Sound sound = GDRetroExplosionShort08Sound.getInstance();
                final PlayerComposite player = ((PlayerComposite) sound.getPlayerP());
                int leftVolume = 100;
                int rightVolume = 100;
                final int volume = 100;
                //this.logUtil.putF(ACTION_AS_STRING_20232 + volume, this, this.commonStrings.PROCESS);
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume(leftVolume, rightVolume);
                if (!this.gameGlobals.@channelSoundArray[2].contains(sound)) {
                    this.gameGlobals.@channelSoundArray[2].add(sound);
                }
                player.start();
            } catch (Exception e) {
                this.@logUtil.put(this.ACTION_AS_STRING_20232, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            //this.processStats();
            return this.process();
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20232, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_20232, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20232, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20232GDNode NODE_20232 = new GD20232GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=22 conditionEventPosition= 
    public class GD20282GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20282GDNode() {
            super(20282);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20282 = 'B: Action nodeId=N85818 - 20282 type=Delete parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,,';

        //Delete - action - </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> - //forExtension=
        @Override
        public boolean process() throws Exception {
            final BasicArrayList gdGameLayerRemoveList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>RemoveList;
            final int size = gdGameLayerRemoveList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
            for (int index = 0; index &lt; size; index++) {
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerRemoveList.get(index));
                this.gameGlobals.@tempGameLayerArray[9] = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
                this.processGD2(this.gameGlobals.@tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear();
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20282, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = gameLayerArray[41];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.@gdObject);
                //</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20282, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        public boolean processGD2(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = gameLayerArray[41];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_20282 + "GD2" + </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer, this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20282, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20282GDNode NODE_20282 = new GD20282GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=22 conditionEventPosition= 
    public class GD20310GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20310GDNode() {
            super(20310);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20310 = 'B: Action nodeId=N85846 - 20310 type=ModVarScene parameters=bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,-,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> -= 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20310, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20310, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = gameLayerArray[41];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=
                this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> -= 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20310, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20310GDNode NODE_20310 = new GD20310GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=23 conditionEventPosition= 
    public class GD20392GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20392GDNode() {
            super(20392);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20392 = 'B: Action nodeId=N85928 - 20392 type=Delete parameters=</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,';

        //Delete - action - </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> - //forExtension=
        @Override
        public boolean process() throws Exception {
            final BasicArrayList gdGameLayerRemoveList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>RemoveList;
            final int size = gdGameLayerRemoveList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer;
            for (int index = 0; index &lt; size; index++) {
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerRemoveList.get(index));
                this.gameGlobals.@tempGameLayerArray[19] = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer;
                this.processGD2(this.gameGlobals.@tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear();
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20392, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = gameLayerArray[44];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.@gdObject);
                //</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20392, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        public boolean processGD2(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = gameLayerArray[44];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_20392 + "GD2" + </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer, this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20392, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20392GDNode NODE_20392 = new GD20392GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=26 
    public class GD20580GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20580GDNode() {
            super(20580);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20580 = 'B: Action nodeId=N86116 - 20580 type=ModVarScene parameters=bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,-,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> -= 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20580, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20580, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = gameLayerArray[16];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=
                this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> -= 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20580, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20580GDNode NODE_20580 = new GD20580GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=27 conditionEventPosition= 
    public class GD20641GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20641GDNode() {
            super(20641);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20641 = 'B: Action nodeId=N86177 - 20641 type=Delete parameters=</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,';

        //Delete - action - </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> - //forExtension=
        @Override
        public boolean process() throws Exception {
            final BasicArrayList gdGameLayerRemoveList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>RemoveList;
            final int size = gdGameLayerRemoveList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer;
            for (int index = 0; index &lt; size; index++) {
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerRemoveList.get(index));
                this.gameGlobals.@tempGameLayerArray[19] = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer;
                this.processGD2(this.gameGlobals.@tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear();
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20641, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = gameLayerArray[16];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = gameLayerArray[44];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.@gdObject);
                //</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20641, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        public boolean processGD2(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = gameLayerArray[16];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = gameLayerArray[44];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_20641 + "GD2" + </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer, this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20641, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20641GDNode NODE_20641 = new GD20641GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=27 conditionEventPosition= 
    public class GD20673GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20673GDNode() {
            super(20673);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20673 = 'B: Action nodeId=N86209 - 20673 type=PlaySoundOnChannel parameters=,retro_explosion_short_10.ogg,2,30,100,,';

        //PlaySoundOnChannel - was //PlaySoundCanal - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_20673, this, this.commonStrings.PROCESS);
            try {
                final Sound sound = GDRetroExplosionShort10Sound.getInstance();
                final PlayerComposite player = ((PlayerComposite) sound.getPlayerP());
                int leftVolume = 100;
                int rightVolume = 100;
                final int volume = 100;
                //this.logUtil.putF(ACTION_AS_STRING_20673 + volume, this, this.commonStrings.PROCESS);
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume(leftVolume, rightVolume);
                if (!this.gameGlobals.@channelSoundArray[2].contains(sound)) {
                    this.gameGlobals.@channelSoundArray[2].add(sound);
                }
                player.start();
            } catch (Exception e) {
                this.@logUtil.put(this.ACTION_AS_STRING_20673, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            //this.processStats();
            return this.process();
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20673, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_20673, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20673, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20673GDNode NODE_20673 = new GD20673GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=30 conditionEventPosition= 
    public class GD20810GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20810GDNode() {
            super(20810);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20810 = 'B: Action nodeId=N86346 - 20810 type=MettreX parameters=UFO,+,90 * this.gdUtil.TimeDelta() * this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>),';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_20810, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=16071 for UFO offset=0 readOffset=0
                final BasicArrayList UFOGDGameLayerList = this.globals.@UFOGDGameLayerList;
                //paramsMappedFromParents=//UFO,
                final int size2 = UFOGDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_20810 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer UFOGDGameLayer;
                GD0GDObjectsFactory.UFO UFO;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    UFOGDGameLayer = ((GDGameLayer) UFOGDGameLayerList.get(index2));
                    UFO = ((GD0GDObjectsFactory.UFO) UFOGDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_20810 + UFO.toString(), this, this.commonStrings.PROCESS);
                    UFO.setX(UFO.@xP + 90 * this.gdUtil.TimeDelta() * this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>));
                    UFOGDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20810, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20810, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=16071 for UFO offset=0 readOffset=0
                final GDGameLayer UFOGDGameLayer = gameLayerArray[15];
                final GD0GDObjectsFactory.UFO UFO = ((GD0GDObjectsFactory.UFO) UFOGDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_20810 + UFO.toString(), this, this.commonStrings.PROCESS);
                UFO.setX(UFO.@xP + 90 * this.gdUtil.TimeDelta() * this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>));
                UFOGDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20810, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD20810GDNode NODE_20810 = new GD20810GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition= 
    public class GD20901GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20901GDNode() {
            super(20901);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20901 = 'B: Action nodeId=N86437 - 20901 type=Delete parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,,';

        //Delete - action - </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> - //forExtension=
        @Override
        public boolean process() throws Exception {
            final BasicArrayList gdGameLayerRemoveList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>RemoveList;
            final int size = gdGameLayerRemoveList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
            for (int index = 0; index &lt; size; index++) {
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerRemoveList.get(index));
                this.gameGlobals.@tempGameLayerArray[9] = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
                this.processGD2(this.gameGlobals.@tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear();
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20901, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=16071 for UFO offset=0 readOffset=0
                final GDGameLayer UFOGDGameLayer = gameLayerArray[15];
                final GD0GDObjectsFactory.UFO UFO = ((GD0GDObjectsFactory.UFO) UFOGDGameLayer.@gdObject);
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[34];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20901, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        public boolean processGD2(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=16071 for UFO offset=0 readOffset=0
                final GDGameLayer UFOGDGameLayer = gameLayerArray[15];
                final GD0GDObjectsFactory.UFO UFO = ((GD0GDObjectsFactory.UFO) UFOGDGameLayer.@gdObject);
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[34];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_20901 + "GD2" + </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer, this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20901, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20901GDNode NODE_20901 = new GD20901GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=33 conditionEventPosition= 
    public class GD21053GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD21053GDNode() {
            super(21053);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_21053 = 'B: Action nodeId=N86589 - 21053 type=SetNumberVariable parameters=</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>,-,50,';

        //SetNumberVariable was //ModVarGlobal - //</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>,-,50, - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //objectInParam=
            this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text> -= 50;
            //paramsMappedFromParents=
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_21053, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //objectInParam=
                this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text> -= 50;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_21053, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD21053GDNode NODE_21053 = new GD21053GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=35 conditionEventPosition= 
    public class GD21100GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD21100GDNode() {
            super(21100);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_21100 = 'B: Action nodeId=N86636 - 21100 type=TextObject::String parameters=</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>,=,this.gdUtil.LargeNumberToString(this.gdUtil.floor(this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symbolscoreLong"/><xsl:text>) / 1000)),';

        //TextObject::String - action - START - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Parameters - 2                            
            final int size = this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList.size();
            GDGameLayer gameLayer;
            for (int index = 0; index &lt; size; index++) {
                gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList.get(index));
                gameLayer.setText(this.gdUtil.LargeNumberToString(this.gdUtil.floor(this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolscoreLong"/><xsl:text>) / 1000)));
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_21100, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //List - //Object - found - //id=15965 for </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList;
            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
            if (</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList.size() == 0) {
                return false;
            }
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList.get(0));
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text> </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayer.@gdObject);
            </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayer.setText(this.gdUtil.LargeNumberToString(this.gdUtil.floor(this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolscoreLong"/><xsl:text>) / 1000)));
            //paramsMappedFromParents=
            return true;
        }

        //TextObject::String - action - END
        @Override
        public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
            final GDObject gdObject = gameLayer.@gdObject;
            this.processGDObject(gdObject, x, y);
        }

        @Override
        public void processGDObject(final GDObject gdObject, final int x, final int y) {
            throw new RuntimeException();
        }

    }

    public final GD21100GDNode NODE_21100 = new GD21100GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=38 conditionEventPosition= 
    public class GD21224GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD21224GDNode() {
            super(21224);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_21224 = 'B: Action nodeId=N86760 - 21224 type=Scene parameters=,</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>,,';

        //Scene - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
            try {
                //TWB - maybe exclude logic when not from parent input
                final boolean inputOnNewScene = this.gameGlobalsFactory.@newDisplaybleTime &gt; this.gameTickTimeDelayHelper.@startTime - 250;
                //this.logUtil.putF("gameGlobalsFactory.newDisplaybleTime &amp;gt; gameTickTimeDelayHelper.startTime - 250: " + gameGlobalsFactory.newDisplaybleTime + " &amp;gt; " + (gameTickTimeDelayHelper.startTime - 250), this, this.commonStrings.PROCESS);
                if (this.gameGlobalsFactory.@newCanvas) {
                    this.@logUtil.putF(this.gdStrings.@CANVAS_NEW + this.ACTION_AS_STRING_21224, this, this.@commonStrings.@PROCESS);
                } else if (inputOnNewScene) {
                    this.@logUtil.putF(this.gdStrings.@SCENE_NEW + this.ACTION_AS_STRING_21224, this, this.@commonStrings.@PROCESS);
                } else {
                    this.@logUtil.putF(this.ACTION_AS_STRING_21224, this, this.@commonStrings.@PROCESS);
                    PathFindingThreadPool.getInstance().clear();
                    final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                    final MyCanvas abCanvas = ((MyCanvas) abToGBUtil.@abCanvas);
                    abCanvas.getCustomCommandListener().commandAction(GDGameCommandFactory.getInstance().@TITLE_GD_LAYOUT, ProgressCanvasFactory.getInstance());
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_21224, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_21224, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_21224, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_21224, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD21224GDNode NODE_21224 = new GD21224GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=40 conditionEventPosition= 
    public class GD21272GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD21272GDNode() {
            super(21272);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_21272 = 'B: Action nodeId=N86808 - 21272 type=TextObject::String parameters=</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,=,this.gdUtil.VariableString(this.globals.enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>),';

        //TextObject::String - action - START - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Parameters - 2                            
            final int size = this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList.size();
            GDGameLayer gameLayer;
            for (int index = 0; index &lt; size; index++) {
                gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList.get(index));
                gameLayer.setText(this.gdUtil.VariableString(this.globals.@enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>));
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_21272, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //List - //Object - found - //id=16301 for </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList;
            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
            if (</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList.size() == 0) {
                return false;
            }
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList.get(0));
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayer.@gdObject);
            </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayer.setText(this.gdUtil.VariableString(this.globals.@enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>));
            //paramsMappedFromParents=
            return true;
        }

        //TextObject::String - action - END
        @Override
        public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
            final GDObject gdObject = gameLayer.@gdObject;
            this.processGDObject(gdObject, x, y);
        }

        @Override
        public void processGDObject(final GDObject gdObject, final int x, final int y) {
            throw new RuntimeException();
        }

    }

    public final GD21272GDNode NODE_21272 = new GD21272GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=40 conditionEventPosition= 
    public class GD21290GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD21290GDNode() {
            super(21290);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_21290 = 'B: Action nodeId=N86826 - 21290 type=TextObject::String parameters=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM,=,this.gdUtil.VariableString(this.globals.bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>),';

        //TextObject::String - action - START - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Parameters - 2                            
            final int size = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList.size();
            GDGameLayer gameLayer;
            for (int index = 0; index &lt; size; index++) {
                gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList.get(index));
                gameLayer.setText(this.gdUtil.VariableString(this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>));
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_21290, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //List - //Object - found - //id=16407 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList;
            //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM List was 0 so returning", this, this.commonStrings.PROCESS); 
            if (</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList.size() == 0) {
                return false;
            }
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList.get(0));
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayer.@gdObject);
            </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayer.setText(this.gdUtil.VariableString(this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>));
            //paramsMappedFromParents=
            return true;
        }

        //TextObject::String - action - END
        @Override
        public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
            final GDObject gdObject = gameLayer.@gdObject;
            this.processGDObject(gdObject, x, y);
        }

        @Override
        public void processGDObject(final GDObject gdObject, final int x, final int y) {
            throw new RuntimeException();
        }

    }

    public final GD21290GDNode NODE_21290 = new GD21290GDNode();

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 0 and $partition = 1"><xsl:text>//objectsGroupsAsString=,</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas.node.action;

import javax.microedition.lcdui.Canvas;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.TsUtil;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.ABToGBUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGDResources;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory;
import org.allbinary.game.canvas.GDGlobalsGDResources;
import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.GDGameCommandFactory;
import org.allbinary.game.GameInfo;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.physics.velocity.DragVelocityBehavior;
import org.allbinary.game.physics.velocity.NoDragVelocityBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.game.score.BasicHighScoresFactory;
import org.allbinary.game.score.HighScore;
import org.allbinary.game.score.HighScoreNamePersistanceSingleton;
import org.allbinary.game.score.HighScores;
import org.allbinary.game.score.HighScoresHelper</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>;
import org.allbinary.game.score.HighScoresResultsListener;
import org.allbinary.game.score.displayable.HighScoreUtil;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.command.MyCommandsFactory;
import org.allbinary.input.event.VirtualKeyboardEventHandler;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.media.audio.Sound;
import org.allbinary.math.NoDecimalTrigTable;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.thread.SecondaryThreadPool;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layer.behavior.PathFindingBehavior;
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GD0SpecialAnimationExternalLayoutGDNodes;
import org.allbinary.game.canvas.GD0SpecialAnimationExternalLayoutGDNodes;
import org.allbinary.game.canvas.GD0SpecialAnimationExternalLayoutGDNodes;
import org.allbinary.game.gd.resource.GD</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Laserretro003Sound;
import org.allbinary.game.gd.resource.GDLowrandomSound;
import org.allbinary.game.gd.resource.GDLaserretro004Sound;
import org.allbinary.game.gd.resource.GDLaserretro004Sound;
import org.allbinary.game.gd.resource.GDRetroExplosionShort08Sound;
import org.allbinary.game.gd.resource.GDRetroExplosionShort07Sound;
import org.allbinary.game.gd.resource.GDRetroExplosionShort10Sound;
import org.allbinary.game.gd.resource.GDRetroExplosionShort10Sound;
import org.allbinary.game.gd.resource.GDTwotone2Sound;
import org.allbinary.game.gd.resource.GDRetroExplosionShort08Sound;

//LayoutAction name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0Action1GDNodes {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0Action1GDNodes getInstance() {
        if (GD0Action1GDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0Action1GDNodes.instance = new GD0Action1GDNodes();
        }
        return ((GD0Action1GDNodes) GD0Action1GDNodes.instance);
    }

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final String EMPTY_STRING = this.stringUtil.@EMPTY_STRING;

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDStrings gdStrings = GDStrings.getInstance();

    private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

    private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

    private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

    private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

    private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

    private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

    //scaleProperty
    private final float scale = GD0LayoutUtil.getInstance().@scale;

    private final float halfScale = ((float) ((((float) this.scale)) / 2));

    //same as AndroidUtil.isAndroid ? scale : scale / 2.0f;
    private final float scaleTouchButtons = 1;

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
    public class GD17158GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17158GDNode() {
            super(17158);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17158 = 'B: Action nodeId=N82694 - 17158 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text>,=,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text> = 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17158, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17158, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text> = 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17158, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD17158GDNode NODE_17158 = new GD17158GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
    public class GD17176GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17176GDNode() {
            super(17176);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17176 = 'B: Action nodeId=N82712 - 17176 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text>,=,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text> = 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17176, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17176, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symbolenemyRow"/><xsl:text> = 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17176, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD17176GDNode NODE_17176 = new GD17176GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
    public class GD17248GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17248GDNode() {
            super(17248);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17248 = 'B: Action nodeId=N82784 - 17248 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>,=,0,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text> = 0;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17248, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17248, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text> = 0;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17248, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD17248GDNode NODE_17248 = new GD17248GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
    public class GD17266GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17266GDNode() {
            super(17266);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17266 = 'B: Action nodeId=N82802 - 17266 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>,=,600,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> = 600;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17266, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17266, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> = 600;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17266, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD17266GDNode NODE_17266 = new GD17266GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
    public class GD17338GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17338GDNode() {
            super(17338);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17338 = 'B: Action nodeId=N82874 - 17338 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolbombFrequency"/><xsl:text>,=,2,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolbombFrequency"/><xsl:text> = 2;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17338, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17338, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symbolbombFrequency"/><xsl:text> = 2;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17338, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD17338GDNode NODE_17338 = new GD17338GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=2 
    public class GD17439GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17439GDNode() {
            super(17439);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17439 = 'B: Action nodeId=N82975 - 17439 type=SetY parameters=</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,=,this.gdUtil.SceneWindowHeight() - </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>.Height(null),';

        //SetY - was //MettreY - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_17439, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=15610 for </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_17439 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_17439 + </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>.setY(this.gdUtil.SceneWindowHeight() - </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>.Height(null));
                    </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17439, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17439, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15610 for </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer = gameLayerArray[10];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_17439 + </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>.setY(this.gdUtil.SceneWindowHeight() - </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>.Height(null));
                </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17439, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setY(y);
        }

    }

    public final GD17439GDNode NODE_17439 = new GD17439GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=4 conditionEventPosition=2 
    public class GD17466GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17466GDNode() {
            super(17466);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17466 = 'B: Action nodeId=N83002 - 17466 type=SetX parameters=</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>,=,</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>.Width(null),';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_17466, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=15680 for </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_17466 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_17466 + </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>.Width(null));
                    </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17466, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17466, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15680 for </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer = gameLayerArray[11];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_17466 + </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>.Width(null));
                </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17466, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD17466GDNode NODE_17466 = new GD17466GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=5 conditionEventPosition=2 
    public class GD17529GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17529GDNode() {
            super(17529);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17529 = 'B: Action nodeId=N83065 - 17529 type=SetY parameters=</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>,=,this.gdUtil.SceneWindowHeight() - </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.Height(null),';

        //SetY - was //MettreY - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_17529, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=15789 for </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_17529 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_17529 + </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.setY(this.gdUtil.SceneWindowHeight() - </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.Height(null));
                    </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17529, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17529, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15789 for </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer = gameLayerArray[12];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_17529 + </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.setY(this.gdUtil.SceneWindowHeight() - </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.Height(null));
                </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17529, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setY(y);
        }

    }

    public final GD17529GDNode NODE_17529 = new GD17529GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=6 conditionEventPosition=2 
    public class GD17556GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17556GDNode() {
            super(17556);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17556 = 'B: Action nodeId=N83092 - 17556 type=SetX parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,=,(this.gdUtil.SceneWindowWidth() / 2) - (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null) / 2),';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_17556, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_17556 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_17556 + </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.setX((Math.divideExact(this.gdUtil.SceneWindowWidth(), 2)) - (Math.divideExact(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null), 2)));
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17556, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17556, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = gameLayerArray[7];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_17556 + </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.setX((Math.divideExact(this.gdUtil.SceneWindowWidth(), 2)) - (Math.divideExact(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null), 2)));
                </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17556, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD17556GDNode NODE_17556 = new GD17556GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=10 conditionEventPosition=2 
    public class GD17699GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17699GDNode() {
            super(17699);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17699 = 'B: Action nodeId=N83235 - 17699 type=BuiltinExternalLayouts::CreateObjectsFromExternalLayout parameters=,Portrait</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>s,0,0,1,';

        //BuiltinExternalLayouts::CreateObjectsFromExternalLayout
        @Override
        public boolean process() throws Exception {
            super.processStats();
            final GD0SpecialAnimationExternalLayoutGDNodes gdLayoutGDNodes = GD0SpecialAnimationExternalLayoutGDNodes.getInstance();
            final String LAYOUT = 'Portrait</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>s';
            final int size = gdLayoutGDNodes.@layoutNameList.size();
            String key;
            int index = 0;
            while (index &lt; size) {
                key = ((String) gdLayoutGDNodes.@layoutNameList.get(index));
                //stringMaker.append(key);
                if (this.tsUtil.compareTo(key, LAYOUT) == 0) {
                    break;
                }
                index++;
            }
            //logUtil.putF(ACTION_AS_STRING_17699 + LAYOUT, this, commonStrings.PROCESS);
            final GDNode layoutGDNode = ((GDNode) gdLayoutGDNodes.@layoutGDNodeList.get(index));
            //externalLinkLayoutGDNode - process
            layoutGDNode.process();
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(ACTION_AS_STRING_17699, this, commonStrings.PROCESS);
            return this.process();
        }

    }

    public final GD17699GDNode NODE_17699 = new GD17699GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=10 
    public class GD17727GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17727GDNode() {
            super(17727);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17727 = 'B: Action nodeId=N83263 - 17727 type=ResizableCapability::ResizableBehavior::SetSize parameters=</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>,Resizable,this.gdUtil.SceneWindowWidth() + 30,this.gdUtil.SceneWindowHeight() + 30,';

        //ResizableCapability::ResizableBehavior::SetSize - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //this.logUtil.putF(ACTION_AS_STRING_17727, this, this.commonStrings.PROCESS);
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList;
                final int size = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.size();
                GDGameLayer </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>;
                for (int index = 0; index &lt; size; index++) {
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.get(index));
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.@gdObject);
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.updateSize(this.gdUtil.SceneWindowWidth() + 30, ((int) this.gdUtil.SceneWindowHeight()) + 30);
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateSize();
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.setScalable();
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17727, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            super.processStats();
            try {
                //this.logUtil.putF(ACTION_AS_STRING_AT_17727 + index, this, this.commonStrings.PROCESS);
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList;
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.get(index));
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.@gdObject);
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.updateSize(this.gdUtil.SceneWindowWidth() + 30, ((int) this.gdUtil.SceneWindowHeight()) + 30);
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateSize();
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.setScalable();
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17727, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17727, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15419 for </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer = gameLayerArray[8];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>,
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.updateSize(this.gdUtil.SceneWindowWidth() + 30, ((int) this.gdUtil.SceneWindowHeight()) + 30);
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateSize();
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.setScalable();
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17727, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD17727GDNode NODE_17727 = new GD17727GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=10 
    public class GD17748GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17748GDNode() {
            super(17748);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17748 = 'B: Action nodeId=N83284 - 17748 type=ScalableCapability::ScalableBehavior::SetValue parameters=</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>,Scale,=,58 / 100,';

        //ScalableCapability::ScalableBehavior::SetValue - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //this.logUtil.putF(ACTION_AS_STRING_17748, this, this.commonStrings.PROCESS);
                final int size = this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.size();
                GDGameLayer </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer;
                GDObject </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>;
                for (int index = 0; index &lt; size; index++) {
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.get(index));
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.@gdObject;
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.@scaleX = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.@scaleY = ((float) (Math.divideExact(58, 100)));
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.setScalable();
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17748, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            super.processStats();
            try {
                //this.logUtil.putF(ACTION_AS_STRING_AT_17748 + index, this, this.commonStrings.PROCESS);
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.get(index));
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.@gdObject);
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.@scaleX = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.@scaleY = ((float) (Math.divideExact(58, 100)));
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.setScalable();
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17748, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17748, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15419 for </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer = gameLayerArray[8];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.@gdObject);
                //</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.gdObject;
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.@scaleX = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.@scaleY = ((float) (Math.divideExact(58, 100)));
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.setScalable();
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17748, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD17748GDNode NODE_17748 = new GD17748GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=10 
    public class GD17778GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17778GDNode() {
            super(17778);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17778 = 'B: Action nodeId=N83314 - 17778 type=SetY parameters=</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,=,(</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.Y() - 362 - 156 - 444) + this.gdUtil.SceneWindowHeight(),';

        //SetY - was //MettreY - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_17778, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_17778 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_17778 + </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.setY((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.Y() - 362 - 156 - 444) + this.gdUtil.SceneWindowHeight());
                    </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17778, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17778, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = gameLayerArray[19];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_17778 + </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.setY((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.Y() - 362 - 156 - 444) + this.gdUtil.SceneWindowHeight());
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17778, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setY(y);
        }

    }

    public final GD17778GDNode NODE_17778 = new GD17778GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=12 conditionEventPosition=2 
    public class GD17836GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17836GDNode() {
            super(17836);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17836 = 'B: Action nodeId=N83372 - 17836 type=BuiltinExternalLayouts::CreateObjectsFromExternalLayout parameters=,Landscape</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>s,0,0,1,';

        //BuiltinExternalLayouts::CreateObjectsFromExternalLayout
        @Override
        public boolean process() throws Exception {
            super.processStats();
            final GD0SpecialAnimationExternalLayoutGDNodes gdLayoutGDNodes = GD0SpecialAnimationExternalLayoutGDNodes.getInstance();
            final String LAYOUT = 'Landscape</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>s';
            final int size = gdLayoutGDNodes.@layoutNameList.size();
            String key;
            int index = 0;
            while (index &lt; size) {
                key = ((String) gdLayoutGDNodes.@layoutNameList.get(index));
                //stringMaker.append(key);
                if (this.tsUtil.compareTo(key, LAYOUT) == 0) {
                    break;
                }
                index++;
            }
            //logUtil.putF(ACTION_AS_STRING_17836 + LAYOUT, this, commonStrings.PROCESS);
            final GDNode layoutGDNode = ((GDNode) gdLayoutGDNodes.@layoutGDNodeList.get(index));
            //externalLinkLayoutGDNode - process
            layoutGDNode.process();
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(ACTION_AS_STRING_17836, this, commonStrings.PROCESS);
            return this.process();
        }

    }

    public final GD17836GDNode NODE_17836 = new GD17836GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=12 
    public class GD17885GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17885GDNode() {
            super(17885);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17885 = 'B: Action nodeId=N83421 - 17885 type=ScalableCapability::ScalableBehavior::SetValue parameters=</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>,Scale,=,116 / 100,';

        //ScalableCapability::ScalableBehavior::SetValue - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //this.logUtil.putF(ACTION_AS_STRING_17885, this, this.commonStrings.PROCESS);
                final int size = this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.size();
                GDGameLayer </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer;
                GDObject </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>;
                for (int index = 0; index &lt; size; index++) {
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.get(index));
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.@gdObject;
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.@scaleX = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.@scaleY = ((float) (Math.divideExact(116, 100)));
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.setScalable();
                    </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17885, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            super.processStats();
            try {
                //this.logUtil.putF(ACTION_AS_STRING_AT_17885 + index, this, this.commonStrings.PROCESS);
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.get(index));
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.@gdObject);
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.@scaleX = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.@scaleY = ((float) (Math.divideExact(116, 100)));
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.setScalable();
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17885, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17885, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15419 for </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer = gameLayerArray[8];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.@gdObject);
                //</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.gdObject;
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.@scaleX = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.@scaleY = ((float) (Math.divideExact(116, 100)));
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.setScalable();
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17885, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD17885GDNode NODE_17885 = new GD17885GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=12 
    public class GD17915GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD17915GDNode() {
            super(17915);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_17915 = 'B: Action nodeId=N83451 - 17915 type=SetY parameters=</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,=,(</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.Y() - 362 - 156 - 30) + this.gdUtil.SceneWindowHeight(),';

        //SetY - was //MettreY - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_17915, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_17915 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_17915 + </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.setY((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.Y() - 362 - 156 - 30) + this.gdUtil.SceneWindowHeight());
                    </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17915, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_17915, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = gameLayerArray[19];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_17915 + </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.setY((</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.Y() - 362 - 156 - 30) + this.gdUtil.SceneWindowHeight());
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_17915, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setY(y);
        }

    }

    public final GD17915GDNode NODE_17915 = new GD17915GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
    public class GD18005GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18005GDNode() {
            super(18005);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18005 = 'B: Action nodeId=N83541 - 18005 type=Create parameters=,</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>,this.gdUtil.Variable(this.globals.invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64,24,,';

        //createActionProcess - //Create - </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> - GDObject - START - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18005, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //List - //Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>Height(0)))), this.globals.@INVADER1_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, this.gdUtil.Variable(this.globals.@invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64, 24, 6);
            //createGDObject - //Create - </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>);
            this.processEnd();
            //paramsMappedFromParents=
            return true;
        }

        private CollidableDestroyableDamageableLayer createdGameLayer = CollidableDestroyableDamageableLayer.getNullInstance();

        @Override
        public boolean processCreate() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18005, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //List - //Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>Height(0)))), this.globals.@INVADER1_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, this.gdUtil.Variable(this.globals.@invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64, 24, 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>);
            //paramsMappedFromParents=
            return true;
        }

        @Override
        public boolean processCreateWithGDObject(final GDObject gdObject) throws Exception {
            super.processCreateStats(gdObject);
            //this.globals.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDObjectList.add(gdObject);
            final StringMaker stringBuilder = new StringMaker();
            //final int index = this.globals.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer;
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>CacheGDGameLayerList.size() &lt; 1) {
                if (this.gameGlobals.@creationIndex[4] == Integer.MAX_VALUE) {
                    this.gameGlobals.@creationIndex[4] = 0;
                }
                </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = this.resources.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerFactory.create(0, stringBuilder.append(this.globals.@INVADER1_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(this.gameGlobals.@creationIndex[4]).toString(), gdObject, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                //Increment after use since Kotlin can not increment an array element inside an expression
                this.gameGlobals.@creationIndex[4] = this.gameGlobals.@creationIndex[4] + 1;
            } else {
                //stringBuilder.append("Cached: ");
                </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>CacheGDGameLayerList.removeAt(0));
                //</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.setInitialScale(scale, scale);
                </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.setGDObject(gdObject);
            }
            //Create - </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>=14981 - parent or sibling usage 1 + 3
            final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
            //Using param that is not from the first 2 GameLayers - set
            this.gameGlobals.@tempGameLayerArray[4] = </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer;
            </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer);
            this.@createdGameLayer = </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer;
            //this.logUtil.putF(ACTION_AS_STRING_18005 + stringBuilder.toString(), this, this.commonStrings.PROCESS);
            return false;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18005, this, this.commonStrings.PROCESS);
            return this.process();
        }

        //processCreateGD
        @Override
        public boolean processCreateGD(final GDGameLayer[] gameLayerArray) throws Exception {
            //List - //Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>Height(0)))), this.globals.@INVADER1_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, this.gdUtil.Variable(this.globals.@invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64, 24, 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>);
            //paramsMappedFromParents=
            return false;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //List - //Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList;
                //createActionProcess - //GDEventCreatedAssignGDObject
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>Height(0)))), this.globals.@INVADER1_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, this.gdUtil.Variable(this.globals.@invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64, 24, 6);
                //createGDObject - //Create
                this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18005, this, this.@commonStrings.@PROCESS, e);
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

        @Override
        public void processEnd() throws Exception {
            super.processEndStats();
            //this.logUtil.putF(ACTION_AS_STRING_18005 + index, this, this.commonStrings.END);
            if (this.createdGameLayer !== CollidableDestroyableDamageableLayer.getNullInstance()) {
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = ((GDGameLayer) this.createdGameLayer);
                //updateGDObject - 3
                </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer);
            } else {
            }
        }

    }

    public final GD18005GDNode NODE_18005 = new GD18005GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
    public class GD18027GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18027GDNode() {
            super(18027);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18027 = 'B: Action nodeId=N83563 - 18027 type=ModVarScene parameters=invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,+,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> += 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18027, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18027, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> += 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18027, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18027GDNode NODE_18027 = new GD18027GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
    public class GD18045GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18045GDNode() {
            super(18045);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18045 = 'B: Action nodeId=N83581 - 18045 type=Create parameters=,</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>,this.gdUtil.Variable(this.globals.invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64,88,,';

        //createActionProcess - //Create - </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> - GDObject - START - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18045, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //Sibling - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>Height(0)))), this.globals.@INVADER2_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, this.gdUtil.Variable(this.globals.@invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64, 88, 6);
            //createGDObject - //Create - </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>);
            this.processEnd();
            //paramsMappedFromParents=
            return true;
        }

        private CollidableDestroyableDamageableLayer createdGameLayer = CollidableDestroyableDamageableLayer.getNullInstance();

        @Override
        public boolean processCreate() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18045, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //Sibling - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>Height(0)))), this.globals.@INVADER2_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, this.gdUtil.Variable(this.globals.@invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64, 88, 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>);
            //paramsMappedFromParents=
            return true;
        }

        @Override
        public boolean processCreateWithGDObject(final GDObject gdObject) throws Exception {
            super.processCreateStats(gdObject);
            //this.globals.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDObjectList.add(gdObject);
            final StringMaker stringBuilder = new StringMaker();
            //final int index = this.globals.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer;
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>CacheGDGameLayerList.size() &lt; 1) {
                if (this.gameGlobals.@creationIndex[5] == Integer.MAX_VALUE) {
                    this.gameGlobals.@creationIndex[5] = 0;
                }
                </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = this.resources.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerFactory.create(0, stringBuilder.append(this.globals.@INVADER2_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(this.gameGlobals.@creationIndex[5]).toString(), gdObject, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                //Increment after use since Kotlin can not increment an array element inside an expression
                this.gameGlobals.@creationIndex[5] = this.gameGlobals.@creationIndex[5] + 1;
            } else {
                //stringBuilder.append("Cached: ");
                </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>CacheGDGameLayerList.removeAt(0));
                //</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.setInitialScale(scale, scale);
                </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.setGDObject(gdObject);
            }
            //Create - </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>=15091 - parent or sibling usage 1 + 4
            final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
            //Using param that is not from the first 2 GameLayers - set
            this.gameGlobals.@tempGameLayerArray[5] = </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer;
            </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer);
            this.@createdGameLayer = </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer;
            //this.logUtil.putF(ACTION_AS_STRING_18045 + stringBuilder.toString(), this, this.commonStrings.PROCESS);
            return false;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18045, this, this.commonStrings.PROCESS);
            return this.process();
        }

        //processCreateGD
        @Override
        public boolean processCreateGD(final GDGameLayer[] gameLayerArray) throws Exception {
            //Sibling - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>Height(0)))), this.globals.@INVADER2_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, this.gdUtil.Variable(this.globals.@invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64, 88, 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>);
            //paramsMappedFromParents=
            return false;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Sibling - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
                //List - //Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList;
                //createActionProcess - //GDEventCreatedAssignGDObject
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>Height(0)))), this.globals.@INVADER2_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, this.gdUtil.Variable(this.globals.@invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64, 88, 6);
                //createGDObject - //Create
                this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18045, this, this.@commonStrings.@PROCESS, e);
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

        @Override
        public void processEnd() throws Exception {
            super.processEndStats();
            //this.logUtil.putF(ACTION_AS_STRING_18045 + index, this, this.commonStrings.END);
            if (this.createdGameLayer !== CollidableDestroyableDamageableLayer.getNullInstance()) {
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = ((GDGameLayer) this.createdGameLayer);
                //updateGDObject - 3
                </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer);
            } else {
            }
        }

    }

    public final GD18045GDNode NODE_18045 = new GD18045GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
    public class GD18067GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18067GDNode() {
            super(18067);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18067 = 'B: Action nodeId=N83603 - 18067 type=ModVarScene parameters=invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,+,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> += 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18067, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18067, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> += 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18067, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18067GDNode NODE_18067 = new GD18067GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
    public class GD18085GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18085GDNode() {
            super(18085);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18085 = 'B: Action nodeId=N83621 - 18085 type=Create parameters=,</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>,this.gdUtil.Variable(this.globals.invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64,152,,';

        //createActionProcess - //Create - </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> - GDObject - START - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18085, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //Sibling - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
            //Sibling - Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> offset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = gameLayerArray[5];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=15200 for </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>Height(0)))), this.globals.@INVADER3_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, this.gdUtil.Variable(this.globals.@invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64, 152, 6);
            //createGDObject - //Create - </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>);
            this.processEnd();
            //paramsMappedFromParents=
            return true;
        }

        private CollidableDestroyableDamageableLayer createdGameLayer = CollidableDestroyableDamageableLayer.getNullInstance();

        @Override
        public boolean processCreate() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18085, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //Sibling - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
            //Sibling - Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> offset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = gameLayerArray[5];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=15200 for </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>Height(0)))), this.globals.@INVADER3_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, this.gdUtil.Variable(this.globals.@invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64, 152, 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>);
            //paramsMappedFromParents=
            return true;
        }

        @Override
        public boolean processCreateWithGDObject(final GDObject gdObject) throws Exception {
            super.processCreateStats(gdObject);
            //this.globals.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDObjectList.add(gdObject);
            final StringMaker stringBuilder = new StringMaker();
            //final int index = this.globals.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer;
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>CacheGDGameLayerList.size() &lt; 1) {
                if (this.gameGlobals.@creationIndex[6] == Integer.MAX_VALUE) {
                    this.gameGlobals.@creationIndex[6] = 0;
                }
                </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer = this.resources.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerFactory.create(0, stringBuilder.append(this.globals.@INVADER3_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(this.gameGlobals.@creationIndex[6]).toString(), gdObject, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                //Increment after use since Kotlin can not increment an array element inside an expression
                this.gameGlobals.@creationIndex[6] = this.gameGlobals.@creationIndex[6] + 1;
            } else {
                //stringBuilder.append("Cached: ");
                </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>CacheGDGameLayerList.removeAt(0));
                //</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.setInitialScale(scale, scale);
                </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.setGDObject(gdObject);
            }
            //Create - </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>=15200 - parent or sibling usage 1 + 5
            final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
            //Using param that is not from the first 2 GameLayers - set
            this.gameGlobals.@tempGameLayerArray[6] = </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer;
            </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer);
            this.@createdGameLayer = </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer;
            //this.logUtil.putF(ACTION_AS_STRING_18085 + stringBuilder.toString(), this, this.commonStrings.PROCESS);
            return false;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18085, this, this.commonStrings.PROCESS);
            return this.process();
        }

        //processCreateGD
        @Override
        public boolean processCreateGD(final GDGameLayer[] gameLayerArray) throws Exception {
            //Sibling - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
            //Sibling - Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> offset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = gameLayerArray[5];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=15200 for </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>Height(0)))), this.globals.@INVADER3_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, this.gdUtil.Variable(this.globals.@invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64, 152, 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>);
            //paramsMappedFromParents=
            return false;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Sibling - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
                //Sibling - Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> offset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = gameLayerArray[5];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.@gdObject);
                //List - //Object - found - //id=15200 for </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList;
                //createActionProcess - //GDEventCreatedAssignGDObject
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>Height(0)))), this.globals.@INVADER3_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, this.gdUtil.Variable(this.globals.@invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64, 152, 6);
                //createGDObject - //Create
                this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18085, this, this.@commonStrings.@PROCESS, e);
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

        @Override
        public void processEnd() throws Exception {
            super.processEndStats();
            //this.logUtil.putF(ACTION_AS_STRING_18085 + index, this, this.commonStrings.END);
            if (this.createdGameLayer !== CollidableDestroyableDamageableLayer.getNullInstance()) {
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer = ((GDGameLayer) this.createdGameLayer);
                //updateGDObject - 3
                </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer);
            } else {
            }
        }

    }

    public final GD18085GDNode NODE_18085 = new GD18085GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
    public class GD18107GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18107GDNode() {
            super(18107);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18107 = 'B: Action nodeId=N83643 - 18107 type=ModVarScene parameters=invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,+,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> += 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18107, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18107, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> += 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18107, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18107GDNode NODE_18107 = new GD18107GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=14 conditionEventPosition=2 
    public class GD18168GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18168GDNode() {
            super(18168);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18168 = 'B: Action nodeId=N83704 - 18168 type=ModVarGlobalTxt parameters=</xsl:text><xsl:value-of select="$symbolplayer_turnleft_key"/><xsl:text>,=,a,';

        //GDStringLiteral - BuiltinCommonInstructions::CompareStrings
        private final String __A = 'a';

        //ModVarGlobalTxt - //</xsl:text><xsl:value-of select="$symbolplayer_turnleft_key"/><xsl:text>,=,"a", - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //objectInParam=
            this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolplayer_turnleft_key"/><xsl:text> = this.__A;
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18168, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //objectInParam=
                this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolplayer_turnleft_key"/><xsl:text> = 'a';
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18168, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18168GDNode NODE_18168 = new GD18168GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=6 conditionEventPosition= 
    public class GD18338GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18338GDNode() {
            super(18338);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18338 = 'B: Action nodeId=N83874 - 18338 type=Hide parameters=</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,';

        //Cache - action - Release to cache to hide - hide gameLayer - not to be confused with a named UI Layer for that you need ShowLayer/HideLayer - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18338, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList;
            final int size2 = gdGameLayerList.size();
            GDGameLayer gdGameLayer;
            for (int index2 = 0; index2 &lt; size2; index2++) {
                gdGameLayer = ((GDGameLayer) gdGameLayerList.get(index2));
                gdGameLayer.setVisible(false);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processIndexStats(index3);
            //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDObjectList;
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList;
            final GDGameLayer gdGameLayer = ((GDGameLayer) gdGameLayerList.get(index3));
            gdGameLayer.setVisible(false);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18338, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //List - //Object - found - //id=15610 for </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList;
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                if (</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.size() == 0) {
                    return false;
                }
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.get(0));
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer.@gdObject);
                </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer.setVisible(false);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18338, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18338GDNode NODE_18338 = new GD18338GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=7 
    public class GD18438GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18438GDNode() {
            super(18438);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18438 = 'B: Action nodeId=N83974 - 18438 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text>,=,this.gdUtil.Random(30),';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text> = this.gdUtil.Random(30);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18438, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18438, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symbolrandomValue"/><xsl:text> = this.gdUtil.Random(30);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18438, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18438GDNode NODE_18438 = new GD18438GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=1 
    public class GD18506GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18506GDNode() {
            super(18506);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18506 = 'B: Action nodeId=N84042 - 18506 type=Create parameters=,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.Width(null) / 2),</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.Y(),,';

        //createActionProcess - //Create - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> - GDObject - START - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18506, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //Parent - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0 readOffset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), this.globals.@BOMB_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.Width(null), 2)), </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.Y(), 6);
            //createGDObject - //Create - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>);
            this.processEnd();
            //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>,
            return true;
        }

        private CollidableDestroyableDamageableLayer createdGameLayer = CollidableDestroyableDamageableLayer.getNullInstance();

        @Override
        public boolean processCreate() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18506, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //Parent - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0 readOffset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), this.globals.@BOMB_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.Width(null), 2)), </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.Y(), 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>);
            //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>,
            return true;
        }

        @Override
        public boolean processCreateWithGDObject(final GDObject gdObject) throws Exception {
            super.processCreateStats(gdObject);
            //this.globals.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectList.add(gdObject);
            final StringMaker stringBuilder = new StringMaker();
            //final int index = this.globals.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>CacheGDGameLayerList.size() &lt; 1) {
                if (this.gameGlobals.@creationIndex[16] == Integer.MAX_VALUE) {
                    this.gameGlobals.@creationIndex[16] = 0;
                }
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = this.resources.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerFactory.create(0, stringBuilder.append(this.globals.@BOMB_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(this.gameGlobals.@creationIndex[16]).toString(), gdObject, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                //Increment after use since Kotlin can not increment an array element inside an expression
                this.gameGlobals.@creationIndex[16] = this.gameGlobals.@creationIndex[16] + 1;
            } else {
                //stringBuilder.append("Cached: ");
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>CacheGDGameLayerList.removeAt(0));
                //</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.setInitialScale(scale, scale);
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.setGDObject(gdObject);
            }
            //Create - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>=16192 - parent or sibling usage 1 + 15
            final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
            //Using param that is not from the first 2 GameLayers - set
            this.gameGlobals.@tempGameLayerArray[16] = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
            </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer);
            this.@createdGameLayer = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
            //this.logUtil.putF(ACTION_AS_STRING_18506 + stringBuilder.toString(), this, this.commonStrings.PROCESS);
            return false;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18506, this, this.commonStrings.PROCESS);
            return this.process();
        }

        //totalRecursions=2
        @Override
        public boolean processCreateGD(final GDGameLayer[] gameLayerArray) throws Exception {
            //Parent - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0 readOffset=0
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
            //List - //Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
            final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), this.globals.@BOMB_OBJECT_NAME));
            </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.Width(null), 2)), </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.Y(), 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>);
            //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>,
            return false;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
                //List - //Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
                //createActionProcess - //GDEventCreatedAssignGDObject
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectFactory.get((((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), (((int) (this.imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Height(0)))), this.globals.@BOMB_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.set(this.stringUtil.@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.X() + (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.Width(null), 2)), </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>.Y(), 6);
                //createGDObject - //Create
                this.processCreateWithGDObject(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18506, this, this.@commonStrings.@PROCESS, e);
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

        @Override
        public void processEnd() throws Exception {
            super.processEndStats();
            //this.logUtil.putF(ACTION_AS_STRING_18506 + index, this, this.commonStrings.END);
            if (this.createdGameLayer !== CollidableDestroyableDamageableLayer.getNullInstance()) {
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = ((GDGameLayer) this.createdGameLayer);
                //updateGDObject - 3
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer);
            } else {
            }
        }

    }

    public final GD18506GDNode NODE_18506 = new GD18506GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=1 
    public class GD18528GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18528GDNode() {
            super(18528);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18528 = 'B: Action nodeId=N84064 - 18528 type=ModVarScene parameters=bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,+,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> += 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18528, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18528, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=14981 for </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = gameLayerArray[4];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=
                this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> += 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18528, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18528GDNode NODE_18528 = new GD18528GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=2 conditionEventPosition=7 
    public class GD18556GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18556GDNode() {
            super(18556);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18556 = 'B: Action nodeId=N84092 - 18556 type=MettreX parameters=</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>,+,20 * this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text>),';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_18556, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_18556 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_18556 + </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.@xP + 20 * this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text>));
                    </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18556, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18556, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15091 for </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = gameLayerArray[5];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_18556 + </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>.@xP + 20 * this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text>));
                </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18556, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD18556GDNode NODE_18556 = new GD18556GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=7 
    public class GD18716GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18716GDNode() {
            super(18716);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18716 = 'B: Action nodeId=N84252 - 18716 type=MettreX parameters=</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>,+,20 * this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text>),';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_18716, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=15200 for </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_18716 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_18716 + </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.@xP + 20 * this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text>));
                    </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18716, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18716, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15200 for </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer = gameLayerArray[6];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_18716 + </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>.@xP + 20 * this.gdUtil.Variable(this.globals.@</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text>));
                </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18716, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD18716GDNode NODE_18716 = new GD18716GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=4 conditionEventPosition=7 
    public class GD18895GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18895GDNode() {
            super(18895);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18895 = 'B: Action nodeId=N84431 - 18895 type=ResetTimer parameters=,</xsl:text><xsl:value-of select="$symbolInvaderTimer"/><xsl:text>,';

        //ResetTimer - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18895, this, this.commonStrings.PROCESS);
            this.globals.@</xsl:text><xsl:value-of select="$symbolInvaderTimer"/><xsl:text>TimeDelayHelper.setStartTime(this.gdUtil.@globalsGameTickTimeDelayHelper.@lastStartTime);
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            //this.processStats();
            return this.process();
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18895, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_18895, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18895, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18895GDNode NODE_18895 = new GD18895GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=4 conditionEventPosition=7 
    public class GD18909GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD18909GDNode() {
            super(18909);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_18909 = 'B: Action nodeId=N84445 - 18909 type=PlaySoundOnChannel parameters=,lowrandom.ogg,0,30,100,,';

        //PlaySoundOnChannel - was //PlaySoundCanal - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_18909, this, this.commonStrings.PROCESS);
            try {
                final Sound sound = GDLowrandomSound.getInstance();
                final PlayerComposite player = ((PlayerComposite) sound.getPlayerP());
                int leftVolume = 100;
                int rightVolume = 100;
                final int volume = 100;
                //this.logUtil.putF(ACTION_AS_STRING_18909 + volume, this, this.commonStrings.PROCESS);
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume(leftVolume, rightVolume);
                if (!this.gameGlobals.@channelSoundArray[0].contains(sound)) {
                    this.gameGlobals.@channelSoundArray[0].add(sound);
                }
                player.start();
            } catch (Exception e) {
                this.@logUtil.put(this.ACTION_AS_STRING_18909, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            //this.processStats();
            return this.process();
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_18909, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_18909, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_18909, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD18909GDNode NODE_18909 = new GD18909GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=6 
    public class GD19095GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19095GDNode() {
            super(19095);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19095 = 'B: Action nodeId=N84631 - 19095 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text>,=,-1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text> = -1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19095, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19095, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = gameLayerArray[0];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symbolenemyDirection"/><xsl:text> = -1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19095, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19095GDNode NODE_19095 = new GD19095GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=9 conditionEventPosition= 
    public class GD19259GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19259GDNode() {
            super(19259);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19259 = 'B: Action nodeId=N84795 - 19259 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>,=,125 * this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>),';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> = (int) (125 * this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>));
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19259, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19259, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> = (int) (125 * this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>));
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19259, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19259GDNode NODE_19259 = new GD19259GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=9 conditionEventPosition= 
    public class GD19277GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19277GDNode() {
            super(19277);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19277 = 'B: Action nodeId=N84813 - 19277 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text>,=,9,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text> = 9;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19277, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19277, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text> = 9;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19277, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19277GDNode NODE_19277 = new GD19277GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=10 conditionEventPosition= 
    public class GD19319GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19319GDNode() {
            super(19319);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19319 = 'B: Action nodeId=N84855 - 19319 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>,=,200 * this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>),';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> = (int) (200 * this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>));
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19319, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19319, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> = (int) (200 * this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>));
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19319, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19319GDNode NODE_19319 = new GD19319GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=10 conditionEventPosition= 
    public class GD19337GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19337GDNode() {
            super(19337);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19337 = 'B: Action nodeId=N84873 - 19337 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text>,=,8,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text> = 8;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19337, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19337, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text> = 8;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19337, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19337GDNode NODE_19337 = new GD19337GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=11 conditionEventPosition= 
    public class GD19379GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19379GDNode() {
            super(19379);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19379 = 'B: Action nodeId=N84915 - 19379 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>,=,300 * this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>),';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> = (int) (300 * this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>));
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19379, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19379, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> = (int) (300 * this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>));
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19379, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19379GDNode NODE_19379 = new GD19379GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=11 conditionEventPosition= 
    public class GD19397GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19397GDNode() {
            super(19397);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19397 = 'B: Action nodeId=N84933 - 19397 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text>,=,7,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text> = 7;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19397, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19397, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text> = 7;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19397, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19397GDNode NODE_19397 = new GD19397GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=12 conditionEventPosition= 
    public class GD19439GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19439GDNode() {
            super(19439);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19439 = 'B: Action nodeId=N84975 - 19439 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>,=,400 * this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>),';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> = (int) (400 * this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>));
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19439, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19439, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> = (int) (400 * this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>));
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19439, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19439GDNode NODE_19439 = new GD19439GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=12 conditionEventPosition= 
    public class GD19457GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19457GDNode() {
            super(19457);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19457 = 'B: Action nodeId=N84993 - 19457 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text>,=,6,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text> = 6;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19457, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19457, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text> = 6;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19457, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19457GDNode NODE_19457 = new GD19457GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=13 conditionEventPosition= 
    public class GD19499GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19499GDNode() {
            super(19499);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19499 = 'B: Action nodeId=N85035 - 19499 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>,=,500 * this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>),';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> = (int) (500 * this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>));
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19499, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19499, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text> = (int) (500 * this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>));
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19499, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19499GDNode NODE_19499 = new GD19499GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=13 conditionEventPosition= 
    public class GD19517GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19517GDNode() {
            super(19517);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19517 = 'B: Action nodeId=N85053 - 19517 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text>,=,6,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text> = 6;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19517, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19517, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //paramsMappedFromParents=
                this.globals.@</xsl:text><xsl:value-of select="$symbolBOMB_MAX"/><xsl:text> = 6;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19517, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19517GDNode NODE_19517 = new GD19517GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition= 
    public class GD19578GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19578GDNode() {
            super(19578);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19578 = 'B: Action nodeId=N85114 - 19578 type=ShowLayer parameters=,Overlay,';

        //ShowLayer - action - do not confuse with show/hide gameLayer - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_19578 + this.commonStrings.NOT_IMPLEMENTED, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19578, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_19578, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19578, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19578GDNode NODE_19578 = new GD19578GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition= 
    public class GD19606GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19606GDNode() {
            super(19606);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19606 = 'B: Action nodeId=N85142 - 19606 type=Show parameters=</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>,,';

        //Montre - action - show gameLayer - not to be confused with a named UI Layer for that you need ShowLayer/HideLayer - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_19606, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList;
            final int size2 = gdGameLayerList.size();
            GDGameLayer gdGameLayer;
            for (int index2 = 0; index2 &lt; size2; index2++) {
                gdGameLayer = ((GDGameLayer) gdGameLayerList.get(index2));
                gdGameLayer.setVisible(true);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processIndexStats(index3);
            //final BasicArrayList gdObjectList = this.globals.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDObjectList;
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList;
            final GDGameLayer gdGameLayer = ((GDGameLayer) gdGameLayerList.get(index3));
            gdGameLayer.setVisible(true);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19606, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //List - //Object - found - //id=15680 for </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList;
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                if (</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.size() == 0) {
                    return false;
                }
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.get(0));
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer.@gdObject);
                </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer.setVisible(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19606, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19606GDNode NODE_19606 = new GD19606GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=1 
    public class GD19699GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19699GDNode() {
            super(19699);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19699 = 'B: Action nodeId=N85235 - 19699 type=MettreX parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,-,180 * this.gdUtil.TimeDelta(),';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_19699, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                //final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = (GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.gdObject;
                final int size2 = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_19699 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_19699 + </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.@xP - 180 * this.gdUtil.TimeDelta());
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19699, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19699, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size() == 0) {
                    return false;
                }
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(0));
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_19699 + </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.@xP - 180 * this.gdUtil.TimeDelta());
                </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19699, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD19699GDNode NODE_19699 = new GD19699GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=2 
    public class GD19766GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19766GDNode() {
            super(19766);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19766 = 'B: Action nodeId=N85302 - 19766 type=MettreX parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,+,180 * this.gdUtil.TimeDelta(),';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_19766, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                //final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = (GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.gdObject;
                final int size2 = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_19766 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_19766 + </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.@xP + 180 * this.gdUtil.TimeDelta());
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19766, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19766, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size() == 0) {
                    return false;
                }
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(0));
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_19766 + </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.@xP + 180 * this.gdUtil.TimeDelta());
                </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19766, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD19766GDNode NODE_19766 = new GD19766GDNode();

    //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3 
    public class GD19855GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19855GDNode() {
            super(19855);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19855 = 'B: Action nodeId=N85391 - 19855 type=PlaySoundOnChannel parameters=,laserretro_004.ogg,1,30,100,,';

        //PlaySoundOnChannel - was //PlaySoundCanal - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_19855, this, this.commonStrings.PROCESS);
            try {
                final Sound sound = GDLaserretro004Sound.getInstance();
                final PlayerComposite player = ((PlayerComposite) sound.getPlayerP());
                int leftVolume = 100;
                int rightVolume = 100;
                final int volume = 100;
                //this.logUtil.putF(ACTION_AS_STRING_19855 + volume, this, this.commonStrings.PROCESS);
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume(leftVolume, rightVolume);
                if (!this.gameGlobals.@channelSoundArray[1].contains(sound)) {
                    this.gameGlobals.@channelSoundArray[1].add(sound);
                }
                player.start();
            } catch (Exception e) {
                this.@logUtil.put(this.ACTION_AS_STRING_19855, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            //this.processStats();
            return this.process();
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19855, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_19855, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19855, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD19855GDNode NODE_19855 = new GD19855GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=17 
    public class GD19948GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD19948GDNode() {
            super(19948);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_19948 = 'B: Action nodeId=N85484 - 19948 type=MettreX parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,-,180 * this.gdUtil.TimeDelta(),';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_19948, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                //final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = (GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.gdObject;
                final int size2 = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_19948 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_19948 + </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.@xP - 180 * this.gdUtil.TimeDelta());
                    </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19948, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_19948, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //List - //Object - found - //id=15309 for </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                if (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size() == 0) {
                    return false;
                }
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(0));
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_19948 + </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.setX(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.@xP - 180 * this.gdUtil.TimeDelta());
                </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_19948, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD19948GDNode NODE_19948 = new GD19948GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition= 
    public class GD20168GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20168GDNode() {
            super(20168);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20168 = 'B: Action nodeId=N85704 - 20168 type=Delete parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,,';

        //Delete - action - </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> - //forExtension=
        @Override
        public boolean process() throws Exception {
            final BasicArrayList gdGameLayerRemoveList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>RemoveList;
            final int size = gdGameLayerRemoveList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
            for (int index = 0; index &lt; size; index++) {
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerRemoveList.get(index));
                this.gameGlobals.@tempGameLayerArray[9] = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
                this.processGD2(this.gameGlobals.@tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear();
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20168, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = gameLayerArray[25];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
                //</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20168, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        public boolean processGD2(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = gameLayerArray[25];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_20168 + "GD2" + </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer, this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20168, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20168GDNode NODE_20168 = new GD20168GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition= 
    public class GD20196GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20196GDNode() {
            super(20196);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20196 = 'B: Action nodeId=N85732 - 20196 type=ModVarScene parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,-,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> -= 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20196, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20196, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - ObjectGroup - found - //id=14644 for </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = gameLayerArray[25];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=
                this.globals.@enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> -= 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20196, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20196GDNode NODE_20196 = new GD20196GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=22 conditionEventPosition= 
    public class GD20296GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20296GDNode() {
            super(20296);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20296 = 'B: Action nodeId=N85832 - 20296 type=Delete parameters=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,,';

        //Delete - action - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> - //forExtension=
        @Override
        public boolean process() throws Exception {
            final BasicArrayList gdGameLayerRemoveList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>RemoveList;
            final int size = gdGameLayerRemoveList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
            for (int index = 0; index &lt; size; index++) {
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerRemoveList.get(index));
                this.gameGlobals.@tempGameLayerArray[16] = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
                this.processGD2(this.gameGlobals.@tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear();
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20296, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = gameLayerArray[41];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.@gdObject);
                //</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20296, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        public boolean processGD2(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = gameLayerArray[41];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_20296 + "GD2" + </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer, this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20296, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20296GDNode NODE_20296 = new GD20296GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=22 conditionEventPosition= 
    public class GD20328GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20328GDNode() {
            super(20328);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20328 = 'B: Action nodeId=N85864 - 20328 type=PlaySoundOnChannel parameters=,retro_explosion_short_07.ogg,2,30,100,,';

        //PlaySoundOnChannel - was //PlaySoundCanal - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_20328, this, this.commonStrings.PROCESS);
            try {
                final Sound sound = GDRetroExplosionShort07Sound.getInstance();
                final PlayerComposite player = ((PlayerComposite) sound.getPlayerP());
                int leftVolume = 100;
                int rightVolume = 100;
                final int volume = 100;
                //this.logUtil.putF(ACTION_AS_STRING_20328 + volume, this, this.commonStrings.PROCESS);
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume(leftVolume, rightVolume);
                if (!this.gameGlobals.@channelSoundArray[2].contains(sound)) {
                    this.gameGlobals.@channelSoundArray[2].add(sound);
                }
                player.start();
            } catch (Exception e) {
                this.@logUtil.put(this.ACTION_AS_STRING_20328, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            //this.processStats();
            return this.process();
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20328, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_20328, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20328, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20328GDNode NODE_20328 = new GD20328GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=23 conditionEventPosition= 
    public class GD20378GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20378GDNode() {
            super(20378);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20378 = 'B: Action nodeId=N85914 - 20378 type=Delete parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,,';

        //Delete - action - </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> - //forExtension=
        @Override
        public boolean process() throws Exception {
            final BasicArrayList gdGameLayerRemoveList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>RemoveList;
            final int size = gdGameLayerRemoveList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
            for (int index = 0; index &lt; size; index++) {
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerRemoveList.get(index));
                this.gameGlobals.@tempGameLayerArray[9] = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
                this.processGD2(this.gameGlobals.@tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear();
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20378, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = gameLayerArray[44];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.@gdObject);
                //</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20378, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        public boolean processGD2(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = gameLayerArray[44];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_20378 + "GD2" + </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer, this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20378, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20378GDNode NODE_20378 = new GD20378GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=23 conditionEventPosition= 
    public class GD20406GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20406GDNode() {
            super(20406);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20406 = 'B: Action nodeId=N85942 - 20406 type=PlaySoundOnChannel parameters=,retro_explosion_short_10.ogg,2,30,100,,';

        //PlaySoundOnChannel - was //PlaySoundCanal - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_20406, this, this.commonStrings.PROCESS);
            try {
                final Sound sound = GDRetroExplosionShort10Sound.getInstance();
                final PlayerComposite player = ((PlayerComposite) sound.getPlayerP());
                int leftVolume = 100;
                int rightVolume = 100;
                final int volume = 100;
                //this.logUtil.putF(ACTION_AS_STRING_20406 + volume, this, this.commonStrings.PROCESS);
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume(leftVolume, rightVolume);
                if (!this.gameGlobals.@channelSoundArray[2].contains(sound)) {
                    this.gameGlobals.@channelSoundArray[2].add(sound);
                }
                player.start();
            } catch (Exception e) {
                this.@logUtil.put(this.ACTION_AS_STRING_20406, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            //this.processStats();
            return this.process();
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20406, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_20406, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20406, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20406GDNode NODE_20406 = new GD20406GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=24 conditionEventPosition= 
    public class GD20437GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20437GDNode() {
            super(20437);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20437 = 'B: Action nodeId=N85973 - 20437 type=MettreY parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,-,(340 * this.gdUtil.TimeDelta()) * this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>),';

        //SetY - was //MettreY - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_20437, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_20437 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_20437 + </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.setY(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.@yP - (340 * this.gdUtil.TimeDelta()) * this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>));
                    </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20437, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20437, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_20437 + </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.setY(</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.@yP - (340 * this.gdUtil.TimeDelta()) * this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldifficultyNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.@</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>));
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20437, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setY(y);
        }

    }

    public final GD20437GDNode NODE_20437 = new GD20437GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=24 
    public class GD20478GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20478GDNode() {
            super(20478);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20478 = 'B: Action nodeId=N86014 - 20478 type=Delete parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,,';

        //Delete - action - </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> - //forExtension=
        @Override
        public boolean process() throws Exception {
            final BasicArrayList gdGameLayerRemoveList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>RemoveList;
            final int size = gdGameLayerRemoveList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
            for (int index = 0; index &lt; size; index++) {
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerRemoveList.get(index));
                this.gameGlobals.@tempGameLayerArray[9] = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
                this.processGD2(this.gameGlobals.@tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear();
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20478, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20478, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        public boolean processGD2(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[9];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_20478 + "GD2" + </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer, this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20478, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20478GDNode NODE_20478 = new GD20478GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=26 conditionEventPosition= 
    public class GD20525GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20525GDNode() {
            super(20525);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20525 = 'B: Action nodeId=N86061 - 20525 type=MettreY parameters=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,+,180 * this.gdUtil.TimeDelta(),';

        //SetY - was //MettreY - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_20525, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //Parent - Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> offset=0 readOffset=0
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
                //paramsMappedFromParents=//</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,
                final int size2 = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_20525 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
                GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_20525 + </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.setY(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.@yP + 180 * this.gdUtil.TimeDelta());
                    </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20525, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20525, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = gameLayerArray[16];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_20525 + </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.setY(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>.@yP + 180 * this.gdUtil.TimeDelta());
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20525, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setY(y);
        }

    }

    public final GD20525GDNode NODE_20525 = new GD20525GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=26 
    public class GD20566GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20566GDNode() {
            super(20566);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20566 = 'B: Action nodeId=N86102 - 20566 type=Delete parameters=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,,';

        //Delete - action - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> - //forExtension=
        @Override
        public boolean process() throws Exception {
            final BasicArrayList gdGameLayerRemoveList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>RemoveList;
            final int size = gdGameLayerRemoveList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
            for (int index = 0; index &lt; size; index++) {
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerRemoveList.get(index));
                this.gameGlobals.@tempGameLayerArray[16] = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
                this.processGD2(this.gameGlobals.@tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear();
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20566, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = gameLayerArray[16];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.@gdObject);
                //</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20566, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        public boolean processGD2(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = gameLayerArray[16];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_20566 + "GD2" + </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer, this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20566, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20566GDNode NODE_20566 = new GD20566GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=27 conditionEventPosition= 
    public class GD20627GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20627GDNode() {
            super(20627);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20627 = 'B: Action nodeId=N86163 - 20627 type=Delete parameters=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,,';

        //Delete - action - </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> - //forExtension=
        @Override
        public boolean process() throws Exception {
            final BasicArrayList gdGameLayerRemoveList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>RemoveList;
            final int size = gdGameLayerRemoveList.size();
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
            for (int index = 0; index &lt; size; index++) {
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerRemoveList.get(index));
                this.gameGlobals.@tempGameLayerArray[16] = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
                this.processGD2(this.gameGlobals.@tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear();
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20627, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = gameLayerArray[16];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = gameLayerArray[44];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.@gdObject);
                //</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20627, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        public boolean processGD2(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = gameLayerArray[16];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = gameLayerArray[44];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_20627 + "GD2" + </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer, this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20627, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20627GDNode NODE_20627 = new GD20627GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=27 conditionEventPosition= 
    public class GD20655GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20655GDNode() {
            super(20655);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20655 = 'B: Action nodeId=N86191 - 20655 type=ModVarScene parameters=bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,-,1,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> -= 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20655, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20655, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=16192 for </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> offset=0 readOffset=0
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = gameLayerArray[16];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer.@gdObject);
                //Parent - Object - found - //id=16513 for </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = gameLayerArray[44];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=
                this.globals.@bomb</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> -= 1;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20655, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20655GDNode NODE_20655 = new GD20655GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=29 
    public class GD20767GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20767GDNode() {
            super(20767);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20767 = 'B: Action nodeId=N86303 - 20767 type=Create parameters=,UFO,0,30,,';

        //createActionProcess - //Create - UFO - GDObject - START - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_20767, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //List - //Object - found - //id=16071 for UFO
            final BasicArrayList UFOGDGameLayerList = this.globals.@UFOGDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.UFO UFO = ((GD0GDObjectsFactory.UFO) this.gdObjectsFactory.@UFOGDObjectFactory.get((((int) (this.imageResources.UFOHeight(0)))), (((int) (this.imageResources.UFOHeight(0)))), this.globals.@UFO_OBJECT_NAME));
            UFO.set(this.stringUtil.@EMPTY_STRING, 0, 30, 6);
            //createGDObject - //Create - UFO
            this.processCreateWithGDObject(UFO);
            this.processEnd();
            //paramsMappedFromParents=
            return true;
        }

        private CollidableDestroyableDamageableLayer createdGameLayer = CollidableDestroyableDamageableLayer.getNullInstance();

        @Override
        public boolean processCreate() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_20767, this, this.commonStrings.PROCESS);
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //List - //Object - found - //id=16071 for UFO
            final BasicArrayList UFOGDGameLayerList = this.globals.@UFOGDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.UFO UFO = ((GD0GDObjectsFactory.UFO) this.gdObjectsFactory.@UFOGDObjectFactory.get((((int) (this.imageResources.UFOHeight(0)))), (((int) (this.imageResources.UFOHeight(0)))), this.globals.@UFO_OBJECT_NAME));
            UFO.set(this.stringUtil.@EMPTY_STRING, 0, 30, 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(UFO);
            //paramsMappedFromParents=
            return true;
        }

        @Override
        public boolean processCreateWithGDObject(final GDObject gdObject) throws Exception {
            super.processCreateStats(gdObject);
            //this.globals.UFOGDObjectList.add(gdObject);
            final StringMaker stringBuilder = new StringMaker();
            //final int index = this.globals.UFOGDGameLayerList.size();
            GDGameLayer UFOGDGameLayer;
            if (this.globals.@UFOCacheGDGameLayerList.size() &lt; 1) {
                if (this.gameGlobals.@creationIndex[15] == Integer.MAX_VALUE) {
                    this.gameGlobals.@creationIndex[15] = 0;
                }
                UFOGDGameLayer = this.resources.@UFOGDGameLayerFactory.create(0, stringBuilder.append(this.globals.@UFO_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(this.gameGlobals.@creationIndex[15]).toString(), gdObject, this.scale, this.scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                //Increment after use since Kotlin can not increment an array element inside an expression
                this.gameGlobals.@creationIndex[15] = this.gameGlobals.@creationIndex[15] + 1;
            } else {
                //stringBuilder.append("Cached: ");
                UFOGDGameLayer = ((GDGameLayer) this.globals.@UFOCacheGDGameLayerList.removeAt(0));
                //UFOGDGameLayer.setInitialScale(scale, scale);
                UFOGDGameLayer.setGDObject(gdObject);
            }
            //Create - UFO=16071 - parent or sibling usage 1 + 14
            final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
            //Using param that is not from the first 2 GameLayers - set
            this.gameGlobals.@tempGameLayerArray[15] = UFOGDGameLayer;
            UFOGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            this.globals.@UFOGDGameLayerList.add(UFOGDGameLayer);
            this.@createdGameLayer = UFOGDGameLayer;
            //this.logUtil.putF(ACTION_AS_STRING_20767 + stringBuilder.toString(), this, this.commonStrings.PROCESS);
            return false;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20767, this, this.commonStrings.PROCESS);
            return this.process();
        }

        //processCreateGD
        @Override
        public boolean processCreateGD(final GDGameLayer[] gameLayerArray) throws Exception {
            //List - //Object - found - //id=16071 for UFO
            final BasicArrayList UFOGDGameLayerList = this.globals.@UFOGDGameLayerList;
            //createGDObject - //GDEventCreatedAssignGDObject
            final GD0GDObjectsFactory.UFO UFO = ((GD0GDObjectsFactory.UFO) this.gdObjectsFactory.@UFOGDObjectFactory.get((((int) (this.imageResources.UFOHeight(0)))), (((int) (this.imageResources.UFOHeight(0)))), this.globals.@UFO_OBJECT_NAME));
            UFO.set(this.stringUtil.@EMPTY_STRING, 0, 30, 6);
            //createGDObject - //Create
            this.processCreateWithGDObject(UFO);
            //paramsMappedFromParents=
            return false;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //List - //Object - found - //id=16071 for UFO
                final BasicArrayList UFOGDGameLayerList = this.globals.@UFOGDGameLayerList;
                //createActionProcess - //GDEventCreatedAssignGDObject
                final GD0GDObjectsFactory.UFO UFO = ((GD0GDObjectsFactory.UFO) this.gdObjectsFactory.@UFOGDObjectFactory.get((((int) (this.imageResources.UFOHeight(0)))), (((int) (this.imageResources.UFOHeight(0)))), this.globals.@UFO_OBJECT_NAME));
                UFO.set(this.stringUtil.@EMPTY_STRING, 0, 30, 6);
                //createGDObject - //Create
                this.processCreateWithGDObject(UFO);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20767, this, this.@commonStrings.@PROCESS, e);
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

        @Override
        public void processEnd() throws Exception {
            super.processEndStats();
            //this.logUtil.putF(ACTION_AS_STRING_20767 + index, this, this.commonStrings.END);
            if (this.createdGameLayer !== CollidableDestroyableDamageableLayer.getNullInstance()) {
                final GDGameLayer UFOGDGameLayer = ((GDGameLayer) this.createdGameLayer);
                //updateGDObject - 3
                UFOGDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("UFOGDGameLayer.getZ()" + UFOGDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
                allBinaryGameLayerManager.insert(UFOGDGameLayer);
            } else {
            }
        }

    }

    public final GD20767GDNode NODE_20767 = new GD20767GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=29 
    public class GD20789GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20789GDNode() {
            super(20789);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20789 = 'B: Action nodeId=N86325 - 20789 type=ResetTimer parameters=,</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>r,';

        //ResetTimer - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_20789, this, this.commonStrings.PROCESS);
            this.globals.@</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>rTimeDelayHelper.setStartTime(this.gdUtil.@globalsGameTickTimeDelayHelper.@lastStartTime);
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            //this.processStats();
            return this.process();
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20789, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_20789, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20789, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20789GDNode NODE_20789 = new GD20789GDNode();

    //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=30 
    public class GD20847GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20847GDNode() {
            super(20847);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20847 = 'B: Action nodeId=N86383 - 20847 type=PlaySoundOnChannel parameters=,twotone2.ogg,5,5,100,,';

        //PlaySoundOnChannel - was //PlaySoundCanal - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_20847, this, this.commonStrings.PROCESS);
            try {
                final Sound sound = GDTwotone2Sound.getInstance();
                final PlayerComposite player = ((PlayerComposite) sound.getPlayerP());
                int leftVolume = 100;
                int rightVolume = 100;
                final int volume = 100;
                //this.logUtil.putF(ACTION_AS_STRING_20847 + volume, this, this.commonStrings.PROCESS);
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume(leftVolume, rightVolume);
                if (!this.gameGlobals.@channelSoundArray[5].contains(sound)) {
                    this.gameGlobals.@channelSoundArray[5].add(sound);
                }
                player.start();
            } catch (Exception e) {
                this.@logUtil.put(this.ACTION_AS_STRING_20847, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            //this.processStats();
            return this.process();
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20847, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_20847, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20847, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20847GDNode NODE_20847 = new GD20847GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition= 
    public class GD20915GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20915GDNode() {
            super(20915);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20915 = 'B: Action nodeId=N86451 - 20915 type=Delete parameters=UFO,,';

        //Delete - action - UFO - //forExtension=
        @Override
        public boolean process() throws Exception {
            final BasicArrayList gdGameLayerRemoveList = this.globals.@UFORemoveList;
            final int size = gdGameLayerRemoveList.size();
            GDGameLayer UFOGDGameLayer;
            for (int index = 0; index &lt; size; index++) {
                UFOGDGameLayer = ((GDGameLayer) gdGameLayerRemoveList.get(index));
                this.gameGlobals.@tempGameLayerArray[15] = UFOGDGameLayer;
                this.processGD2(this.gameGlobals.@tempGameLayerArray);
            }
            gdGameLayerRemoveList.clear();
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20915, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=16071 for UFO offset=0 readOffset=0
                final GDGameLayer UFOGDGameLayer = gameLayerArray[15];
                final GD0GDObjectsFactory.UFO UFO = ((GD0GDObjectsFactory.UFO) UFOGDGameLayer.@gdObject);
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[34];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //UFO
                UFOGDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20915, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        public boolean processGD2(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=16071 for UFO offset=0 readOffset=0
                final GDGameLayer UFOGDGameLayer = gameLayerArray[15];
                final GD0GDObjectsFactory.UFO UFO = ((GD0GDObjectsFactory.UFO) UFOGDGameLayer.@gdObject);
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[34];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_20915 + "GD2" + UFOGDGameLayer, this, this.commonStrings.PROCESS);
                UFOGDGameLayer.setDestroyed(true);
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20915, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20915GDNode NODE_20915 = new GD20915GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition= 
    public class GD20929GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20929GDNode() {
            super(20929);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20929 = 'B: Action nodeId=N86465 - 20929 type=ModVarGlobal parameters=</xsl:text><xsl:value-of select="$symbolscoreLong"/><xsl:text>,+,200000,';

        //SetNumberVariable was //ModVarGlobal - //</xsl:text><xsl:value-of select="$symbolscoreLong"/><xsl:text>,+,200000, - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //Parent - Object - found - //id=16071 for UFO offset=0 readOffset=0
            final GDGameLayer UFOGDGameLayer = gameLayerArray[15];
            final GD0GDObjectsFactory.UFO UFO = ((GD0GDObjectsFactory.UFO) UFOGDGameLayer.@gdObject);
            //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=25
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[34];
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
            //objectInParam=
            this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolscoreLong"/><xsl:text> += 200000;
            //paramsMappedFromParents=
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20929, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //Parent - Object - found - //id=16071 for UFO offset=0 readOffset=0
                final GDGameLayer UFOGDGameLayer = gameLayerArray[15];
                final GD0GDObjectsFactory.UFO UFO = ((GD0GDObjectsFactory.UFO) UFOGDGameLayer.@gdObject);
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[34];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //objectInParam=
                this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolscoreLong"/><xsl:text> += 200000;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20929, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20929GDNode NODE_20929 = new GD20929GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition= 
    public class GD20947GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20947GDNode() {
            super(20947);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20947 = 'B: Action nodeId=N86483 - 20947 type=ModVarScene parameters=</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>,=,0,';

        //ModVarScene - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            try {
                //Parameters
                this.globals.@</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text> = 0;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20947, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20947, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //Parent - Object - found - //id=16071 for UFO offset=0 readOffset=0
                final GDGameLayer UFOGDGameLayer = gameLayerArray[15];
                final GD0GDObjectsFactory.UFO UFO = ((GD0GDObjectsFactory.UFO) UFOGDGameLayer.@gdObject);
                //Parent - Object - found - //id=15489 for </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> offset=0 readOffset=25
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = gameLayerArray[34];
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer.@gdObject);
                //paramsMappedFromParents=//UFO,
                this.globals.@</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text> = 0;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20947, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20947GDNode NODE_20947 = new GD20947GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition= 
    public class GD20965GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD20965GDNode() {
            super(20965);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_20965 = 'B: Action nodeId=N86501 - 20965 type=PlaySoundOnChannel parameters=,retro_explosion_short_08.ogg,2,30,100,,';

        //PlaySoundOnChannel - was //PlaySoundCanal - action - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(ACTION_AS_STRING_20965, this, this.commonStrings.PROCESS);
            try {
                final Sound sound = GDRetroExplosionShort08Sound.getInstance();
                final PlayerComposite player = ((PlayerComposite) sound.getPlayerP());
                int leftVolume = 100;
                int rightVolume = 100;
                final int volume = 100;
                //this.logUtil.putF(ACTION_AS_STRING_20965 + volume, this, this.commonStrings.PROCESS);
                leftVolume = volume;
                rightVolume = volume;
                player.setVolume(leftVolume, rightVolume);
                if (!this.gameGlobals.@channelSoundArray[2].contains(sound)) {
                    this.gameGlobals.@channelSoundArray[2].add(sound);
                }
                player.start();
            } catch (Exception e) {
                this.@logUtil.put(this.ACTION_AS_STRING_20965, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index) throws Exception {
            //this.processStats();
            return this.process();
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_20965, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_20965, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_20965, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD20965GDNode NODE_20965 = new GD20965GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=33 conditionEventPosition= 
    public class GD21037GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

        private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

        private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

        private final float scale = GD0LayoutUtil.getInstance().@scale;

        public GD21037GDNode() {
            super(21037);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_21037 = 'B: Action nodeId=N86573 - 21037 type=Scene parameters=,</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>,,';

        //Scene - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
            try {
                //TWB - maybe exclude logic when not from parent input
                final boolean inputOnNewScene = this.gameGlobalsFactory.@newDisplaybleTime &gt; this.gameTickTimeDelayHelper.@startTime - 250;
                //this.logUtil.putF("gameGlobalsFactory.newDisplaybleTime &amp;gt; gameTickTimeDelayHelper.startTime - 250: " + gameGlobalsFactory.newDisplaybleTime + " &amp;gt; " + (gameTickTimeDelayHelper.startTime - 250), this, this.commonStrings.PROCESS);
                if (this.gameGlobalsFactory.@newCanvas) {
                    this.@logUtil.putF(this.gdStrings.@CANVAS_NEW + this.ACTION_AS_STRING_21037, this, this.@commonStrings.@PROCESS);
                } else if (inputOnNewScene) {
                    this.@logUtil.putF(this.gdStrings.@SCENE_NEW + this.ACTION_AS_STRING_21037, this, this.@commonStrings.@PROCESS);
                } else {
                    this.@logUtil.putF(this.ACTION_AS_STRING_21037, this, this.@commonStrings.@PROCESS);
                    PathFindingThreadPool.getInstance().clear();
                    final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                    final MyCanvas abCanvas = ((MyCanvas) abToGBUtil.@abCanvas);
                    abCanvas.getCustomCommandListener().commandAction(GDGameCommandFactory.getInstance().@PHASE1_GD_LAYOUT, ProgressCanvasFactory.getInstance());
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_21037, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_21037, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_21037, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_21037, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD21037GDNode NODE_21037 = new GD21037GDNode();

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1 and $partition = 0"><xsl:text>//objectsGroupsAsString=,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas.node.action;

import javax.microedition.lcdui.Canvas;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.TsUtil;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.ABToGBUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1GDObjectsFactory;
import org.allbinary.game.canvas.GD1SpecialAnimationGDResources;
import org.allbinary.game.canvas.GD1SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD1SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory;
import org.allbinary.game.canvas.GDGlobalsGDResources;
import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.GDGameCommandFactory;
import org.allbinary.game.GameInfo;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.physics.velocity.DragVelocityBehavior;
import org.allbinary.game.physics.velocity.NoDragVelocityBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.game.score.BasicHighScoresFactory;
import org.allbinary.game.score.HighScore;
import org.allbinary.game.score.HighScoreNamePersistanceSingleton;
import org.allbinary.game.score.HighScores;
import org.allbinary.game.score.HighScoresHelper</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>;
import org.allbinary.game.score.HighScoresResultsListener;
import org.allbinary.game.score.displayable.HighScoreUtil;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.command.MyCommandsFactory;
import org.allbinary.input.event.VirtualKeyboardEventHandler;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.media.audio.Sound;
import org.allbinary.math.NoDecimalTrigTable;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.thread.SecondaryThreadPool;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layer.behavior.PathFindingBehavior;
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDUtil;

//LayoutAction name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1Action0GDNodes {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1Action0GDNodes getInstance() {
        if (GD1Action0GDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1Action0GDNodes.instance = new GD1Action0GDNodes();
        }
        return ((GD1Action0GDNodes) GD1Action0GDNodes.instance);
    }

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final String EMPTY_STRING = this.stringUtil.@EMPTY_STRING;

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDStrings gdStrings = GDStrings.getInstance();

    private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

    private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

    private final GD1SpecialAnimationImageResources imageResources = GD1SpecialAnimationImageResources.getInstance();

    private final GD1SpecialAnimationGDResources resources = GD1SpecialAnimationGDResources.getInstance();

    private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

    //scaleProperty
    private final float scale = GD1LayoutUtil.getInstance().@scale;

    private final float halfScale = ((float) ((((float) this.scale)) / 2));

    private final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition= 
    public class GD22284GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

        private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

        private final GD1SpecialAnimationImageResources imageResources = GD1SpecialAnimationImageResources.getInstance();

        private final GD1SpecialAnimationGDResources resources = GD1SpecialAnimationGDResources.getInstance();

        private final float scale = GD1LayoutUtil.getInstance().@scale;

        public GD22284GDNode() {
            super(22284);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_22284 = 'B: Action nodeId=N87820 - 22284 type=SetX parameters=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>,=,(this.gdUtil.SceneWindowWidth() / 2) - (</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>.Width(null) / 2),';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_22284, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //List - //Object - found - //id=21596 for </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList;
                //final GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> = (GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer.gdObject;
                final int size2 = </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_22284 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer;
                GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> = ((GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_22284 + </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>.setX((Math.divideExact(this.gdUtil.SceneWindowWidth(), 2)) - (Math.divideExact(</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>.Width(null), 2)));
                    </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_22284, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_22284, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //List - //Object - found - //id=21596 for </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList;
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                if (</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList.size() == 0) {
                    return false;
                }
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList.get(0));
                final GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> = ((GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_22284 + </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>.setX((Math.divideExact(this.gdUtil.SceneWindowWidth(), 2)) - (Math.divideExact(</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>.Width(null), 2)));
                </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_22284, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD22284GDNode NODE_22284 = new GD22284GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition= 
    public class GD22302GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

        private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

        private final GD1SpecialAnimationImageResources imageResources = GD1SpecialAnimationImageResources.getInstance();

        private final GD1SpecialAnimationGDResources resources = GD1SpecialAnimationGDResources.getInstance();

        private final float scale = GD1LayoutUtil.getInstance().@scale;

        public GD22302GDNode() {
            super(22302);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_22302 = 'B: Action nodeId=N87838 - 22302 type=SetX parameters=</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>,=,(this.gdUtil.SceneWindowWidth() / 2) - (</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>.Width(null) / 2),';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_22302, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //List - //Object - found - //id=21702 for </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList;
                //final GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> = (GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer.gdObject;
                final int size2 = </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_22302 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer;
                GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> = ((GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_22302 + </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>.setX((Math.divideExact(this.gdUtil.SceneWindowWidth(), 2)) - (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>.Width(null), 2)));
                    </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_22302, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_22302, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //List - //Object - found - //id=21702 for </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList;
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                if (</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList.size() == 0) {
                    return false;
                }
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList.get(0));
                final GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> = ((GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_22302 + </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>.setX((Math.divideExact(this.gdUtil.SceneWindowWidth(), 2)) - (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>.Width(null), 2)));
                </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_22302, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD22302GDNode NODE_22302 = new GD22302GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition= 
    public class GD22320GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

        private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

        private final GD1SpecialAnimationImageResources imageResources = GD1SpecialAnimationImageResources.getInstance();

        private final GD1SpecialAnimationGDResources resources = GD1SpecialAnimationGDResources.getInstance();

        private final float scale = GD1LayoutUtil.getInstance().@scale;

        public GD22320GDNode() {
            super(22320);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_22320 = 'B: Action nodeId=N87856 - 22320 type=SetX parameters=</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b,=,(this.gdUtil.SceneWindowWidth() / 2) - (</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b.Width(null) / 2),';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_22320, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //List - //Object - found - //id=21914 for </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList;
                //final GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b = (GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b) </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer.gdObject;
                final int size2 = </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_22320 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer;
                GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b = ((GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b) </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_22320 + </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b.setX((Math.divideExact(this.gdUtil.SceneWindowWidth(), 2)) - (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b.Width(null), 2)));
                    </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_22320, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_22320, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //List - //Object - found - //id=21914 for </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList;
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b List was 0 so returning", this, this.commonStrings.PROCESS); 
                if (</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList.size() == 0) {
                    return false;
                }
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList.get(0));
                final GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b = ((GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b) </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_22320 + </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b.setX((Math.divideExact(this.gdUtil.SceneWindowWidth(), 2)) - (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b.Width(null), 2)));
                </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_22320, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD22320GDNode NODE_22320 = new GD22320GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=4 conditionEventPosition= 
    public class GD22440GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

        private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

        private final GD1SpecialAnimationImageResources imageResources = GD1SpecialAnimationImageResources.getInstance();

        private final GD1SpecialAnimationGDResources resources = GD1SpecialAnimationGDResources.getInstance();

        private final float scale = GD1LayoutUtil.getInstance().@scale;

        public GD22440GDNode() {
            super(22440);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_22440 = 'B: Action nodeId=N87976 - 22440 type=Scene parameters=,</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>,yes,';

        //Scene - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
            try {
                //TWB - maybe exclude logic when not from parent input
                final boolean inputOnNewScene = this.gameGlobalsFactory.@newDisplaybleTime &gt; this.gameTickTimeDelayHelper.@startTime - 250;
                //this.logUtil.putF("gameGlobalsFactory.newDisplaybleTime &amp;gt; gameTickTimeDelayHelper.startTime - 250: " + gameGlobalsFactory.newDisplaybleTime + " &amp;gt; " + (gameTickTimeDelayHelper.startTime - 250), this, this.commonStrings.PROCESS);
                if (this.gameGlobalsFactory.@newCanvas) {
                    this.@logUtil.putF(this.gdStrings.@CANVAS_NEW + this.ACTION_AS_STRING_22440, this, this.@commonStrings.@PROCESS);
                } else if (inputOnNewScene) {
                    this.@logUtil.putF(this.gdStrings.@SCENE_NEW + this.ACTION_AS_STRING_22440, this, this.@commonStrings.@PROCESS);
                } else {
                    this.@logUtil.putF(this.ACTION_AS_STRING_22440, this, this.@commonStrings.@PROCESS);
                    PathFindingThreadPool.getInstance().clear();
                    final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                    final MyCanvas abCanvas = ((MyCanvas) abToGBUtil.@abCanvas);
                    abCanvas.getCustomCommandListener().commandAction(GDGameCommandFactory.getInstance().@PHASE1_GD_LAYOUT, ProgressCanvasFactory.getInstance());
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_22440, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_22440, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_22440, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_22440, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD22440GDNode NODE_22440 = new GD22440GDNode();

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1 and $partition = 1"><xsl:text>//objectsGroupsAsString=,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas.node.action;

import javax.microedition.lcdui.Canvas;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.TsUtil;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.ABToGBUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1GDObjectsFactory;
import org.allbinary.game.canvas.GD1SpecialAnimationGDResources;
import org.allbinary.game.canvas.GD1SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD1SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory;
import org.allbinary.game.canvas.GDGlobalsGDResources;
import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.GDGameCommandFactory;
import org.allbinary.game.GameInfo;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.physics.velocity.DragVelocityBehavior;
import org.allbinary.game.physics.velocity.NoDragVelocityBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.game.score.BasicHighScoresFactory;
import org.allbinary.game.score.HighScore;
import org.allbinary.game.score.HighScoreNamePersistanceSingleton;
import org.allbinary.game.score.HighScores;
import org.allbinary.game.score.HighScoresHelper</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>;
import org.allbinary.game.score.HighScoresResultsListener;
import org.allbinary.game.score.displayable.HighScoreUtil;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.command.MyCommandsFactory;
import org.allbinary.input.event.VirtualKeyboardEventHandler;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.media.audio.Sound;
import org.allbinary.math.NoDecimalTrigTable;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.thread.SecondaryThreadPool;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layer.behavior.PathFindingBehavior;
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDUtil;

//LayoutAction name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1Action1GDNodes {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1Action1GDNodes getInstance() {
        if (GD1Action1GDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1Action1GDNodes.instance = new GD1Action1GDNodes();
        }
        return ((GD1Action1GDNodes) GD1Action1GDNodes.instance);
    }

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final String EMPTY_STRING = this.stringUtil.@EMPTY_STRING;

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDStrings gdStrings = GDStrings.getInstance();

    private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

    private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

    private final GD1SpecialAnimationImageResources imageResources = GD1SpecialAnimationImageResources.getInstance();

    private final GD1SpecialAnimationGDResources resources = GD1SpecialAnimationGDResources.getInstance();

    private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

    //scaleProperty
    private final float scale = GD1LayoutUtil.getInstance().@scale;

    private final float halfScale = ((float) ((((float) this.scale)) / 2));

    private final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition= 
    public class GD22266GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

        private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

        private final GD1SpecialAnimationImageResources imageResources = GD1SpecialAnimationImageResources.getInstance();

        private final GD1SpecialAnimationGDResources resources = GD1SpecialAnimationGDResources.getInstance();

        private final float scale = GD1LayoutUtil.getInstance().@scale;

        public GD22266GDNode() {
            super(22266);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_22266 = 'B: Action nodeId=N87802 - 22266 type=ModVarGlobal parameters=</xsl:text><xsl:value-of select="$symbolscoreLong"/><xsl:text>,=,0,';

        //SetNumberVariable was //ModVarGlobal - //</xsl:text><xsl:value-of select="$symbolscoreLong"/><xsl:text>,=,0, - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
            //objectInParam=
            this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolscoreLong"/><xsl:text> = 0;
            //paramsMappedFromParents=
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_22266, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //objectInParam=
                this.gameGlobals.@</xsl:text><xsl:value-of select="$symbolscoreLong"/><xsl:text> = 0;
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_22266, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD22266GDNode NODE_22266 = new GD22266GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition= 
    public class GD22338GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

        private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

        private final GD1SpecialAnimationImageResources imageResources = GD1SpecialAnimationImageResources.getInstance();

        private final GD1SpecialAnimationGDResources resources = GD1SpecialAnimationGDResources.getInstance();

        private final float scale = GD1LayoutUtil.getInstance().@scale;

        public GD22338GDNode() {
            super(22338);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_22338 = 'B: Action nodeId=N87874 - 22338 type=SetX parameters=</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>,=,(this.gdUtil.SceneWindowWidth() / 2) - (</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>.Width(null) / 2),';

        //SetX - was //MettreX - //forExtension=
        @Override
        public boolean process() {
            boolean result = true;
            try {
                //this.logUtil.putF(ACTION_AS_STRING_22338, this, this.commonStrings.PROCESS);
                final GDGameLayer[] gameLayerArray = this.gameGlobals.@tempGameLayerArray;
                //List - //Object - found - //id=21808 for </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList;
                //final GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> = (GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer.gdObject;
                final int size2 = </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList.size();
                //this.logUtil.putF(ACTION_AS_STRING_22338 + size2, this, this.commonStrings.PROCESS);
                GDGameLayer </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer;
                GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>;
                for (int index2 = 0; index2 &lt; size2; index2++) {
                    </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList.get(index2));
                    </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> = ((GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer.@gdObject);
                    //this.logUtil.putF(ACTION_AS_STRING_22338 + </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                    </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>.setX((Math.divideExact(this.gdUtil.SceneWindowWidth(), 2)) - (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>.Width(null), 2)));
                    </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer.updatePosition();
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_22338, this, this.@commonStrings.@PROCESS, e);
            }
            return result;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_22338, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            try {
                //List - //Object - found - //id=21808 for </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>
                final BasicArrayList </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList;
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> List was 0 so returning", this, this.commonStrings.PROCESS); 
                if (</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList.size() == 0) {
                    return false;
                }
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer = ((GDGameLayer) </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList.get(0));
                final GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> = ((GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer.@gdObject);
                //this.logUtil.putF(ACTION_AS_STRING_22338 + </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>.toString(), this, this.commonStrings.PROCESS);
                </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>.setX((Math.divideExact(this.gdUtil.SceneWindowWidth(), 2)) - (Math.divideExact(</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>.Width(null), 2)));
                </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer.updatePosition();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_22338, this, this.@commonStrings.@PROCESS, e);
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
            gdObject.setX(x);
        }

    }

    public final GD22338GDNode NODE_22338 = new GD22338GDNode();

    //Action - GDNode - for Condition totalRecursions=0 eventPosition=3 conditionEventPosition= 
    public class GD22406GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

        private final StringUtil stringUtil = StringUtil.getInstance();

        private final TsUtil tsUtil = TsUtil.getInstance();

        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

        private final VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();

        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GDStrings gdStrings = GDStrings.getInstance();

        private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

        private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GDGlobalsGDResources globalResources = GDGlobalsGDResources.getInstance();

        private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

        private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

        private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

        private final GD1SpecialAnimationImageResources imageResources = GD1SpecialAnimationImageResources.getInstance();

        private final GD1SpecialAnimationGDResources resources = GD1SpecialAnimationGDResources.getInstance();

        private final float scale = GD1LayoutUtil.getInstance().@scale;

        public GD22406GDNode() {
            super(22406);
        }

        //GDNode - Strings 1
        private final String ACTION_AS_STRING_22406 = 'B: Action nodeId=N87942 - 22406 type=Scene parameters=,</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>,yes,';

        //Scene - //forExtension=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
            try {
                //TWB - maybe exclude logic when not from parent input
                final boolean inputOnNewScene = this.gameGlobalsFactory.@newDisplaybleTime &gt; this.gameTickTimeDelayHelper.@startTime - 250;
                //this.logUtil.putF("gameGlobalsFactory.newDisplaybleTime &amp;gt; gameTickTimeDelayHelper.startTime - 250: " + gameGlobalsFactory.newDisplaybleTime + " &amp;gt; " + (gameTickTimeDelayHelper.startTime - 250), this, this.commonStrings.PROCESS);
                if (this.gameGlobalsFactory.@newCanvas) {
                    this.@logUtil.putF(this.gdStrings.@CANVAS_NEW + this.ACTION_AS_STRING_22406, this, this.@commonStrings.@PROCESS);
                } else if (inputOnNewScene) {
                    this.@logUtil.putF(this.gdStrings.@SCENE_NEW + this.ACTION_AS_STRING_22406, this, this.@commonStrings.@PROCESS);
                } else {
                    this.@logUtil.putF(this.ACTION_AS_STRING_22406, this, this.@commonStrings.@PROCESS);
                    PathFindingThreadPool.getInstance().clear();
                    final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                    final MyCanvas abCanvas = ((MyCanvas) abToGBUtil.@abCanvas);
                    abCanvas.getCustomCommandListener().commandAction(GDGameCommandFactory.getInstance().@PHASE1_GD_LAYOUT, ProgressCanvasFactory.getInstance());
                }
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_22406, this, this.@commonStrings.@PROCESS, e);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(ACTION_AS_STRING_22406, this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            try {
                //this.logUtil.putF(ACTION_AS_STRING_22406, this, this.commonStrings.PROCESS);
                return this.process();
            } catch (Exception e) {
                this.@logUtil.put(String.valueOf(this.@commonStrings.@EXCEPTION_LABEL) + this.ACTION_AS_STRING_22406, this, this.@commonStrings.@PROCESS, e);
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

    }

    public final GD22406GDNode NODE_22406 = new GD22406GDNode();

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDLayoutNActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
