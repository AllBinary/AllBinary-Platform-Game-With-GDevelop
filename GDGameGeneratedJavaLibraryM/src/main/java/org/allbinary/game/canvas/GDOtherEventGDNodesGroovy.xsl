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
<xsl:variable name="symbolBackground" select="(//objects)[8]/name"/>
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
<xsl:variable name="symbolUFOTime" select="(//variables)[15]/name"/>
<xsl:variable name="symbolcontrolsTimeoutTime" select="(//variables)[4]/name"/>
<xsl:variable name="symboldefaultDenominator" select="(//variables)[3]/name"/>
<xsl:variable name="symboldelayNominator" select="(//variables)[10]/name"/>
<xsl:variable name="symbolplayer_hold_num0_key" select="(//variables)[5]/name"/>
<xsl:variable name="symbolplayer_turnleft_key" select="(//variables)[7]/name"/>
<xsl:variable name="symbolplayer_turnright_key" select="(//variables)[6]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0 and $partition = 0"><xsl:text>/* Generated Code Do Not Modify */
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//selectedNodeIdSet=1
@groovy.transform.CompileStatic
public class GD0BuiltIn0GDNodes {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static final GD0BuiltIn0GDNodes getInstance() {
        if (GD0BuiltIn0GDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0BuiltIn0GDNodes.instance = new GD0BuiltIn0GDNodes();
        }
        return ((GD0BuiltIn0GDNodes) GD0BuiltIn0GDNodes.instance);
    }

    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

    private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

    public GD0BuiltIn0GDNodes() {
    }

    //BuiltinCommonInstructions::Group - //nodeId=17091 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17091GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17091GDNode() {
            super(17091);
        }

        //Event nodeId=N82627 - 17091 position=1 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
        private final String EVENT_AS_STRING_17091 = 'Event - nodeId=N82627 - 17091 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=';

        //BuiltinCommonInstructions::Group - //name=Initialize Scene - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_17091, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_17091, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_17091 + "motion", this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_GD_17091, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //this.logUtil.putF(EVENT_AS_STRING_17091 + "release, this, this.globals.PROCESS_RELEASE);
            return true;
        }

    }

    public GD17091GDNode NODE_17091 = new GD17091GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=17114 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17114GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17114GDNode() {
            super(17114);
        }

        //Event nodeId=N82650 - 17114 position=2 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_17114 = 'Event - nodeId=N82650 - 17114 position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N82655 - 17119 type=DepartScene inverted= parameters=,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17119].process()) {
                //Action - //ResetTimer - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17130].process();
                //Action - //ResetTimer - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17144].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17158].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17176].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17194].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17212].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17230].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17248].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17266].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17284].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17302].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17320].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17338].process();
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17416].process();
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17461].process();
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17506].process();
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17551].process();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17626].process();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17688].process();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17831].process();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17956].process();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18127].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N82655 - 17119 type=DepartScene inverted= parameters=,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17119].processIndex(index3)) {
                //Action - //ResetTimer - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17130].processIndex(index3);
                //Action - //ResetTimer - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17144].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17158].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17176].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17194].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17212].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17230].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17248].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17266].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17284].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17302].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17320].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17338].processIndex(index3);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17416].processIndex(index3);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17461].processIndex(index3);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17506].processIndex(index3);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17551].processIndex(index3);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17626].processIndex(index3);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17688].processIndex(index3);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17831].processIndex(index3);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17956].processIndex(index3);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18127].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N82655 - 17119 type=DepartScene inverted= parameters=,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17119].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //ResetTimer - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17130].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ResetTimer - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17144].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17158].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17176].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17194].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17212].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17230].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17248].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17266].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17284].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17302].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17320].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17338].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17416].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17461].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17506].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17551].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17626].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17688].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17831].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17956].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18127].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N82655 - 17119 type=DepartScene inverted= parameters=,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17119].processGD(gameLayerArray)) {
                //Action - //ResetTimer - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17130].processGD(gameLayerArray);
                //Action - //ResetTimer - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17144].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17158].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17176].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17194].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17212].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17230].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17248].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17266].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17284].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17302].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17320].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17338].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17416].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17461].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17506].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17551].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17626].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17688].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17831].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17956].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18127].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N82655 - 17119 type=DepartScene inverted= parameters=,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17119].processReleased()) {
                //Action - //ResetTimer - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17130].processReleased();
                //Action - //ResetTimer - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17144].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17158].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17176].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17194].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17212].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17230].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17248].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17266].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17284].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17302].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17320].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17338].processReleased();
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17416].processReleased();
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17461].processReleased();
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17506].processReleased();
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17551].processReleased();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17626].processReleased();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17688].processReleased();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17831].processReleased();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17956].processReleased();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18127].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD17114GDNode NODE_17114 = new GD17114GDNode();

    //BuiltinCommonInstructions::ForEach - //nodeId=17461 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17461GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17461GDNode() {
            super(17461);
        }

        //Event nodeId=N82997 - 17461 position=4 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> disable= totalRecursions=1 object=</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>
        private final String EVENT_AS_STRING_17461 = 'Event - nodeId=N82997 - 17461 position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=';

        //BuiltinCommonInstructions::ForEach - //object=</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> - //orderBy= - //order=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_17461, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_17461 + "motion", this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_17461, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        public void processList(final BasicArrayList gdGameLayerList) throws Exception {
            GDGameLayer </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer;
            //while instead of for since the index is changed in the loop
            int index = 0;
            while (index &lt; gdGameLayerList.size()) {
                final int initialSize = gdGameLayerList.size();
                </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                //id=15680
                this.gameGlobals.@tempGameLayerArray[11] = </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer;
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17466].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //SetY - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17484].processGD(this.gameGlobals.@tempGameLayerArray);
                if (initialSize &gt; gdGameLayerList.size()) {
                    index--;
                }
                index++;
            }
        }

    }

    public GD17461GDNode NODE_17461 = new GD17461GDNode();

    //BuiltinCommonInstructions::ForEach - //nodeId=17551 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17551GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17551GDNode() {
            super(17551);
        }

        //Event nodeId=N83087 - 17551 position=6 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> disable= totalRecursions=1 object=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>
        private final String EVENT_AS_STRING_17551 = 'Event - nodeId=N83087 - 17551 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=';

        //BuiltinCommonInstructions::ForEach - //object=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> - //orderBy= - //order=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_17551, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_17551 + "motion", this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_17551, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        public void processList(final BasicArrayList gdGameLayerList) throws Exception {
            GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
            //while instead of for since the index is changed in the loop
            int index = 0;
            while (index &lt; gdGameLayerList.size()) {
                final int initialSize = gdGameLayerList.size();
                </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                //id=15309
                this.gameGlobals.@tempGameLayerArray[7] = </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer;
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17556].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //SetY - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17574].processGD(this.gameGlobals.@tempGameLayerArray);
                if (initialSize &gt; gdGameLayerList.size()) {
                    index--;
                }
                index++;
            }
        }

    }

    public GD17551GDNode NODE_17551 = new GD17551GDNode();

    //BuiltinCommonInstructions::ForEach - //nodeId=17722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17722GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17722GDNode() {
            super(17722);
        }

        //Event nodeId=N83258 - 17722 position=1 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> disable= totalRecursions=2 object=</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>
        private final String EVENT_AS_STRING_17722 = 'Event - nodeId=N83258 - 17722 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=';

        //BuiltinCommonInstructions::ForEach - //object=</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> - //orderBy= - //order=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_17722, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_17722 + "motion", this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_17722, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        public void processList(final BasicArrayList gdGameLayerList) throws Exception {
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer;
            //while instead of for since the index is changed in the loop
            int index = 0;
            while (index &lt; gdGameLayerList.size()) {
                final int initialSize = gdGameLayerList.size();
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                //id=15419
                this.gameGlobals.@tempGameLayerArray[8] = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer;
                //Action - //ResizableCapability::ResizableBehavior::SetSize - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17727].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //ScalableCapability::ScalableBehavior::SetValue - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17748].processGD(this.gameGlobals.@tempGameLayerArray);
                if (initialSize &gt; gdGameLayerList.size()) {
                    index--;
                }
                index++;
            }
        }

    }

    public GD17722GDNode NODE_17722 = new GD17722GDNode();

    //BuiltinCommonInstructions::ForEach - //nodeId=17773 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17773GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17773GDNode() {
            super(17773);
        }

        //Event nodeId=N83309 - 17773 position=2 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> disable= totalRecursions=2 object=</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>
        private final String EVENT_AS_STRING_17773 = 'Event - nodeId=N83309 - 17773 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=';

        //BuiltinCommonInstructions::ForEach - //object=</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> - //orderBy= - //order=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_17773, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_17773 + "motion", this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_17773, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        public void processList(final BasicArrayList gdGameLayerList) throws Exception {
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer;
            //while instead of for since the index is changed in the loop
            int index = 0;
            while (index &lt; gdGameLayerList.size()) {
                final int initialSize = gdGameLayerList.size();
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                //id=16513
                this.gameGlobals.@tempGameLayerArray[19] = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer;
                //Action - //SetY - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17778].processGD(this.gameGlobals.@tempGameLayerArray);
                if (initialSize &gt; gdGameLayerList.size()) {
                    index--;
                }
                index++;
            }
        }

    }

    public GD17773GDNode NODE_17773 = new GD17773GDNode();

    //BuiltinCommonInstructions::Comment - //nodeId=17801 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17801GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17801GDNode() {
            super(17801);
        }

    }

    public GD17801GDNode NODE_17801 = new GD17801GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=17831 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17831GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17831GDNode() {
            super(17831);
        }

        //Event nodeId=N83367 - 17831 position=12 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
        private final String EVENT_AS_STRING_17831 = 'Event - nodeId=N83367 - 17831 position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Action - //BuiltinExternalLayouts::CreateObjectsFromExternalLayout - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17836].process();
            //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17859].process();
            //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17910].process();
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Action - //BuiltinExternalLayouts::CreateObjectsFromExternalLayout - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17836].processIndex(index3);
            //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17859].processIndex(index3);
            //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17910].processIndex(index3);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Action - //BuiltinExternalLayouts::CreateObjectsFromExternalLayout - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17836].processMotion(motionGestureEvent, lastMotionGestureInput);
            //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17859].processMotion(motionGestureEvent, lastMotionGestureInput);
            //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17910].processMotion(motionGestureEvent, lastMotionGestureInput);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Action - //BuiltinExternalLayouts::CreateObjectsFromExternalLayout - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17836].processGD(gameLayerArray);
            //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17859].processGD(gameLayerArray);
            //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17910].processGD(gameLayerArray);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Action - //BuiltinExternalLayouts::CreateObjectsFromExternalLayout - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17836].processReleased();
            //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17859].processReleased();
            //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17910].processReleased();
            return false;
        }

    }

    public GD17831GDNode NODE_17831 = new GD17831GDNode();

    //BuiltinCommonInstructions::ForEach - //nodeId=17910 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17910GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17910GDNode() {
            super(17910);
        }

        //Event nodeId=N83446 - 17910 position=2 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> disable= totalRecursions=2 object=</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>
        private final String EVENT_AS_STRING_17910 = 'Event - nodeId=N83446 - 17910 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=';

        //BuiltinCommonInstructions::ForEach - //object=</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> - //orderBy= - //order=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_17910, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_17910 + "motion", this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_17910, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        public void processList(final BasicArrayList gdGameLayerList) throws Exception {
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer;
            //while instead of for since the index is changed in the loop
            int index = 0;
            while (index &lt; gdGameLayerList.size()) {
                final int initialSize = gdGameLayerList.size();
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                //id=16513
                this.gameGlobals.@tempGameLayerArray[19] = </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer;
                //Action - //SetY - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17915].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17933].processGD(this.gameGlobals.@tempGameLayerArray);
                if (initialSize &gt; gdGameLayerList.size()) {
                    index--;
                }
                index++;
            }
        }

    }

    public GD17910GDNode NODE_17910 = new GD17910GDNode();

    //BuiltinCommonInstructions::Comment - //nodeId=18211 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD18211GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD18211GDNode() {
            super(18211);
        }

    }

    public GD18211GDNode NODE_18211 = new GD18211GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=18241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD18241GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD18241GDNode() {
            super(18241);
        }

        //Event nodeId=N83777 - 18241 position=5 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_18241 = 'Event - nodeId=N83777 - 18241 position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N83782 - 18246 type=NumberVariable inverted= parameters=</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text>,=,-1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18246].process()) {
                //Action - //SetNumberVariable - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18264].process();
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18282].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N83782 - 18246 type=NumberVariable inverted= parameters=</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text>,=,-1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18246].processIndex(index3)) {
                //Action - //SetNumberVariable - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18264].processIndex(index3);
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18282].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N83782 - 18246 type=NumberVariable inverted= parameters=</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text>,=,-1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18246].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //SetNumberVariable - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18264].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18282].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N83782 - 18246 type=NumberVariable inverted= parameters=</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text>,=,-1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18246].processGD(gameLayerArray)) {
                //Action - //SetNumberVariable - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18264].processGD(gameLayerArray);
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18282].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N83782 - 18246 type=NumberVariable inverted= parameters=</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text>,=,-1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18246].processReleased()) {
                //Action - //SetNumberVariable - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18264].processReleased();
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18282].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD18241GDNode NODE_18241 = new GD18241GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=18301 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD18301GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD18301GDNode() {
            super(18301);
        }

        //Event nodeId=N83837 - 18301 position=6 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_18301 = 'Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N83842 - 18306 type=NumberVariable inverted= parameters=</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text>,&lt;,gameTickTimeDelayHelper.startTime - 3000,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18306].process()) {
                //Action - //HideLayer - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18324].process();
                //Action - //Hide - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18338].process();
                //Action - //Hide - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18350].process();
                //Action - //Hide - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18362].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N83842 - 18306 type=NumberVariable inverted= parameters=</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text>,&lt;,gameTickTimeDelayHelper.startTime - 3000,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18306].processIndex(index3)) {
                //Action - //HideLayer - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18324].processIndex(index3);
                //Action - //Hide - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18338].processIndex(index3);
                //Action - //Hide - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18350].processIndex(index3);
                //Action - //Hide - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18362].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N83842 - 18306 type=NumberVariable inverted= parameters=</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text>,&lt;,gameTickTimeDelayHelper.startTime - 3000,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18306].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //HideLayer - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18324].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //Hide - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18338].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //Hide - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18350].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //Hide - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18362].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N83842 - 18306 type=NumberVariable inverted= parameters=</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text>,&lt;,gameTickTimeDelayHelper.startTime - 3000,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18306].processGD(gameLayerArray)) {
                //Action - //HideLayer - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18324].processGD(gameLayerArray);
                //Action - //Hide - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18338].processGD(gameLayerArray);
                //Action - //Hide - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18350].processGD(gameLayerArray);
                //Action - //Hide - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18362].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N83842 - 18306 type=NumberVariable inverted= parameters=</xsl:text><xsl:value-of select="$symbolcontrolsTimeoutTime"/><xsl:text>,&lt;,gameTickTimeDelayHelper.startTime - 3000,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18306].processReleased()) {
                //Action - //HideLayer - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18324].processReleased();
                //Action - //Hide - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18338].processReleased();
                //Action - //Hide - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18350].processReleased();
                //Action - //Hide - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18362].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD18301GDNode NODE_18301 = new GD18301GDNode();

    //BuiltinCommonInstructions::ForEach - //nodeId=18551 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD18551GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD18551GDNode() {
            super(18551);
        }

        //Event nodeId=N84087 - 18551 position=2 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> disable= totalRecursions=1 object=</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>
        private final String EVENT_AS_STRING_18551 = 'Event - nodeId=N84087 - 18551 position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=';

        //BuiltinCommonInstructions::ForEach - //object=</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> - //orderBy= - //order=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_18551, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_18551 + "motion", this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_18551, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        public void processList(final BasicArrayList gdGameLayerList) throws Exception {
            GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer;
            //while instead of for since the index is changed in the loop
            int index = 0;
            while (index &lt; gdGameLayerList.size()) {
                final int initialSize = gdGameLayerList.size();
                </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                //id=15091
                this.gameGlobals.@tempGameLayerArray[5] = </xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayer;
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18556].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //MettreY - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18574].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18592].processGD(this.gameGlobals.@tempGameLayerArray);
                //Event nodeId=N84146 - 18610 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18610].processGD(this.gameGlobals.@tempGameLayerArray);
                //Event nodeId=N84237 - 18701 position=2 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18701].processGD(this.gameGlobals.@tempGameLayerArray);
                if (initialSize &gt; gdGameLayerList.size()) {
                    index--;
                }
                index++;
            }
        }

    }

    public GD18551GDNode NODE_18551 = new GD18551GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=18610 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD18610GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD18610GDNode() {
            super(18610);
        }

        //Event nodeId=N84146 - 18610 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
        private final String EVENT_AS_STRING_18610 = 'Event - nodeId=N84146 - 18610 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18615].process();
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18615].processIndex(index3);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18615].processMotion(motionGestureEvent, lastMotionGestureInput);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18615].processGD(gameLayerArray);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18615].processReleased();
            return false;
        }

    }

    public GD18610GDNode NODE_18610 = new GD18610GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=18701 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD18701GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD18701GDNode() {
            super(18701);
        }

        //Event nodeId=N84237 - 18701 position=2 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
        private final String EVENT_AS_STRING_18701 = 'Event - nodeId=N84237 - 18701 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_18701, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_18701, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_18701 + "motion", this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_GD_18701, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //this.logUtil.putF(EVENT_AS_STRING_18701 + "release, this, this.globals.PROCESS_RELEASE);
            return false;
        }

    }

    public GD18701GDNode NODE_18701 = new GD18701GDNode();

    //BuiltinCommonInstructions::ForEach - //nodeId=18711 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD18711GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD18711GDNode() {
            super(18711);
        }

        //Event nodeId=N84247 - 18711 position=3 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> disable= totalRecursions=1 object=</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>
        private final String EVENT_AS_STRING_18711 = 'Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=';

        //BuiltinCommonInstructions::ForEach - //object=</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> - //orderBy= - //order=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_18711, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_18711 + "motion", this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_18711, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        public void processList(final BasicArrayList gdGameLayerList) throws Exception {
            GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer;
            //while instead of for since the index is changed in the loop
            int index = 0;
            while (index &lt; gdGameLayerList.size()) {
                final int initialSize = gdGameLayerList.size();
                </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                //id=15200
                this.gameGlobals.@tempGameLayerArray[6] = </xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayer;
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18716].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //MettreY - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18734].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18752].processGD(this.gameGlobals.@tempGameLayerArray);
                //Event nodeId=N84306 - 18770 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18770].processGD(this.gameGlobals.@tempGameLayerArray);
                if (initialSize &gt; gdGameLayerList.size()) {
                    index--;
                }
                index++;
            }
        }

    }

    public GD18711GDNode NODE_18711 = new GD18711GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=18770 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD18770GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD18770GDNode() {
            super(18770);
        }

        //Event nodeId=N84306 - 18770 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
        private final String EVENT_AS_STRING_18770 = 'Event - nodeId=N84306 - 18770 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18775].process();
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18775].processIndex(index3);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18775].processMotion(motionGestureEvent, lastMotionGestureInput);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18775].processGD(gameLayerArray);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18775].processReleased();
            return false;
        }

    }

    public GD18770GDNode NODE_18770 = new GD18770GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=18890 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD18890GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD18890GDNode() {
            super(18890);
        }

        //Event nodeId=N84426 - 18890 position=4 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
        private final String EVENT_AS_STRING_18890 = 'Event - nodeId=N84426 - 18890 position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Action - //ResetTimer - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18895].process();
            //Action - //PlaySoundOnChannel - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18909].process();
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Action - //ResetTimer - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18895].processIndex(index3);
            //Action - //PlaySoundOnChannel - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18909].processIndex(index3);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Action - //ResetTimer - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18895].processMotion(motionGestureEvent, lastMotionGestureInput);
            //Action - //PlaySoundOnChannel - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18909].processMotion(motionGestureEvent, lastMotionGestureInput);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Action - //ResetTimer - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18895].processGD(gameLayerArray);
            //Action - //PlaySoundOnChannel - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18909].processGD(gameLayerArray);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Action - //ResetTimer - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18895].processReleased();
            //Action - //PlaySoundOnChannel - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18909].processReleased();
            return false;
        }

    }

    public GD18890GDNode NODE_18890 = new GD18890GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=18970 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD18970GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD18970GDNode() {
            super(18970);
        }

        //Event nodeId=N84506 - 18970 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
        private final String EVENT_AS_STRING_18970 = 'Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N84511 - 18975 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,&lt;,60,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18975].process()) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18993].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19011].process();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19029].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N84511 - 18975 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,&lt;,60,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18975].processIndex(index3)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18993].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19011].processIndex(index3);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19029].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N84511 - 18975 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,&lt;,60,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18975].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18993].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19011].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19029].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N84511 - 18975 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,&lt;,60,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18975].processGD(gameLayerArray)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18993].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19011].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19029].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N84511 - 18975 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,&lt;,60,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18975].processReleased()) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18993].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19011].processReleased();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19029].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD18970GDNode NODE_18970 = new GD18970GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19072GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19072GDNode() {
            super(19072);
        }

        //Event nodeId=N84608 - 19072 position=2 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
        private final String EVENT_AS_STRING_19072 = 'Event - nodeId=N84608 - 19072 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N84613 - 19077 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,&amp;gt;,this.gdUtil.SceneWindowWidth(),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19077].process()) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19095].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19113].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N84613 - 19077 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,&amp;gt;,this.gdUtil.SceneWindowWidth(),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19077].processIndex(index3)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19095].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19113].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N84613 - 19077 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,&amp;gt;,this.gdUtil.SceneWindowWidth(),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19077].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19095].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19113].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N84613 - 19077 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,&amp;gt;,this.gdUtil.SceneWindowWidth(),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19077].processGD(gameLayerArray)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19095].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19113].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N84613 - 19077 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,&amp;gt;,this.gdUtil.SceneWindowWidth(),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19077].processReleased()) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19095].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19113].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19072GDNode NODE_19072 = new GD19072GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19652 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19652GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19652GDNode() {
            super(19652);
        }

        //Event nodeId=N85188 - 19652 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
        private final String EVENT_AS_STRING_19652 = 'Event - nodeId=N85188 - 19652 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Skip - IsCursorOnObject/SourisSurObjet for process() as it can only be called from processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput)
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Skip - IsCursorOnObject/SourisSurObjet for process() as it can only be called from processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput)
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85193 - 19657 type=SourisSurObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,,yes,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19657].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19676].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85193 - 19657 type=SourisSurObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,,yes,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19657].processGD(gameLayerArray)) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19676].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85193 - 19657 type=SourisSurObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,,yes,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19657].processReleased()) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19676].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19652GDNode NODE_19652 = new GD19652GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19743 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19743GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19743GDNode() {
            super(19743);
        }

        //Event nodeId=N85279 - 19743 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
        private final String EVENT_AS_STRING_19743 = 'Event - nodeId=N85279 - 19743 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N85284 - 19748 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&lt;,this.gdUtil.SceneWindowWidth(),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19748].process()) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19766].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N85284 - 19748 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&lt;,this.gdUtil.SceneWindowWidth(),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19748].processIndex(index3)) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19766].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85284 - 19748 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&lt;,this.gdUtil.SceneWindowWidth(),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19748].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19766].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85284 - 19748 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&lt;,this.gdUtil.SceneWindowWidth(),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19748].processGD(gameLayerArray)) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19766].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85284 - 19748 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&lt;,this.gdUtil.SceneWindowWidth(),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19748].processReleased()) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19766].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19743GDNode NODE_19743 = new GD19743GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19810 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19810GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19810GDNode() {
            super(19810);
        }

        //Event nodeId=N85346 - 19810 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
        private final String EVENT_AS_STRING_19810 = 'Event - nodeId=N85346 - 19810 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N85351 - 19815 type=NbObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19815].process()) {
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19833].processCreate();
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19855].process();
                //Action nodeId=N85369 - 19833 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null) / 2) - 4,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(),,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19833].processEnd();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N85351 - 19815 type=NbObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19815].processIndex(index3)) {
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19833].processCreate();
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19855].processIndex(index3);
                //Action nodeId=N85369 - 19833 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null) / 2) - 4,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(),,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19833].processEnd();
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85351 - 19815 type=NbObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19815].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19833].processCreate();
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19855].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action nodeId=N85369 - 19833 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null) / 2) - 4,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(),,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19833].processEnd();
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85351 - 19815 type=NbObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19815].processGD(gameLayerArray)) {
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processGD(gameLayerArray);
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19833].processGD(this.gameGlobals.@tempGameLayerArray);
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19855].processGD(gameLayerArray);
                //Action nodeId=N85369 - 19833 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null) / 2) - 4,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(),,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19833].processEnd();
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85351 - 19815 type=NbObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19815].processReleased()) {
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19855].processReleased();
                //Action nodeId=N85369 - 19833 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null) / 2) - 4,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(),,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19833].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19810GDNode NODE_19810 = new GD19810GDNode();

    //BuiltinCommonInstructions::Group - //nodeId=19883 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19883GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19883GDNode() {
            super(19883);
        }

        //Event nodeId=N85419 - 19883 position=16 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
        private final String EVENT_AS_STRING_19883 = 'Event - nodeId=N85419 - 19883 position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=';

        //BuiltinCommonInstructions::Group - //name=Player using keyboard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_19883, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_19883, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_19883 + "motion", this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_GD_19883, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //this.logUtil.putF(EVENT_AS_STRING_19883 + "release, this, this.globals.PROCESS_RELEASE);
            return true;
        }

    }

    public GD19883GDNode NODE_19883 = new GD19883GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=20030 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20030GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20030GDNode() {
            super(20030);
        }

        //Event nodeId=N85566 - 20030 position=19 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_20030 = 'Event - nodeId=N85566 - 20030 position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Skip - Key Input condition for process() as it can only be called from GDGameInputProcessor, but probably should not be
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Skip - Key Input condition for process() as it can only be called from GDGameInputProcessor, but probably should not be
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85571 - 20035 type=KeyFromTextPressed inverted= parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.</xsl:text><xsl:value-of select="$symbolplayer_hold_num0_key"/><xsl:text>),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20035].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20049].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85571 - 20035 type=KeyFromTextPressed inverted= parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.</xsl:text><xsl:value-of select="$symbolplayer_hold_num0_key"/><xsl:text>),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20035].processGD(gameLayerArray)) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20049].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85571 - 20035 type=KeyFromTextPressed inverted= parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.</xsl:text><xsl:value-of select="$symbolplayer_hold_num0_key"/><xsl:text>),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20035].processReleased()) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20049].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD20030GDNode NODE_20030 = new GD20030GDNode();

    //BuiltinCommonInstructions::Group - //nodeId=20121 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20121GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20121GDNode() {
            super(20121);
        }

        //Event nodeId=N85657 - 20121 position=20 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
        private final String EVENT_AS_STRING_20121 = 'Event - nodeId=N85657 - 20121 position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=';

        //BuiltinCommonInstructions::Group - //name=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>s - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_20121, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_20121, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_20121 + "motion", this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_GD_20121, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //this.logUtil.putF(EVENT_AS_STRING_20121 + "release, this, this.globals.PROCESS_RELEASE);
            return true;
        }

    }

    public GD20121GDNode NODE_20121 = new GD20121GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=20144 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20144GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20144GDNode() {
            super(20144);
        }

        //Event nodeId=N85680 - 20144 position=21 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_20144 = 'Event - nodeId=N85680 - 20144 position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //CollisionNP - include params
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20149].process()) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20168].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20182].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20196].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //ModVarGlobal - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20214].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20232].processGD(this.gameGlobals.@tempGameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N85685 - 20149 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20149].processIndex(index3)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20168].processIndex(index3);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20182].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20196].processIndex(index3);
                //Action - //ModVarGlobal - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20214].processIndex(index3);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20232].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85685 - 20149 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20149].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20168].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20182].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20196].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarGlobal - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20214].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20232].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85685 - 20149 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20149].processGD(gameLayerArray)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20168].processGD(gameLayerArray);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20182].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20196].processGD(gameLayerArray);
                //Action - //ModVarGlobal - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20214].processGD(gameLayerArray);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20232].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85685 - 20149 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20149].processReleased()) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20168].processReleased();
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20182].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20196].processReleased();
                //Action - //ModVarGlobal - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20214].processReleased();
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20232].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD20144GDNode NODE_20144 = new GD20144GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=20354 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20354GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20354GDNode() {
            super(20354);
        }

        //Event nodeId=N85890 - 20354 position=23 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_20354 = 'Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //CollisionNP - include params
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20359].process()) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20378].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20392].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20406].processGD(this.gameGlobals.@tempGameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N85895 - 20359 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20359].processIndex(index3)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20378].processIndex(index3);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20392].processIndex(index3);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20406].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85895 - 20359 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20359].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20378].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20392].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20406].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85895 - 20359 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20359].processGD(gameLayerArray)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20378].processGD(gameLayerArray);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20392].processGD(gameLayerArray);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20406].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85895 - 20359 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20359].processReleased()) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20378].processReleased();
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20392].processReleased();
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20406].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD20354GDNode NODE_20354 = new GD20354GDNode();

    //BuiltinCommonInstructions::ForEach - //nodeId=20432 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20432GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20432GDNode() {
            super(20432);
        }

        //Event nodeId=N85968 - 20432 position=24 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> disable= totalRecursions=0 object=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>
        private final String EVENT_AS_STRING_20432 = 'Event - nodeId=N85968 - 20432 position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=';

        //BuiltinCommonInstructions::ForEach - //object=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> - //orderBy= - //order=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_20432, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_20432 + "motion", this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_20432, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        public void processList(final BasicArrayList gdGameLayerList) throws Exception {
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
            //while instead of for since the index is changed in the loop
            int index = 0;
            while (index &lt; gdGameLayerList.size()) {
                final int initialSize = gdGameLayerList.size();
                </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                //id=15489
                this.gameGlobals.@tempGameLayerArray[9] = </xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayer;
                //Action - //MettreY - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20437].processGD(this.gameGlobals.@tempGameLayerArray);
                //Event nodeId=N85991 - 20455 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20455].processGD(this.gameGlobals.@tempGameLayerArray);
                if (initialSize &gt; gdGameLayerList.size()) {
                    index--;
                }
                index++;
            }
        }

    }

    public GD20432GDNode NODE_20432 = new GD20432GDNode();

    //BuiltinCommonInstructions::ForEach - //nodeId=20520 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20520GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20520GDNode() {
            super(20520);
        }

        //Event nodeId=N86056 - 20520 position=26 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> disable= totalRecursions=0 object=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>
        private final String EVENT_AS_STRING_20520 = 'Event - nodeId=N86056 - 20520 position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=';

        //BuiltinCommonInstructions::ForEach - //object=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> - //orderBy= - //order=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_20520, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_20520 + "motion", this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_20520, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        public void processList(final BasicArrayList gdGameLayerList) throws Exception {
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
            //while instead of for since the index is changed in the loop
            int index = 0;
            while (index &lt; gdGameLayerList.size()) {
                final int initialSize = gdGameLayerList.size();
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                //id=16192
                this.gameGlobals.@tempGameLayerArray[16] = </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayer;
                //Action - //MettreY - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20525].processGD(this.gameGlobals.@tempGameLayerArray);
                //Event nodeId=N86079 - 20543 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20543].processGD(this.gameGlobals.@tempGameLayerArray);
                if (initialSize &gt; gdGameLayerList.size()) {
                    index--;
                }
                index++;
            }
        }

    }

    public GD20520GDNode NODE_20520 = new GD20520GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=20543 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20543GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20543GDNode() {
            super(20543);
        }

        //Event nodeId=N86079 - 20543 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
        private final String EVENT_AS_STRING_20543 = 'Event - nodeId=N86079 - 20543 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N86084 - 20548 type=PosY inverted= parameters=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,&amp;gt;,this.gdUtil.SceneWindowHeight(),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20548].process()) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20566].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20580].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N86084 - 20548 type=PosY inverted= parameters=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,&amp;gt;,this.gdUtil.SceneWindowHeight(),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20548].processIndex(index3)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20566].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20580].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N86084 - 20548 type=PosY inverted= parameters=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,&amp;gt;,this.gdUtil.SceneWindowHeight(),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20548].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20566].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20580].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N86084 - 20548 type=PosY inverted= parameters=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,&amp;gt;,this.gdUtil.SceneWindowHeight(),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20548].processGD(gameLayerArray)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20566].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20580].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N86084 - 20548 type=PosY inverted= parameters=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,&amp;gt;,this.gdUtil.SceneWindowHeight(),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20548].processReleased()) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20566].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20580].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD20543GDNode NODE_20543 = new GD20543GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=20603 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20603GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20603GDNode() {
            super(20603);
        }

        //Event nodeId=N86139 - 20603 position=27 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_20603 = 'Event - nodeId=N86139 - 20603 position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //CollisionNP - include params
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20608].process()) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20627].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20641].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20655].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20673].processGD(this.gameGlobals.@tempGameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N86144 - 20608 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20608].processIndex(index3)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20627].processIndex(index3);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20641].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20655].processIndex(index3);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20673].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N86144 - 20608 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20608].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20627].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20641].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20655].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20673].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N86144 - 20608 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20608].processGD(gameLayerArray)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20627].processGD(gameLayerArray);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20641].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20655].processGD(gameLayerArray);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20673].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N86144 - 20608 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20608].processReleased()) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20627].processReleased();
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20641].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20655].processReleased();
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20673].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD20603GDNode NODE_20603 = new GD20603GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=20722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20722GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20722GDNode() {
            super(20722);
        }

        //Event nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_20722 = 'Event - nodeId=N86258 - 20722 position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N86263 - 20727 type=Timer inverted= parameters=,15,</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>r,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20727].process()) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20744].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N86263 - 20727 type=Timer inverted= parameters=,15,</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>r,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20727].processIndex(index3)) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20744].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N86263 - 20727 type=Timer inverted= parameters=,15,</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>r,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20727].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20744].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N86263 - 20727 type=Timer inverted= parameters=,15,</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>r,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20727].processGD(gameLayerArray)) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20744].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N86263 - 20727 type=Timer inverted= parameters=,15,</xsl:text><xsl:value-of select="$symbolUFOTime"/><xsl:text>r,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20727].processReleased()) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20744].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD20722GDNode NODE_20722 = new GD20722GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=20744 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20744GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20744GDNode() {
            super(20744);
        }

        //Event nodeId=N86280 - 20744 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
        private final String EVENT_AS_STRING_20744 = 'Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N86285 - 20749 type=NbObjet inverted= parameters=UFO,&lt;,1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20749].process()) {
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20767].processCreate();
                //params=UFOGameLayer1,UFOGameLayer1,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20789].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action nodeId=N86303 - 20767 type=Create inverted= parameters=,UFO,0,30,,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20767].processEnd();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N86285 - 20749 type=NbObjet inverted= parameters=UFO,&lt;,1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20749].processIndex(index3)) {
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20767].processCreate();
                //params=UFOGameLayer1,UFOGameLayer1,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20789].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action nodeId=N86303 - 20767 type=Create inverted= parameters=,UFO,0,30,,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20767].processEnd();
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N86285 - 20749 type=NbObjet inverted= parameters=UFO,&lt;,1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20749].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20767].processCreate();
                //params=UFOGameLayer1,UFOGameLayer1,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20789].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action nodeId=N86303 - 20767 type=Create inverted= parameters=,UFO,0,30,,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20767].processEnd();
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N86285 - 20749 type=NbObjet inverted= parameters=UFO,&lt;,1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20749].processGD(gameLayerArray)) {
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processGD(gameLayerArray);
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20767].processGD(this.gameGlobals.@tempGameLayerArray);
                //params=gameLayerArray, UFOGameLayer1,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20789].processGD(gameLayerArray);
                //Action nodeId=N86303 - 20767 type=Create inverted= parameters=,UFO,0,30,,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20767].processEnd();
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N86285 - 20749 type=NbObjet inverted= parameters=UFO,&lt;,1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20749].processReleased()) {
                //params=UFOGameLayer1,UFOGameLayer1,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20789].processReleased();
                //Action nodeId=N86303 - 20767 type=Create inverted= parameters=,UFO,0,30,,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20767].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD20744GDNode NODE_20744 = new GD20744GDNode();

    //BuiltinCommonInstructions::Group - //nodeId=20991 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20991GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20991GDNode() {
            super(20991);
        }

        //Event nodeId=N86527 - 20991 position=32 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
        private final String EVENT_AS_STRING_20991 = 'Event - nodeId=N86527 - 20991 position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=';

        //BuiltinCommonInstructions::Group - //name=All Enemies dead?  Load </xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text> again, or Phase2, 3 etc if you have more :) - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_20991, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_20991, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_20991 + "motion", this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_GD_20991, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //this.logUtil.putF(EVENT_AS_STRING_20991 + "release, this, this.globals.PROCESS_RELEASE);
            return true;
        }

    }

    public GD20991GDNode NODE_20991 = new GD20991GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=21014 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD21014GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD21014GDNode() {
            super(21014);
        }

        //Event nodeId=N86550 - 21014 position=33 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_21014 = 'Event - nodeId=N86550 - 21014 position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N86555 - 21019 type=NbObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,=,0,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21019].process()) {
                //Action - //Scene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21037].process();
                //Action - //SetNumberVariable - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21053].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N86555 - 21019 type=NbObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,=,0,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21019].processIndex(index3)) {
                //Action - //Scene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21037].processIndex(index3);
                //Action - //SetNumberVariable - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21053].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N86555 - 21019 type=NbObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,=,0,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21019].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //Scene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21037].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //SetNumberVariable - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21053].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N86555 - 21019 type=NbObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,=,0,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21019].processGD(gameLayerArray)) {
                //Action - //Scene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21037].processGD(gameLayerArray);
                //Action - //SetNumberVariable - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21053].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N86555 - 21019 type=NbObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,=,0,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21019].processReleased()) {
                //Action - //Scene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21037].processReleased();
                //Action - //SetNumberVariable - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21053].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD21014GDNode NODE_21014 = new GD21014GDNode();

    //BuiltinCommonInstructions::Group - //nodeId=21072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD21072GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD21072GDNode() {
            super(21072);
        }

        //Event nodeId=N86608 - 21072 position=34 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
        private final String EVENT_AS_STRING_21072 = 'Event - nodeId=N86608 - 21072 position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=';

        //BuiltinCommonInstructions::Group - //name=Update GUI - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_21072, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_21072, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_21072 + "motion", this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_GD_21072, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //this.logUtil.putF(EVENT_AS_STRING_21072 + "release, this, this.globals.PROCESS_RELEASE);
            return true;
        }

    }

    public GD21072GDNode NODE_21072 = new GD21072GDNode();

    //BuiltinCommonInstructions::Comment - //nodeId=21142 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD21142GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD21142GDNode() {
            super(21142);
        }

    }

    public GD21142GDNode NODE_21142 = new GD21142GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=21172 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD21172GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD21172GDNode() {
            super(21172);
        }

        //Event nodeId=N86708 - 21172 position=38 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_21172 = 'Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21177].process();
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21177].processIndex(index3);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21177].processMotion(motionGestureEvent, lastMotionGestureInput);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21177].processGD(gameLayerArray);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21177].processReleased();
            return false;
        }

    }

    public GD21172GDNode NODE_21172 = new GD21172GDNode();

    //BuiltinCommonInstructions::Group - //nodeId=21241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD21241GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD21241GDNode() {
            super(21241);
        }

        //Event nodeId=N86777 - 21241 position=39 type=BuiltinCommonInstructions::Group disable=true totalRecursions=0
        private final String EVENT_AS_STRING_21241 = 'Event - nodeId=N86777 - 21241 position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true';

    }

    public GD21241GDNode NODE_21241 = new GD21241GDNode();

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 0 and $partition = 1"><xsl:text>/* Generated Code Do Not Modify */
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//selectedNodeIdSet=7
@groovy.transform.CompileStatic
public class GD0BuiltIn1GDNodes {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static final GD0BuiltIn1GDNodes getInstance() {
        if (GD0BuiltIn1GDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0BuiltIn1GDNodes.instance = new GD0BuiltIn1GDNodes();
        }
        return ((GD0BuiltIn1GDNodes) GD0BuiltIn1GDNodes.instance);
    }

    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

    private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

    public GD0BuiltIn1GDNodes() {
    }

    //BuiltinCommonInstructions::Comment - //nodeId=17356 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17356GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17356GDNode() {
            super(17356);
        }

    }

    public GD17356GDNode NODE_17356 = new GD17356GDNode();

    //BuiltinCommonInstructions::Comment - //nodeId=17386 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17386GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17386GDNode() {
            super(17386);
        }

    }

    public GD17386GDNode NODE_17386 = new GD17386GDNode();

    //BuiltinCommonInstructions::ForEach - //nodeId=17416 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17416GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17416GDNode() {
            super(17416);
        }

        //Event nodeId=N82952 - 17416 position=3 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> disable= totalRecursions=1 object=</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>
        private final String EVENT_AS_STRING_17416 = 'Event - nodeId=N82952 - 17416 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=';

        //BuiltinCommonInstructions::ForEach - //object=</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> - //orderBy= - //order=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_17416, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_17416 + "motion", this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_17416, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        public void processList(final BasicArrayList gdGameLayerList) throws Exception {
            GDGameLayer </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer;
            //while instead of for since the index is changed in the loop
            int index = 0;
            while (index &lt; gdGameLayerList.size()) {
                final int initialSize = gdGameLayerList.size();
                </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                //id=15610
                this.gameGlobals.@tempGameLayerArray[10] = </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer;
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17421].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //SetY - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17439].processGD(this.gameGlobals.@tempGameLayerArray);
                if (initialSize &gt; gdGameLayerList.size()) {
                    index--;
                }
                index++;
            }
        }

    }

    public GD17416GDNode NODE_17416 = new GD17416GDNode();

    //BuiltinCommonInstructions::ForEach - //nodeId=17506 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17506GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17506GDNode() {
            super(17506);
        }

        //Event nodeId=N83042 - 17506 position=5 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> disable= totalRecursions=1 object=</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>
        private final String EVENT_AS_STRING_17506 = 'Event - nodeId=N83042 - 17506 position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=';

        //BuiltinCommonInstructions::ForEach - //object=</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> - //orderBy= - //order=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_17506, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_17506 + "motion", this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_17506, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        public void processList(final BasicArrayList gdGameLayerList) throws Exception {
            GDGameLayer </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer;
            //while instead of for since the index is changed in the loop
            int index = 0;
            while (index &lt; gdGameLayerList.size()) {
                final int initialSize = gdGameLayerList.size();
                </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                //id=15789
                this.gameGlobals.@tempGameLayerArray[12] = </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer;
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17511].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //SetY - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17529].processGD(this.gameGlobals.@tempGameLayerArray);
                if (initialSize &gt; gdGameLayerList.size()) {
                    index--;
                }
                index++;
            }
        }

    }

    public GD17506GDNode NODE_17506 = new GD17506GDNode();

    //BuiltinCommonInstructions::Comment - //nodeId=17596 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17596GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17596GDNode() {
            super(17596);
        }

    }

    public GD17596GDNode NODE_17596 = new GD17596GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=17626 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17626GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17626GDNode() {
            super(17626);
        }

        //Event nodeId=N83162 - 17626 position=8 type=BuiltinCommonInstructions::Standard disable=true totalRecursions=1
        private final String EVENT_AS_STRING_17626 = 'Event - nodeId=N83162 - 17626 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true';

    }

    public GD17626GDNode NODE_17626 = new GD17626GDNode();

    //BuiltinCommonInstructions::Comment - //nodeId=17658 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17658GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17658GDNode() {
            super(17658);
        }

    }

    public GD17658GDNode NODE_17658 = new GD17658GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=17688 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17688GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17688GDNode() {
            super(17688);
        }

        //Event nodeId=N83224 - 17688 position=10 type=BuiltinCommonInstructions::Standard disable=true totalRecursions=1
        private final String EVENT_AS_STRING_17688 = 'Event - nodeId=N83224 - 17688 position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true';

    }

    public GD17688GDNode NODE_17688 = new GD17688GDNode();

    //BuiltinCommonInstructions::ForEach - //nodeId=17859 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17859GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17859GDNode() {
            super(17859);
        }

        //Event nodeId=N83395 - 17859 position=1 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> disable= totalRecursions=2 object=</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>
        private final String EVENT_AS_STRING_17859 = 'Event - nodeId=N83395 - 17859 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=';

        //BuiltinCommonInstructions::ForEach - //object=</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> - //orderBy= - //order=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_17859, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_17859 + "motion", this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_17859, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        public void processList(final BasicArrayList gdGameLayerList) throws Exception {
            GDGameLayer </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer;
            //while instead of for since the index is changed in the loop
            int index = 0;
            while (index &lt; gdGameLayerList.size()) {
                final int initialSize = gdGameLayerList.size();
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                //id=15419
                this.gameGlobals.@tempGameLayerArray[8] = </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer;
                //Action - //ResizableCapability::ResizableBehavior::SetSize - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17864].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //ScalableCapability::ScalableBehavior::SetValue - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17885].processGD(this.gameGlobals.@tempGameLayerArray);
                if (initialSize &gt; gdGameLayerList.size()) {
                    index--;
                }
                index++;
            }
        }

    }

    public GD17859GDNode NODE_17859 = new GD17859GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=17956 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17956GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17956GDNode() {
            super(17956);
        }

        //Event nodeId=N83492 - 17956 position=13 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
        private final String EVENT_AS_STRING_17956 = 'Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N83497 - 17961 type=VarScene inverted= parameters=invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,9,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17961].process()) {
                //Events only - //Event - //BuiltinCommonInstructions::While - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17979].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N83497 - 17961 type=VarScene inverted= parameters=invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,9,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17961].processIndex(index3)) {
                //Events only - //Event - //BuiltinCommonInstructions::While - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17979].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N83497 - 17961 type=VarScene inverted= parameters=invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,9,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17961].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Events only - //Event - //BuiltinCommonInstructions::While - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17979].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N83497 - 17961 type=VarScene inverted= parameters=invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,9,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17961].processGD(gameLayerArray)) {
                //Events only - //Event - //BuiltinCommonInstructions::While - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17979].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N83497 - 17961 type=VarScene inverted= parameters=invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,9,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17961].processReleased()) {
                //Events only - //Event - //BuiltinCommonInstructions::While - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17979].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD17956GDNode NODE_17956 = new GD17956GDNode();

    //BuiltinCommonInstructions::While - //nodeId=17979 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD17979GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD17979GDNode() {
            super(17979);
        }

        //Event nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable=
        private final GDStrings gdStrings = GDStrings.getInstance();

        //Event nodeId=N83515 - 17979 position=1 type=BuiltinCommonInstructions::While disable= totalRecursions=2
        private final String EVENT_AS_STRING_17979 = 'Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable=';

        private long iterationTotal;

        //BuiltinCommonInstructions::While - //whileConditionsTotal=1 - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //whileConditions - //VarScene - call
            this.@iterationTotal = 0;
            while (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17981].process()) {
                this.iterationTotal++;
                if (this.iterationTotal % 10000 == 0) {
                    this.@logUtil.putF(this.EVENT_AS_STRING_17979 + this.gdStrings.@LONG_RUNNING_WHILE_LOOP + this.iterationTotal, this, this.@commonStrings.@PROCESS);
                }
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18005].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18005].processCreate();
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18027].process();
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18045].processCreate();
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18067].process();
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18085].processCreate();
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18107].process();
                //Action nodeId=N83541 - 18005 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>,this.gdUtil.Variable(this.globals.invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64,24,,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18005].processEnd();
                //Action nodeId=N83581 - 18045 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>,this.gdUtil.Variable(this.globals.invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64,88,,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18045].processEnd();
                //Action nodeId=N83621 - 18085 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>,this.gdUtil.Variable(this.globals.invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64,152,,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18085].processEnd();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //whileConditions - //VarScene - call
            this.@iterationTotal = 0;
            while (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17981].processIndex(index3)) {
                this.iterationTotal++;
                if (this.iterationTotal % 10000 == 0) {
                    this.@logUtil.putF(this.EVENT_AS_STRING_17979 + this.gdStrings.@LONG_RUNNING_WHILE_LOOP + this.iterationTotal, this, this.@commonStrings.@PROCESS);
                }
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18005].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18005].processCreate();
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18027].processIndex(index3);
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18045].processCreate();
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18067].processIndex(index3);
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18085].processCreate();
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18107].processIndex(index3);
                //Action nodeId=N83541 - 18005 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>,this.gdUtil.Variable(this.globals.invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64,24,,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18005].processEnd();
                //Action nodeId=N83581 - 18045 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>,this.gdUtil.Variable(this.globals.invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64,88,,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18045].processEnd();
                //Action nodeId=N83621 - 18085 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>,this.gdUtil.Variable(this.globals.invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64,152,,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18085].processEnd();
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //whileConditions - //VarScene - call
            this.@iterationTotal = 0;
            while (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17981].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                this.iterationTotal++;
                if (this.iterationTotal % 10000 == 0) {
                    this.@logUtil.putF(this.EVENT_AS_STRING_17979 + this.gdStrings.@LONG_RUNNING_WHILE_LOOP + this.iterationTotal, this, this.@commonStrings.@PROCESS);
                }
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18005].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18005].processCreate();
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18027].processMotion(motionGestureEvent, lastMotionGestureInput);
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18045].processCreate();
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18067].processMotion(motionGestureEvent, lastMotionGestureInput);
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18085].processCreate();
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18107].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action nodeId=N83541 - 18005 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>,this.gdUtil.Variable(this.globals.invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64,24,,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18005].processEnd();
                //Action nodeId=N83581 - 18045 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>,this.gdUtil.Variable(this.globals.invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64,88,,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18045].processEnd();
                //Action nodeId=N83621 - 18085 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>,this.gdUtil.Variable(this.globals.invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64,152,,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18085].processEnd();
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //whileConditions - //VarScene - call
            this.@iterationTotal = 0;
            while (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17981].processGD(gameLayerArray)) {
                this.iterationTotal++;
                if (this.iterationTotal % 10000 == 0) {
                    this.@logUtil.putF(this.EVENT_AS_STRING_17979 + this.gdStrings.@LONG_RUNNING_WHILE_LOOP + this.iterationTotal, this, this.@commonStrings.@PROCESS);
                }
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18005].processGD(gameLayerArray);
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18005].processGD(this.gameGlobals.@tempGameLayerArray);
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18027].processGD(gameLayerArray);
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processGD(gameLayerArray);
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18045].processGD(this.gameGlobals.@tempGameLayerArray);
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18067].processGD(gameLayerArray);
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processGD(gameLayerArray);
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18085].processGD(this.gameGlobals.@tempGameLayerArray);
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18107].processGD(gameLayerArray);
                //Action nodeId=N83541 - 18005 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>,this.gdUtil.Variable(this.globals.invader1</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64,24,,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18005].processEnd();
                //Action nodeId=N83581 - 18045 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>,this.gdUtil.Variable(this.globals.invader2</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64,88,,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18045].processEnd();
                //Action nodeId=N83621 - 18085 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>,this.gdUtil.Variable(this.globals.invader3</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) * 64,152,,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18085].processEnd();
            }
            return true;
        }

    }

    public GD17979GDNode NODE_17979 = new GD17979GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=18127 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD18127GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD18127GDNode() {
            super(18127);
        }

        //Event nodeId=N83663 - 18127 position=14 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
        private final String EVENT_AS_STRING_18127 = 'Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Action - //ModVarGlobalTxt - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18132].process();
            //Action - //ModVarGlobalTxt - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18150].process();
            //Action - //ModVarGlobalTxt - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18168].process();
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Action - //ModVarGlobalTxt - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18132].processIndex(index3);
            //Action - //ModVarGlobalTxt - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18150].processIndex(index3);
            //Action - //ModVarGlobalTxt - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18168].processIndex(index3);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Action - //ModVarGlobalTxt - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18132].processMotion(motionGestureEvent, lastMotionGestureInput);
            //Action - //ModVarGlobalTxt - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18150].processMotion(motionGestureEvent, lastMotionGestureInput);
            //Action - //ModVarGlobalTxt - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18168].processMotion(motionGestureEvent, lastMotionGestureInput);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Action - //ModVarGlobalTxt - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18132].processGD(gameLayerArray);
            //Action - //ModVarGlobalTxt - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18150].processGD(gameLayerArray);
            //Action - //ModVarGlobalTxt - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18168].processGD(gameLayerArray);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Action - //ModVarGlobalTxt - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18132].processReleased();
            //Action - //ModVarGlobalTxt - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18150].processReleased();
            //Action - //ModVarGlobalTxt - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18168].processReleased();
            return false;
        }

    }

    public GD18127GDNode NODE_18127 = new GD18127GDNode();

    //BuiltinCommonInstructions::Group - //nodeId=18188 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD18188GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD18188GDNode() {
            super(18188);
        }

        //Event nodeId=N83724 - 18188 position=3 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
        private final String EVENT_AS_STRING_18188 = 'Event - nodeId=N83724 - 18188 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=';

        //BuiltinCommonInstructions::Group - //name=Invaders - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_18188, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_18188, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_18188 + "motion", this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_GD_18188, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //this.logUtil.putF(EVENT_AS_STRING_18188 + "release, this, this.globals.PROCESS_RELEASE);
            return true;
        }

    }

    public GD18188GDNode NODE_18188 = new GD18188GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=18375 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD18375GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD18375GDNode() {
            super(18375);
        }

        //Event nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_18375 = 'Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N83916 - 18380 type=Timer inverted= parameters=,this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>),</xsl:text><xsl:value-of select="$symbolInvaderTimer"/><xsl:text>,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18380].process()) {
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18397].process();
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18551].process();
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18711].process();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18890].process();
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18965].process();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19166].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N83916 - 18380 type=Timer inverted= parameters=,this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>),</xsl:text><xsl:value-of select="$symbolInvaderTimer"/><xsl:text>,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18380].processIndex(index3)) {
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18397].processIndex(index3);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18551].processIndex(index3);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18711].processIndex(index3);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18890].processIndex(index3);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18965].processIndex(index3);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19166].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N83916 - 18380 type=Timer inverted= parameters=,this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>),</xsl:text><xsl:value-of select="$symbolInvaderTimer"/><xsl:text>,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18380].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18397].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18551].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18711].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18890].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18965].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19166].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N83916 - 18380 type=Timer inverted= parameters=,this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>),</xsl:text><xsl:value-of select="$symbolInvaderTimer"/><xsl:text>,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18380].processGD(gameLayerArray)) {
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18397].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18551].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18711].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18890].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18965].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19166].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N83916 - 18380 type=Timer inverted= parameters=,this.gdUtil.Variable(this.globals.</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>) / this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text><xsl:value-of select="$symboldefaultDenominator"/><xsl:text>),</xsl:text><xsl:value-of select="$symbolInvaderTimer"/><xsl:text>,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18380].processReleased()) {
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18397].processReleased();
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18551].processReleased();
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18711].processReleased();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18890].processReleased();
                //Events only - //Event - //BuiltinCommonInstructions::ForEach - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18965].processReleased();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19166].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD18375GDNode NODE_18375 = new GD18375GDNode();

    //BuiltinCommonInstructions::ForEach - //nodeId=18397 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD18397GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD18397GDNode() {
            super(18397);
        }

        //Event nodeId=N83933 - 18397 position=1 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> disable= totalRecursions=1 object=</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>
        private final String EVENT_AS_STRING_18397 = 'Event - nodeId=N83933 - 18397 position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=';

        //BuiltinCommonInstructions::ForEach - //object=</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> - //orderBy= - //order=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_18397, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_18397 + "motion", this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_18397, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        public void processList(final BasicArrayList gdGameLayerList) throws Exception {
            GDGameLayer </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer;
            //while instead of for since the index is changed in the loop
            int index = 0;
            while (index &lt; gdGameLayerList.size()) {
                final int initialSize = gdGameLayerList.size();
                </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                //id=14981
                this.gameGlobals.@tempGameLayerArray[4] = </xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayer;
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18402].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //MettreY - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18420].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18438].processGD(this.gameGlobals.@tempGameLayerArray);
                //Event nodeId=N83992 - 18456 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18456].processGD(this.gameGlobals.@tempGameLayerArray);
                if (initialSize &gt; gdGameLayerList.size()) {
                    index--;
                }
                index++;
            }
        }

    }

    public GD18397GDNode NODE_18397 = new GD18397GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=18456 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD18456GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD18456GDNode() {
            super(18456);
        }

        //Event nodeId=N83992 - 18456 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
        private final String EVENT_AS_STRING_18456 = 'Event - nodeId=N83992 - 18456 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18461].process();
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18461].processIndex(index3);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18461].processMotion(motionGestureEvent, lastMotionGestureInput);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18461].processGD(gameLayerArray);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And inverted= parameters=
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18461].processReleased();
            return false;
        }

    }

    public GD18456GDNode NODE_18456 = new GD18456GDNode();

    //BuiltinCommonInstructions::Comment - //nodeId=18935 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD18935GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD18935GDNode() {
            super(18935);
        }

    }

    public GD18935GDNode NODE_18935 = new GD18935GDNode();

    //BuiltinCommonInstructions::ForEach - //nodeId=18965 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD18965GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD18965GDNode() {
            super(18965);
        }

        //Event nodeId=N84501 - 18965 position=6 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> disable= totalRecursions=1 object=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>
        private final String EVENT_AS_STRING_18965 = 'Event - nodeId=N84501 - 18965 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=';

        //BuiltinCommonInstructions::ForEach - //object=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> - //orderBy= - //order=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_18965, this, this.commonStrings.PROCESS);
            final int size3 = this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.size();
            for (int index3 = 0; index3 &lt; size3; index3++) {
                final BasicArrayList gdGameLayerList = ((BasicArrayList) this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.get(index3));
                this.processList(gdGameLayerList);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_18965 + "motion", this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_18965, this, this.commonStrings.PROCESS);
            final int size3 = this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.size();
            for (int index3 = 0; index3 &lt; size3; index3++) {
                final BasicArrayList gdGameLayerList = ((BasicArrayList) this.globals.@</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayerListOfList.get(index3));
                this.processList(gdGameLayerList);
            }
            return true;
        }

        public void processList(final BasicArrayList gdGameLayerList) throws Exception {
            GDGameLayer </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer;
            //while instead of for since the index is changed in the loop
            int index = 0;
            while (index &lt; gdGameLayerList.size()) {
                final int initialSize = gdGameLayerList.size();
                </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                //id=14644
                this.gameGlobals.@tempGameLayerArray[0] = </xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>GDGameLayer;
                //Event nodeId=N84506 - 18970 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18970].processGD(this.gameGlobals.@tempGameLayerArray);
                //Event nodeId=N84608 - 19072 position=2 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19072].processGD(this.gameGlobals.@tempGameLayerArray);
                if (initialSize &gt; gdGameLayerList.size()) {
                    index--;
                }
                index++;
            }
        }

    }

    public GD18965GDNode NODE_18965 = new GD18965GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19029 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19029GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19029GDNode() {
            super(19029);
        }

        //Event nodeId=N84565 - 19029 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=3
        private final String EVENT_AS_STRING_19029 = 'Event - nodeId=N84565 - 19029 position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N84570 - 19034 type=VarScene inverted= parameters=</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>,&amp;gt;,0.1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19034].process()) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19052].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N84570 - 19034 type=VarScene inverted= parameters=</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>,&amp;gt;,0.1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19034].processIndex(index3)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19052].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N84570 - 19034 type=VarScene inverted= parameters=</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>,&amp;gt;,0.1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19034].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19052].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N84570 - 19034 type=VarScene inverted= parameters=</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>,&amp;gt;,0.1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19034].processGD(gameLayerArray)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19052].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N84570 - 19034 type=VarScene inverted= parameters=</xsl:text><xsl:value-of select="$symboldelayNominator"/><xsl:text>,&amp;gt;,0.1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19034].processReleased()) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19052].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19029GDNode NODE_19029 = new GD19029GDNode();

    //BuiltinCommonInstructions::Comment - //nodeId=19136 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19136GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19136GDNode() {
            super(19136);
        }

    }

    public GD19136GDNode NODE_19136 = new GD19136GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19166 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19166GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19166GDNode() {
            super(19166);
        }

        //Event nodeId=N84702 - 19166 position=8 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
        private final String EVENT_AS_STRING_19166 = 'Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //CollisionNP - include params
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19171].process()) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19190].processGD(this.gameGlobals.@tempGameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N84707 - 19171 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19171].processIndex(index3)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19190].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N84707 - 19171 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19171].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19190].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N84707 - 19171 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19171].processGD(gameLayerArray)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19190].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N84707 - 19171 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19171].processReleased()) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19190].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19166GDNode NODE_19166 = new GD19166GDNode();

    //BuiltinCommonInstructions::Comment - //nodeId=19206 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19206GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19206GDNode() {
            super(19206);
        }

    }

    public GD19206GDNode NODE_19206 = new GD19206GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19236 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19236GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19236GDNode() {
            super(19236);
        }

        //Event nodeId=N84772 - 19236 position=9 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_19236 = 'Event - nodeId=N84772 - 19236 position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N84777 - 19241 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,3,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19241].process()) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19259].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19277].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N84777 - 19241 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,3,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19241].processIndex(index3)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19259].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19277].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N84777 - 19241 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,3,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19241].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19259].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19277].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N84777 - 19241 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,3,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19241].processGD(gameLayerArray)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19259].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19277].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N84777 - 19241 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,3,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19241].processReleased()) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19259].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19277].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19236GDNode NODE_19236 = new GD19236GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19296 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19296GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19296GDNode() {
            super(19296);
        }

        //Event nodeId=N84832 - 19296 position=10 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_19296 = 'Event - nodeId=N84832 - 19296 position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N84837 - 19301 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,7,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19301].process()) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19319].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19337].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N84837 - 19301 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,7,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19301].processIndex(index3)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19319].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19337].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N84837 - 19301 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,7,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19301].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19319].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19337].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N84837 - 19301 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,7,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19301].processGD(gameLayerArray)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19319].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19337].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N84837 - 19301 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,7,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19301].processReleased()) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19319].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19337].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19296GDNode NODE_19296 = new GD19296GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19356 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19356GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19356GDNode() {
            super(19356);
        }

        //Event nodeId=N84892 - 19356 position=11 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_19356 = 'Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N84897 - 19361 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,12,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19361].process()) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19379].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19397].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N84897 - 19361 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,12,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19361].processIndex(index3)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19379].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19397].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N84897 - 19361 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,12,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19361].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19379].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19397].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N84897 - 19361 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,12,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19361].processGD(gameLayerArray)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19379].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19397].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N84897 - 19361 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,12,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19361].processReleased()) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19379].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19397].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19356GDNode NODE_19356 = new GD19356GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19416 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19416GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19416GDNode() {
            super(19416);
        }

        //Event nodeId=N84952 - 19416 position=12 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_19416 = 'Event - nodeId=N84952 - 19416 position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N84957 - 19421 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,18,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19421].process()) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19439].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19457].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N84957 - 19421 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,18,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19421].processIndex(index3)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19439].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19457].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N84957 - 19421 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,18,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19421].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19439].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19457].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N84957 - 19421 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,18,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19421].processGD(gameLayerArray)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19439].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19457].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N84957 - 19421 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,18,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19421].processReleased()) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19439].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19457].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19416GDNode NODE_19416 = new GD19416GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19476 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19476GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19476GDNode() {
            super(19476);
        }

        //Event nodeId=N85012 - 19476 position=13 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_19476 = 'Event - nodeId=N85012 - 19476 position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N85017 - 19481 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,23,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19481].process()) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19499].process();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19517].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N85017 - 19481 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,23,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19481].processIndex(index3)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19499].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19517].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85017 - 19481 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,23,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19481].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19499].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19517].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85017 - 19481 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,23,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19481].processGD(gameLayerArray)) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19499].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19517].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85017 - 19481 type=VarScene inverted= parameters=enemy</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,&lt;,23,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19481].processReleased()) {
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19499].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19517].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19476GDNode NODE_19476 = new GD19476GDNode();

    //BuiltinCommonInstructions::Group - //nodeId=19536 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19536GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19536GDNode() {
            super(19536);
        }

        //Event nodeId=N85072 - 19536 position=14 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
        private final String EVENT_AS_STRING_19536 = 'Event - nodeId=N85072 - 19536 position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=';

        //BuiltinCommonInstructions::Group - //name=Player Input Move - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_19536, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_19536, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_19536 + "motion", this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_GD_19536, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //this.logUtil.putF(EVENT_AS_STRING_19536 + "release, this, this.globals.PROCESS_RELEASE);
            return true;
        }

    }

    public GD19536GDNode NODE_19536 = new GD19536GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19559 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19559GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19559GDNode() {
            super(19559);
        }

        //Event nodeId=N85095 - 19559 position=15 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_19559 = 'Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Skip - MouseButton/SourisBouton, MouseButtonReleased, MouseButtonFromTextPressed for process() as it can only be called from processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput)
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Skip - MouseButton/SourisBouton, MouseButtonReleased for process() as it can only be called from processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput)
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85100 - 19564 type=SourisBouton inverted= parameters=,</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19564].processMotion(motionGestureEvent, lastMotionGestureInput)) {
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
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19652].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19719].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19786].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85100 - 19564 type=SourisBouton inverted= parameters=,</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19564].processGD(gameLayerArray)) {
                //Action - //ShowLayer - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19578].processGD(gameLayerArray);
                //Action - //Show - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19592].processGD(gameLayerArray);
                //Action - //Show - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19606].processGD(gameLayerArray);
                //Action - //Show - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19620].processGD(gameLayerArray);
                //Action - //SetNumberVariable - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19634].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19652].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19719].processGD(gameLayerArray);
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19786].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85100 - 19564 type=SourisBouton inverted= parameters=,</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19564].processReleased()) {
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
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19652].processReleased();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19719].processReleased();
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19786].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19559GDNode NODE_19559 = new GD19559GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19676 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19676GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19676GDNode() {
            super(19676);
        }

        //Event nodeId=N85212 - 19676 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
        private final String EVENT_AS_STRING_19676 = 'Event - nodeId=N85212 - 19676 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N85217 - 19681 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&amp;gt;,50,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19681].process()) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19699].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N85217 - 19681 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&amp;gt;,50,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19681].processIndex(index3)) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19699].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85217 - 19681 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&amp;gt;,50,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19681].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19699].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85217 - 19681 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&amp;gt;,50,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19681].processGD(gameLayerArray)) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19699].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85217 - 19681 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&amp;gt;,50,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19681].processReleased()) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19699].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19676GDNode NODE_19676 = new GD19676GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19719 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19719GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19719GDNode() {
            super(19719);
        }

        //Event nodeId=N85255 - 19719 position=2 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
        private final String EVENT_AS_STRING_19719 = 'Event - nodeId=N85255 - 19719 position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Skip - IsCursorOnObject/SourisSurObjet for process() as it can only be called from processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput)
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Skip - IsCursorOnObject/SourisSurObjet for process() as it can only be called from processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput)
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85260 - 19724 type=SourisSurObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>,,yes,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19724].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19743].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85260 - 19724 type=SourisSurObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>,,yes,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19724].processGD(gameLayerArray)) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19743].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85260 - 19724 type=SourisSurObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>,,yes,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19724].processReleased()) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19743].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19719GDNode NODE_19719 = new GD19719GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19786 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19786GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19786GDNode() {
            super(19786);
        }

        //Event nodeId=N85322 - 19786 position=3 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
        private final String EVENT_AS_STRING_19786 = 'Event - nodeId=N85322 - 19786 position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Skip - IsCursorOnObject/SourisSurObjet for process() as it can only be called from processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput)
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Skip - IsCursorOnObject/SourisSurObjet for process() as it can only be called from processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput)
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85327 - 19791 type=SourisSurObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>,,yes,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19791].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19810].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85327 - 19791 type=SourisSurObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>,,yes,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19791].processGD(gameLayerArray)) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19810].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85327 - 19791 type=SourisSurObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>,,yes,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19791].processReleased()) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19810].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19786GDNode NODE_19786 = new GD19786GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19906 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19906GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19906GDNode() {
            super(19906);
        }

        //Event nodeId=N85442 - 19906 position=17 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_19906 = 'Event - nodeId=N85442 - 19906 position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Skip - Key Input condition for process() as it can only be called from GDGameInputProcessor, but probably should not be
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Skip - Key Input condition for process() as it can only be called from GDGameInputProcessor, but probably should not be
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85447 - 19911 type=KeyFromTextPressed inverted= parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.</xsl:text><xsl:value-of select="$symbolplayer_turnleft_key"/><xsl:text>),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19911].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19925].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85447 - 19911 type=KeyFromTextPressed inverted= parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.</xsl:text><xsl:value-of select="$symbolplayer_turnleft_key"/><xsl:text>),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19911].processGD(gameLayerArray)) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19925].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85447 - 19911 type=KeyFromTextPressed inverted= parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.</xsl:text><xsl:value-of select="$symbolplayer_turnleft_key"/><xsl:text>),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19911].processReleased()) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19925].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19906GDNode NODE_19906 = new GD19906GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19925 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19925GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19925GDNode() {
            super(19925);
        }

        //Event nodeId=N85461 - 19925 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
        private final String EVENT_AS_STRING_19925 = 'Event - nodeId=N85461 - 19925 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N85466 - 19930 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&amp;gt;,50,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19930].process()) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19948].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N85466 - 19930 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&amp;gt;,50,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19930].processIndex(index3)) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19948].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85466 - 19930 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&amp;gt;,50,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19930].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19948].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85466 - 19930 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&amp;gt;,50,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19930].processGD(gameLayerArray)) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19948].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85466 - 19930 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&amp;gt;,50,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19930].processReleased()) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19948].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19925GDNode NODE_19925 = new GD19925GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19968 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19968GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19968GDNode() {
            super(19968);
        }

        //Event nodeId=N85504 - 19968 position=18 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_19968 = 'Event - nodeId=N85504 - 19968 position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Skip - Key Input condition for process() as it can only be called from GDGameInputProcessor, but probably should not be
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Skip - Key Input condition for process() as it can only be called from GDGameInputProcessor, but probably should not be
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85509 - 19973 type=KeyFromTextPressed inverted= parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.</xsl:text><xsl:value-of select="$symbolplayer_turnright_key"/><xsl:text>),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19973].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19987].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85509 - 19973 type=KeyFromTextPressed inverted= parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.</xsl:text><xsl:value-of select="$symbolplayer_turnright_key"/><xsl:text>),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19973].processGD(gameLayerArray)) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19987].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85509 - 19973 type=KeyFromTextPressed inverted= parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.</xsl:text><xsl:value-of select="$symbolplayer_turnright_key"/><xsl:text>),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19973].processReleased()) {
                //Events only - //Event - //BuiltinCommonInstructions::Standard - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19987].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19968GDNode NODE_19968 = new GD19968GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=19987 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD19987GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD19987GDNode() {
            super(19987);
        }

        //Event nodeId=N85523 - 19987 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
        private final String EVENT_AS_STRING_19987 = 'Event - nodeId=N85523 - 19987 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N85528 - 19992 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&lt;,this.gdUtil.SceneWindowWidth() - 50,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19992].process()) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20010].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N85528 - 19992 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&lt;,this.gdUtil.SceneWindowWidth() - 50,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19992].processIndex(index3)) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20010].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85528 - 19992 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&lt;,this.gdUtil.SceneWindowWidth() - 50,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19992].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20010].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85528 - 19992 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&lt;,this.gdUtil.SceneWindowWidth() - 50,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19992].processGD(gameLayerArray)) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20010].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85528 - 19992 type=PosX inverted= parameters=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,&lt;,this.gdUtil.SceneWindowWidth() - 50,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19992].processReleased()) {
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20010].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD19987GDNode NODE_19987 = new GD19987GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=20049 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20049GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20049GDNode() {
            super(20049);
        }

        //Event nodeId=N85585 - 20049 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
        private final String EVENT_AS_STRING_20049 = 'Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N85590 - 20054 type=NbObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20054].process()) {
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20072].processCreate();
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20094].process();
                //Action nodeId=N85608 - 20072 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null) / 2) - 4,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(),,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20072].processEnd();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N85590 - 20054 type=NbObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20054].processIndex(index3)) {
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20072].processCreate();
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20094].processIndex(index3);
                //Action nodeId=N85608 - 20072 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null) / 2) - 4,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(),,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20072].processEnd();
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85590 - 20054 type=NbObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20054].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processCreate();
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20072].processCreate();
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20094].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action nodeId=N85608 - 20072 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null) / 2) - 4,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(),,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20072].processEnd();
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85590 - 20054 type=NbObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20054].processGD(gameLayerArray)) {
                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processGD(gameLayerArray);
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20072].processGD(this.gameGlobals.@tempGameLayerArray);
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20094].processGD(gameLayerArray);
                //Action nodeId=N85608 - 20072 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null) / 2) - 4,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(),,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20072].processEnd();
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85590 - 20054 type=NbObjet inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,1,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20054].processReleased()) {
                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20094].processReleased();
                //Action nodeId=N85608 - 20072 type=Create inverted= parameters=,</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.X() + (</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Width(null) / 2) - 4,</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.Y(),,
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20072].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD20049GDNode NODE_20049 = new GD20049GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=20258 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20258GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20258GDNode() {
            super(20258);
        }

        //Event nodeId=N85794 - 20258 position=22 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_20258 = 'Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //CollisionNP - include params
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20263].process()) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20282].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20296].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20310].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20328].processGD(this.gameGlobals.@tempGameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N85799 - 20263 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20263].processIndex(index3)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20282].processIndex(index3);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20296].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20310].processIndex(index3);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20328].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85799 - 20263 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20263].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20282].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20296].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20310].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20328].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85799 - 20263 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20263].processGD(gameLayerArray)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20282].processGD(gameLayerArray);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20296].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20310].processGD(gameLayerArray);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20328].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85799 - 20263 type=CollisionNP inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20263].processReleased()) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20282].processReleased();
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20296].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20310].processReleased();
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20328].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD20258GDNode NODE_20258 = new GD20258GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=20455 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20455GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20455GDNode() {
            super(20455);
        }

        //Event nodeId=N85991 - 20455 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
        private final String EVENT_AS_STRING_20455 = 'Event - nodeId=N85991 - 20455 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N85996 - 20460 type=PosY inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,-</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.Height(null),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20460].process()) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20478].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N85996 - 20460 type=PosY inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,-</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.Height(null),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20460].processIndex(index3)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20478].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N85996 - 20460 type=PosY inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,-</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.Height(null),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20460].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20478].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N85996 - 20460 type=PosY inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,-</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.Height(null),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20460].processGD(gameLayerArray)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20478].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N85996 - 20460 type=PosY inverted= parameters=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,&lt;,-</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>.Height(null),
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20460].processReleased()) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20478].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD20455GDNode NODE_20455 = new GD20455GDNode();

    //BuiltinCommonInstructions::Group - //nodeId=20497 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20497GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20497GDNode() {
            super(20497);
        }

        //Event nodeId=N86033 - 20497 position=25 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
        private final String EVENT_AS_STRING_20497 = 'Event - nodeId=N86033 - 20497 position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=';

        //BuiltinCommonInstructions::Group - //name=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>s - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_20497, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_20497, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_20497 + "motion", this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_GD_20497, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //this.logUtil.putF(EVENT_AS_STRING_20497 + "release, this, this.globals.PROCESS_RELEASE);
            return true;
        }

    }

    public GD20497GDNode NODE_20497 = new GD20497GDNode();

    //BuiltinCommonInstructions::Group - //nodeId=20699 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20699GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20699GDNode() {
            super(20699);
        }

        //Event nodeId=N86235 - 20699 position=28 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
        private final String EVENT_AS_STRING_20699 = 'Event - nodeId=N86235 - 20699 position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=';

        //BuiltinCommonInstructions::Group - //name=UFO - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_20699, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_20699, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_20699 + "motion", this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_GD_20699, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //this.logUtil.putF(EVENT_AS_STRING_20699 + "release, this, this.globals.PROCESS_RELEASE);
            return true;
        }

    }

    public GD20699GDNode NODE_20699 = new GD20699GDNode();

    //BuiltinCommonInstructions::ForEach - //nodeId=20805 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20805GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20805GDNode() {
            super(20805);
        }

        //Event nodeId=N86341 - 20805 position=30 type=BuiltinCommonInstructions::ForEach object=UFO disable= totalRecursions=0 object=UFO
        private final String EVENT_AS_STRING_20805 = 'Event - nodeId=N86341 - 20805 position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=';

        //BuiltinCommonInstructions::ForEach - //object=UFO - //orderBy= - //order=
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_20805, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@UFOGDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_20805 + "motion", this, this.commonStrings.PROCESS);
            return this.process();
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_20805, this, this.commonStrings.PROCESS);
            final BasicArrayList gdGameLayerList = this.globals.@UFOGDGameLayerList;
            this.processList(gdGameLayerList);
            return true;
        }

        public void processList(final BasicArrayList gdGameLayerList) throws Exception {
            GDGameLayer UFOGDGameLayer;
            //while instead of for since the index is changed in the loop
            int index = 0;
            while (index &lt; gdGameLayerList.size()) {
                final int initialSize = gdGameLayerList.size();
                UFOGDGameLayer = ((GDGameLayer) gdGameLayerList.get(index));
                //id=16071
                this.gameGlobals.@tempGameLayerArray[15] = UFOGDGameLayer;
                //Action - //MettreX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20810].processGD(this.gameGlobals.@tempGameLayerArray);
                //Event nodeId=N86364 - 20828 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20828].processGD(this.gameGlobals.@tempGameLayerArray);
                if (initialSize &gt; gdGameLayerList.size()) {
                    index--;
                }
                index++;
            }
        }

    }

    public GD20805GDNode NODE_20805 = new GD20805GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=20828 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20828GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20828GDNode() {
            super(20828);
        }

        //Event nodeId=N86364 - 20828 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
        private final String EVENT_AS_STRING_20828 = 'Event - nodeId=N86364 - 20828 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N86369 - 20833 type=SoundStopped inverted= parameters=,5,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20833].process()) {
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20847].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N86369 - 20833 type=SoundStopped inverted= parameters=,5,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20833].processIndex(index3)) {
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20847].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N86369 - 20833 type=SoundStopped inverted= parameters=,5,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20833].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20847].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N86369 - 20833 type=SoundStopped inverted= parameters=,5,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20833].processGD(gameLayerArray)) {
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20847].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N86369 - 20833 type=SoundStopped inverted= parameters=,5,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20833].processReleased()) {
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20847].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD20828GDNode NODE_20828 = new GD20828GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=20877 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD20877GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD20877GDNode() {
            super(20877);
        }

        //Event nodeId=N86413 - 20877 position=31 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_20877 = 'Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //CollisionNP - include params
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20882].process()) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20901].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20915].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //ModVarGlobal - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20929].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20947].processGD(this.gameGlobals.@tempGameLayerArray);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20965].processGD(this.gameGlobals.@tempGameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N86418 - 20882 type=CollisionNP inverted= parameters=UFO,</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20882].processIndex(index3)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20901].processIndex(index3);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20915].processIndex(index3);
                //Action - //ModVarGlobal - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20929].processIndex(index3);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20947].processIndex(index3);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20965].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N86418 - 20882 type=CollisionNP inverted= parameters=UFO,</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20882].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20901].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20915].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarGlobal - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20929].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20947].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20965].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N86418 - 20882 type=CollisionNP inverted= parameters=UFO,</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20882].processGD(gameLayerArray)) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20901].processGD(gameLayerArray);
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20915].processGD(gameLayerArray);
                //Action - //ModVarGlobal - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20929].processGD(gameLayerArray);
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20947].processGD(gameLayerArray);
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20965].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N86418 - 20882 type=CollisionNP inverted= parameters=UFO,</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>,,,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20882].processReleased()) {
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20901].processReleased();
                //Action - //Delete - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20915].processReleased();
                //Action - //ModVarGlobal - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20929].processReleased();
                //Action - //ModVarScene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20947].processReleased();
                //Action - //PlaySoundOnChannel - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20965].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD20877GDNode NODE_20877 = new GD20877GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=21095 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD21095GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD21095GDNode() {
            super(21095);
        }

        //Event nodeId=N86631 - 21095 position=35 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_21095 = 'Event - nodeId=N86631 - 21095 position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Action - //TextObject::String - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21100].process();
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Action - //TextObject::String - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21100].processIndex(index3);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Action - //TextObject::String - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21100].processMotion(motionGestureEvent, lastMotionGestureInput);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Action - //TextObject::String - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21100].processGD(gameLayerArray);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Action - //TextObject::String - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21100].processReleased();
            return false;
        }

    }

    public GD21095GDNode NODE_21095 = new GD21095GDNode();

    //BuiltinCommonInstructions::Group - //nodeId=21119 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD21119GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD21119GDNode() {
            super(21119);
        }

        //Event nodeId=N86655 - 21119 position=36 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
        private final String EVENT_AS_STRING_21119 = 'Event - nodeId=N86655 - 21119 position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=';

        //BuiltinCommonInstructions::Group - //name=Invaded! - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_21119, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //this.logUtil.putF(EVENT_AS_STRING_21119, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //this.logUtil.putF(EVENT_AS_STRING_21119 + "motion", this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //this.logUtil.putF(EVENT_AS_STRING_GD_21119, this, this.commonStrings.PROCESS);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //this.logUtil.putF(EVENT_AS_STRING_21119 + "release, this, this.globals.PROCESS_RELEASE);
            return true;
        }

    }

    public GD21119GDNode NODE_21119 = new GD21119GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=21267 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD21267GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        public GD21267GDNode() {
            super(21267);
        }

        //Event nodeId=N86803 - 21267 position=40 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_21267 = 'Event - nodeId=N86803 - 21267 position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Action - //TextObject::String - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21272].process();
            //Action - //TextObject::String - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21290].process();
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Action - //TextObject::String - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21272].processIndex(index3);
            //Action - //TextObject::String - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21290].processIndex(index3);
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Action - //TextObject::String - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21272].processMotion(motionGestureEvent, lastMotionGestureInput);
            //Action - //TextObject::String - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21290].processMotion(motionGestureEvent, lastMotionGestureInput);
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Action - //TextObject::String - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21272].processGD(gameLayerArray);
            //Action - //TextObject::String - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21290].processGD(gameLayerArray);
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Action - //TextObject::String - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21272].processReleased();
            //Action - //TextObject::String - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21290].processReleased();
            return false;
        }

    }

    public GD21267GDNode NODE_21267 = new GD21267GDNode();

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1 and $partition = 0"><xsl:text>/* Generated Code Do Not Modify */
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1GDObjectsFactory;
import org.allbinary.game.canvas.GD1SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD1SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//selectedNodeIdSet=4
@groovy.transform.CompileStatic
public class GD1BuiltIn0GDNodes {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static final GD1BuiltIn0GDNodes getInstance() {
        if (GD1BuiltIn0GDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1BuiltIn0GDNodes.instance = new GD1BuiltIn0GDNodes();
        }
        return ((GD1BuiltIn0GDNodes) GD1BuiltIn0GDNodes.instance);
    }

    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    private final GD1SpecialAnimationImageResources imageResources = GD1SpecialAnimationImageResources.getInstance();

    public GD1BuiltIn0GDNodes() {
    }

    //BuiltinCommonInstructions::Standard - //nodeId=22250 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD22250GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

        public GD22250GDNode() {
            super(22250);
        }

        //Event nodeId=N87786 - 22250 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_22250 = 'Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Condition nodeId=N87791 - 22255 type=DepartScene inverted= parameters=,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22255].process()) {
                //Action - //ModVarGlobal - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22266].process();
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22284].process();
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22302].process();
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22320].process();
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22338].process();
            }
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Condition nodeId=N87791 - 22255 type=DepartScene inverted= parameters=,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22255].processIndex(index3)) {
                //Action - //ModVarGlobal - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22266].processIndex(index3);
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22284].processIndex(index3);
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22302].processIndex(index3);
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22320].processIndex(index3);
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22338].processIndex(index3);
            }
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N87791 - 22255 type=DepartScene inverted= parameters=,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22255].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //ModVarGlobal - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22266].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22284].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22302].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22320].processMotion(motionGestureEvent, lastMotionGestureInput);
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22338].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N87791 - 22255 type=DepartScene inverted= parameters=,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22255].processGD(gameLayerArray)) {
                //Action - //ModVarGlobal - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22266].processGD(gameLayerArray);
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22284].processGD(gameLayerArray);
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22302].processGD(gameLayerArray);
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22320].processGD(gameLayerArray);
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22338].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N87791 - 22255 type=DepartScene inverted= parameters=,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22255].processReleased()) {
                //Action - //ModVarGlobal - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22266].processReleased();
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22284].processReleased();
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22302].processReleased();
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22320].processReleased();
                //Action - //SetX - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22338].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD22250GDNode NODE_22250 = new GD22250GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=22424 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD22424GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

        public GD22424GDNode() {
            super(22424);
        }

        //Event nodeId=N87960 - 22424 position=4 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_22424 = 'Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Skip - Key Input condition for process() as it can only be called from GDGameInputProcessor, but probably should not be
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Skip - Key Input condition for process() as it can only be called from GDGameInputProcessor, but probably should not be
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N87965 - 22429 type=AnyKeyPressed inverted= parameters=,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22429].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //Scene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22440].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N87965 - 22429 type=AnyKeyPressed inverted= parameters=,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22429].processGD(gameLayerArray)) {
                //Action - //Scene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22440].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N87965 - 22429 type=AnyKeyPressed inverted= parameters=,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22429].processReleased()) {
                //Action - //Scene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22440].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD22424GDNode NODE_22424 = new GD22424GDNode();

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1 and $partition = 1"><xsl:text>/* Generated Code Do Not Modify */
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1GDObjectsFactory;
import org.allbinary.game.canvas.GD1SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD1SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//selectedNodeIdSet=7
@groovy.transform.CompileStatic
public class GD1BuiltIn1GDNodes {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static final GD1BuiltIn1GDNodes getInstance() {
        if (GD1BuiltIn1GDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1BuiltIn1GDNodes.instance = new GD1BuiltIn1GDNodes();
        }
        return ((GD1BuiltIn1GDNodes) GD1BuiltIn1GDNodes.instance);
    }

    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    private final GD1SpecialAnimationImageResources imageResources = GD1SpecialAnimationImageResources.getInstance();

    public GD1BuiltIn1GDNodes() {
    }

    //BuiltinCommonInstructions::Comment - //nodeId=22357 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD22357GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

        public GD22357GDNode() {
            super(22357);
        }

    }

    public GD22357GDNode NODE_22357 = new GD22357GDNode();

    //BuiltinCommonInstructions::Standard - //nodeId=22387 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    public class GD22387GDNode extends GDNode {
        private final NullUtil nullUtil = NullUtil.getInstance();

        private final GDUtil gdUtil = GDUtil.getInstance();

        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

        private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

        public GD22387GDNode() {
            super(22387);
        }

        //Event nodeId=N87923 - 22387 position=3 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
        private final String EVENT_AS_STRING_22387 = 'Event - nodeId=N87923 - 22387 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=';

        //BuiltinCommonInstructions::Standard - event
        @Override
        public boolean process() throws Exception {
            super.processStats();
            //Skip - MouseButton/SourisBouton, MouseButtonReleased, MouseButtonFromTextPressed for process() as it can only be called from processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput)
            return true;
        }

        @Override
        public boolean processIndex(final int index3) throws Exception {
            super.processStats();
            //Skip - MouseButton/SourisBouton, MouseButtonReleased for process() as it can only be called from processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput)
            return true;
        }

        @Override
        public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
            super.processMotionStats(motionGestureEvent);
            //Condition nodeId=N87928 - 22392 type=SourisBouton inverted= parameters=,</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22392].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                //Action - //Scene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22406].processMotion(motionGestureEvent, lastMotionGestureInput);
            }
            return true;
        }

        @Override
        public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
            super.processGDStats(gameLayerArray);
            //Condition nodeId=N87928 - 22392 type=SourisBouton inverted= parameters=,</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22392].processGD(gameLayerArray)) {
                //Action - //Scene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22406].processGD(gameLayerArray);
            }
            return true;
        }

        @Override
        public boolean processReleased() throws Exception {
            super.processReleasedStats();
            //Condition nodeId=N87928 - 22392 type=SourisBouton inverted= parameters=,</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22392].processReleased()) {
                //Action - //Scene - call
                this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22406].processReleased();
                return true;
            }
            return false;
        }

    }

    public GD22387GDNode NODE_22387 = new GD22387GDNode();

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
