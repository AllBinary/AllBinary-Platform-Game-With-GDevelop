<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

//LayoutCondition name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
@:allow(org.allbinary.game.canvas) class GD0SpecialAnimationConditionGDNodes extends SpecialAnimation {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstance() : GD0SpecialAnimationConditionGDNodes {
        if (GD0SpecialAnimationConditionGDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0SpecialAnimationConditionGDNodes.instance = new GD0SpecialAnimationConditionGDNodes();
        }
        return (cast GD0SpecialAnimationConditionGDNodes.instance : GD0SpecialAnimationConditionGDNodes);
    }

    private final nullUtil : NullUtil;
    private final arrayUtil : ArrayUtil;
    private final stringUtil : StringUtil;
    private final EMPTY_STRING : String;
    private final touchScreenFactory : TouchScreenFactory;
    private final touchMotionGestureFactory : TouchMotionGestureFactory;
    private final rectangleCollisionUtil : RectangleCollisionUtil;
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory;
    private final groupLayerManagerListener : GroupLayerManagerListener;
    private final gameGlobalsFactory : GameGlobalsFactory;
    private final gdNodes : GDNodes;
    private final objectStrings : GDObjectStrings;
    private final gdNodeStatsFactory : BaseGDNodeStats;
    private final gameTickTimeDelayHelper : GameTickTimeDelayHelper;
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton;
    private final gdBehaviorUtil : GDBehaviorUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    private final gdObjectsFactory : GD0GDObjectsFactory;
    private final imageResources : GD0SpecialAnimationImageResources;
    private final resources : GD0SpecialAnimationGDResources;
    public function new() {
        super(AnimationBehavior.getInstance());
        this.nullUtil = NullUtil.getInstance();
        this.arrayUtil = ArrayUtil.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.touchScreenFactory = TouchScreenFactory.getInstance();
        this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        this.groupLayerManagerListener = GroupLayerManagerListener.getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
        this.gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(0);
        this.objectStrings = GDObjectStrings.getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
        this.gdBehaviorUtil = GDBehaviorUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
        this.imageResources = GD0SpecialAnimationImageResources.getInstance();
        this.resources = GD0SpecialAnimationGDResources.getInstance();
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = 1.0;
            final NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> : GDNode = new GD0SACGDN_Anon_init_1_10om6lp(</xsl:text><xsl:value-of select="$node17119"/><xsl:text>);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17119"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>;
            final NODE_17961 : GDNode = new GD0SACGDN_Anon_init_2_0841efr(17961);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17961] != null) {
                throw new jre.lang.JavaException("17961");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17961] = NODE_17961;
            final NODE_17981 : GDNode = new GD0SACGDN_Anon_init_3_0th4n9d(17981);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17981] != null) {
                throw new jre.lang.JavaException("17981");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17981] = NODE_17981;
            final NODE_18246 : GDNode = new GD0SACGDN_Anon_init_4_1vsyele(18246);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18246] != null) {
                throw new jre.lang.JavaException("18246");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18246] = NODE_18246;
            final NODE_18306 : GDNode = new GD0SACGDN_Anon_init_5_10fypys(18306);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18306] != null) {
                throw new jre.lang.JavaException("18306");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18306] = NODE_18306;
            final NODE_18380 : GDNode = new GD0SACGDN_Anon_init_6_07avscu(18380);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18380] != null) {
                throw new jre.lang.JavaException("18380");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18380] = NODE_18380;
            final NODE_18461 : GDNode = new GD0SACGDN_Anon_init_7_0uc50wo(18461);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18461] != null) {
                throw new jre.lang.JavaException("18461");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18461] = NODE_18461;
            final NODE_18463 : GDNode = new GD0SACGDN_Anon_init_8_1yg8ytl(18463);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18463] != null) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                throw new jre.lang.JavaException("18463");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18463] = NODE_18463;
            final NODE_18481 : GDNode = new GD0SACGDN_Anon_init_9_12jqy8v(18481);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18481] != null) {
                throw new jre.lang.JavaException("18481");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18481] = NODE_18481;
            final NODE_18615 : GDNode = new GD0SACGDN_Anon_init_10_0bwfuhi(18615);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18615] != null) {
                throw new jre.lang.JavaException("18615");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18615] = NODE_18615;
            final NODE_18617 : GDNode = new GD0SACGDN_Anon_init_11_0q1th1c(18617);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18617] != null) {
                throw new jre.lang.JavaException("18617");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18617] = NODE_18617;
            final NODE_18635 : GDNode = new GD0SACGDN_Anon_init_12_1imx83e(18635);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18635] != null) {
                throw new jre.lang.JavaException("18635");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18635] = NODE_18635;
            final NODE_18775 : GDNode = new GD0SACGDN_Anon_init_13_1dx8fjg(18775);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18775] != null) {
                throw new jre.lang.JavaException("18775");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18775] = NODE_18775;
            final NODE_18777 : GDNode = new GD0SACGDN_Anon_init_14_0cmv4sv(18777);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18777] != null) {
                throw new jre.lang.JavaException("18777");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18777] = NODE_18777;
            final NODE_18795 : GDNode = new GD0SACGDN_Anon_init_15_0p4jmhl(18795);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18795] != null) {
                throw new jre.lang.JavaException("18795");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18795] = NODE_18795;
            final NODE_18975 : GDNode = new GD0SACGDN_Anon_init_16_1i93llv(18975);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18975] != null) {
                throw new jre.lang.JavaException("18975");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18975] = NODE_18975;
            final NODE_19034 : GDNode = new GD0SACGDN_Anon_init_17_1e2zy5x(19034);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19034] != null) {
                throw new jre.lang.JavaException("19034");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19034] = NODE_19034;
            final NODE_19077 : GDNode = new GD0SACGDN_Anon_init_18_0a239d0(19077);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19077] != null) {
                throw new jre.lang.JavaException("19077");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19077] = NODE_19077;
            final NODE_19171 : GDNode = new GD0SACGDN_Anon_init_19_0n3a302(19171);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19171] != null) {
                throw new jre.lang.JavaException("19171");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19171] = NODE_19171;
            final NODE_19241 : GDNode = new GD0SACGDN_Anon_init_20_00hu5ed(19241);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19241] != null) {
                throw new jre.lang.JavaException("19241");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19241] = NODE_19241;
            final NODE_19301 : GDNode = new GD0SACGDN_Anon_init_21_0wypkqr(19301);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19301] != null) {
                throw new jre.lang.JavaException("19301");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19301] = NODE_19301;
            final NODE_19361 : GDNode = new GD0SACGDN_Anon_init_22_1uj2vi1(19361);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19361] != null) {
                throw new jre.lang.JavaException("19361");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19361] = NODE_19361;
            final NODE_19421 : GDNode = new GD0SACGDN_Anon_init_23_16dsmlr(19421);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19421] != null) {
                throw new jre.lang.JavaException("19421");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19421] = NODE_19421;
            final NODE_19481 : GDNode = new GD0SACGDN_Anon_init_24_01ud6fg(19481);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19481] != null) {
                throw new jre.lang.JavaException("19481");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19481] = NODE_19481;
            final NODE_19564 : GDNode = new GD0SACGDN_Anon_init_25_0vj48ka(19564);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19564] != null) {
                throw new jre.lang.JavaException("19564");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19564] = NODE_19564;
            final NODE_19657 : GDNode = new GD0SACGDN_Anon_init_26_1sk1b6o(19657);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19657] != null) {
                throw new jre.lang.JavaException("19657");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19657] = NODE_19657;
            this.gdNodes.runnableList.add(this.gameGlobals.nodeArray[this.gameGlobals.NODE_19657]);
            final NODE_19681 : GDNode = new GD0SACGDN_Anon_init_27_18azfcm(19681);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19681] != null) {
                throw new jre.lang.JavaException("19681");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19681] = NODE_19681;
            final NODE_19724 : GDNode = new GD0SACGDN_Anon_init_28_046k5pj(19724);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19724] != null) {
                throw new jre.lang.JavaException("19724");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19724] = NODE_19724;
            this.gdNodes.runnableList.add(this.gameGlobals.nodeArray[this.gameGlobals.NODE_19724]);
            final NODE_19748 : GDNode = new GD0SACGDN_Anon_init_29_0xbhnch(19748);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19748] != null) {
                throw new jre.lang.JavaException("19748");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19748] = NODE_19748;
            final NODE_19791 : GDNode = new GD0SACGDN_Anon_init_30_06vxcwk(19791);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19791] != null) {
                throw new jre.lang.JavaException("19791");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19791] = NODE_19791;
            this.gdNodes.runnableList.add(this.gameGlobals.nodeArray[this.gameGlobals.NODE_19791]);
            final NODE_19815 : GDNode = new GD0SACGDN_Anon_init_31_0v12bya(19815);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19815] != null) {
                throw new jre.lang.JavaException("19815");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19815] = NODE_19815;
            final NODE_19911 : GDNode = new GD0SACGDN_Anon_init_32_1whtsqg(19911);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19911] != null) {
                throw new jre.lang.JavaException("19911");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19911] = NODE_19911;
            final NODE_19930 : GDNode = new GD0SACGDN_Anon_init_33_1013msu(19930);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19930] != null) {
                throw new jre.lang.JavaException("19930");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19930] = NODE_19930;
            final NODE_19973 : GDNode = new GD0SACGDN_Anon_init_34_08t4ux9(19973);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19973] != null) {
                throw new jre.lang.JavaException("19973");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19973] = NODE_19973;
            final NODE_19992 : GDNode = new GD0SACGDN_Anon_init_35_0t21gyj(19992);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19992] != null) {
                throw new jre.lang.JavaException("19992");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19992] = NODE_19992;
            final NODE_20035 : GDNode = new GD0SACGDN_Anon_init_36_1v27r8h(20035);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20035] != null) {
                throw new jre.lang.JavaException("20035");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20035] = NODE_20035;
            final NODE_20054 : GDNode = new GD0SACGDN_Anon_init_37_11dlyk7(20054);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20054] != null) {
                throw new jre.lang.JavaException("20054");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20054] = NODE_20054;
            final NODE_20149 : GDNode = new GD0SACGDN_Anon_init_38_0644kva(20149);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20149] != null) {
                throw new jre.lang.JavaException("20149");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20149] = NODE_20149;
            final NODE_20263 : GDNode = new GD0SACGDN_Anon_init_39_0qxh8hc(20263);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20263] != null) {
                throw new jre.lang.JavaException("20263");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20263] = NODE_20263;
            final NODE_20359 : GDNode = new GD0SACGDN_Anon_init_40_0oarv4j(20359);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20359] != null) {
                throw new jre.lang.JavaException("20359");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20359] = NODE_20359;
            final NODE_20460 : GDNode = new GD0SACGDN_Anon_init_41_091fv7p(20460);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20460] != null) {
                throw new jre.lang.JavaException("20460");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20460] = NODE_20460;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            final NODE_20548 : GDNode = new GD0SACGDN_Anon_init_42_1fi2ni7(20548);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20548] != null) {
                throw new jre.lang.JavaException("20548");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20548] = NODE_20548;
            final NODE_20608 : GDNode = new GD0SACGDN_Anon_init_43_1lbptrd(20608);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20608] != null) {
                throw new jre.lang.JavaException("20608");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20608] = NODE_20608;
            final NODE_20727 : GDNode = new GD0SACGDN_Anon_init_44_0mh0ocq(20727);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20727] != null) {
                throw new jre.lang.JavaException("20727");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20727] = NODE_20727;
            final NODE_20749 : GDNode = new GD0SACGDN_Anon_init_45_0b3akf0(20749);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20749] != null) {
                throw new jre.lang.JavaException("20749");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20749] = NODE_20749;
            final NODE_20833 : GDNode = new GD0SACGDN_Anon_init_46_1gz86ee(20833);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20833] != null) {
                throw new jre.lang.JavaException("20833");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20833] = NODE_20833;
            final NODE_20882 : GDNode = new GD0SACGDN_Anon_init_47_1k1dgj4(20882);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20882] != null) {
                throw new jre.lang.JavaException("20882");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20882] = NODE_20882;
            final NODE_21019 : GDNode = new GD0SACGDN_Anon_init_48_0ort1lt(21019);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21019] != null) {
                throw new jre.lang.JavaException("21019");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21019] = NODE_21019;
            final NODE_21177 : GDNode = new GD0SACGDN_Anon_init_49_0cuklpz(21177);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21177] != null) {
                throw new jre.lang.JavaException("21177");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21177] = NODE_21177;
            final NODE_21179 : GDNode = new GD0SACGDN_Anon_init_50_0lsgc2a(21179);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21179] != null) {
                throw new jre.lang.JavaException("21179");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21179] = NODE_21179;
            final NODE_21198 : GDNode = new GD0SACGDN_Anon_init_51_0fyyflw(21198);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21198] != null) {
                throw new jre.lang.JavaException("21198");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21198] = NODE_21198;
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}
// GD_MODULE GD0SACGDN_Anon_init_10_0bwfuhi
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_10_0bwfuhi extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_18615 = "Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters=";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_18615 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        var result : Bool = true;
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18617].process()) {
            result = false;
        }
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18635].process()) {
            result = false;
        }
        if (result) {
            this.processSub();
        }
        return result;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        var result : Bool = true;
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18617].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            result = false;
        }
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18635].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            result = false;
        }
        if (result) {
            this.processMotionSub(motionGestureEvent, lastMotionGestureInput);
        }
        return result;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        var result : Bool = true;
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18617].processGD(gameLayerArray)) {
            result = false;
        }
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18635].processGD(gameLayerArray)) {
            result = false;
        }
        if (result) {
            this.processArraySub(gameLayerArray);
        }
        return result;
    }

    // throws Exception
    public override function processSub() : Void {
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660].processCreate();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18682].process();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660].processEnd();
    }

    // throws Exception
    public override function processMotionSub(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Void {
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660].processCreate();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18682].processMotion(motionGestureEvent, lastMotionGestureInput);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660].processEnd();
    }

    // throws Exception
    public override function processArraySub(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Void {
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660].processGD(this.gameGlobals.tempGameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18682].processGD(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660].processEnd();
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_11_0q1th1c
/*
 *objectsGroupsAsString=,Enemy,
 */
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_11_0q1th1c extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_18617 = "Condition nodeId=N84153 - 18617 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_18617 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.globals.bombCount &lt; this.gdUtil.Variable(this.globals.BOMB_MAX)) {
            super.processStatsE();
            return true;
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            final Invader2GDGameLayer : GDGameLayer = gameLayerArray[5];
            final Invader2 : GD0GDObjectsFactory_Invader2 = (cast Invader2GDGameLayer.gdObject : GD0GDObjectsFactory_Invader2);
            if (this.globals.bombCount &lt; this.gdUtil.Variable(this.globals.BOMB_MAX)) {
                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18617, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_12_1imx83e
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_12_1imx83e extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_18635 = "Condition nodeId=N84171 - 18635 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_18635 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.globals.randomValue &lt; this.gdUtil.Variable(this.globals.bombFrequency)) {
            super.processStatsE();
            return true;
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            final Invader2GDGameLayer : GDGameLayer = gameLayerArray[5];
            final Invader2 : GD0GDObjectsFactory_Invader2 = (cast Invader2GDGameLayer.gdObject : GD0GDObjectsFactory_Invader2);
            if (this.globals.randomValue &lt; this.gdUtil.Variable(this.globals.bombFrequency)) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18635, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_13_1dx8fjg
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_13_1dx8fjg extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_18775 = "Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters=";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_18775 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        var result : Bool = true;
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18777].process()) {
            result = false;
        }
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18795].process()) {
            result = false;
        }
        if (result) {
            this.processSub();
        }
        return result;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        var result : Bool = true;
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18777].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            result = false;
        }
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18795].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            result = false;
        }
        if (result) {
            this.processMotionSub(motionGestureEvent, lastMotionGestureInput);
        }
        return result;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        var result : Bool = true;
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18777].processGD(gameLayerArray)) {
            result = false;
        }
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18795].processGD(gameLayerArray)) {
            result = false;
        }
        if (result) {
            this.processArraySub(gameLayerArray);
        }
        return result;
    }

    // throws Exception
    public override function processSub() : Void {
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processCreate();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18842].process();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18860].process();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processEnd();
    }

    // throws Exception
    public override function processMotionSub(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Void {
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processCreate();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18842].processMotion(motionGestureEvent, lastMotionGestureInput);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18860].processMotion(motionGestureEvent, lastMotionGestureInput);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processEnd();
    }

    // throws Exception
    public override function processArraySub(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Void {
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processGD(this.gameGlobals.tempGameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18842].processGD(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18860].processGD(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processEnd();
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_14_0cmv4sv
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>import org.allbinary.string.CommonStrings;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_14_0cmv4sv extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_18777 = "Condition nodeId=N84313 - 18777 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_18777 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.globals.bombCount &lt; this.gdUtil.Variable(this.globals.BOMB_MAX)) {
            super.processStatsE();
            return true;
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            final Invader3GDGameLayer : GDGameLayer = gameLayerArray[6];
            final Invader3 : GD0GDObjectsFactory_Invader3 = (cast Invader3GDGameLayer.gdObject : GD0GDObjectsFactory_Invader3);
            if (this.globals.bombCount &lt; this.gdUtil.Variable(this.globals.BOMB_MAX)) {
                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18777, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_15_0p4jmhl
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_15_0p4jmhl extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_18795 = "Condition nodeId=N84331 - 18795 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_18795 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.globals.randomValue &lt; this.gdUtil.Variable(this.globals.bombFrequency)) {
            super.processStatsE();
            return true;
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            final Invader3GDGameLayer : GDGameLayer = gameLayerArray[6];
            final Invader3 : GD0GDObjectsFactory_Invader3 = (cast Invader3GDGameLayer.gdObject : GD0GDObjectsFactory_Invader3);
            if (this.globals.randomValue &lt; this.gdUtil.Variable(this.globals.bombFrequency)) {
                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18795, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_16_1i93llv
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>import org.allbinary.game.layer.CollidableCompositeLayer;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_16_1i93llv extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_18975 = "Condition nodeId=N84511 - 18975 type=PosX parameters=Enemy,&lt;,60,";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_18975 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            final EnemyGDGameLayer : GDGameLayer = gameLayerArray[0];
            final Enemy : GD0GDObjectsFactory_Enemy = (cast EnemyGDGameLayer.gdObject : GD0GDObjectsFactory_Enemy);
            if (EnemyGDGameLayer.getXP() &lt; 60) {
                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18975, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_17_1e2zy5x
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_17_1e2zy5x extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19034 = "Condition nodeId=N84570 - 19034 type=VarScene parameters=delayNominator,&amp;gt;,0.1,: ";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19034 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.globals.delayNominator &gt; 0.1) {
            super.processStatsE();
            return true;
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            final EnemyGDGameLayer : GDGameLayer = gameLayerArray[0];
            final Enemy : GD0GDObjectsFactory_Enemy = (cast EnemyGDGameLayer.gdObject : GD0GDObjectsFactory_Enemy);
            if (this.globals.delayNominator &gt; 0.1) {
                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19034, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_18_0a239d0
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_18_0a239d0 extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19077 = "Condition nodeId=N84613 - 19077 type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19077 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            final EnemyGDGameLayer : GDGameLayer = gameLayerArray[0];
            final Enemy : GD0GDObjectsFactory_Enemy = (cast EnemyGDGameLayer.gdObject : GD0GDObjectsFactory_Enemy);
            if (EnemyGDGameLayer.getXP() &gt; this.gdUtil.SceneWindowWidth()) {
                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19077, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_19_0n3a302
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_19_0n3a302 extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19171 = "Condition nodeId=N84707 - 19171 type=CollisionNP parameters=Enemy,Base,,,";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19171 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        var result : Bool = false;
        final EnemySize2 : Int = this.globals.EnemyGDGameLayerListOfList.size();
        for (EnemyIndex2 in 0...EnemySize2) {
            final gdGameLayerList2 : BasicArrayList = ((cast this.globals.EnemyGDGameLayerListOfList.get(EnemyIndex2) : BasicArrayList));
            final gdGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList;
            var index2 : Int = 0;
            while (index2 &lt; gdGameLayerList2.size()) {
                final initialSize2 : Int = gdGameLayerList2.size();
                final gameLayer2 : GDGameLayer = (cast gdGameLayerList2.get(index2) : GDGameLayer);
                var index : Int = 0;
                while (index &lt; gdGameLayerList.size()) {
                    final initialSize : Int = gdGameLayerList.size();
                    final gameLayer : GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
                    if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed()) {
                            this.logUtil.putF(this.CONDITION_AS_STRING_19171 + " Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                            return result;
                        }
                        this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                        this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[44] = gameLayer;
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

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        var result : Bool = false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>        final EnemySize2 : Int = this.globals.EnemyGDGameLayerListOfList.size();
        for (EnemyIndex2 in 0...EnemySize2) {
            final gdGameLayerList2 : BasicArrayList = ((cast this.globals.EnemyGDGameLayerListOfList.get(EnemyIndex2) : BasicArrayList));
            final gdGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList;
            final gameLayer2 : GDGameLayer = (cast gdGameLayerList2.get(index3) : GDGameLayer);
            var index : Int = 0;
            while (index &lt; gdGameLayerList.size()) {
                final initialSize : Int = gdGameLayerList.size();
                final gameLayer : GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed()) {
                        this.logUtil.putF(this.CONDITION_AS_STRING_19171 + " Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                        return result;
                    }
                    this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                    this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[44] = gameLayer;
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

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        var result : Bool = false;
        try {
            final BaseGDGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList;
            if (BaseGDGameLayerList.size() == 0) {
                return false;
            }
            final BaseGDGameLayer25 : GDGameLayer = (cast BaseGDGameLayerList.get(0) : GDGameLayer);
            final Base25 : GD0GDObjectsFactory_Base = (cast BaseGDGameLayer25.gdObject : GD0GDObjectsFactory_Base);
            final sizeG : Int = this.globals.EnemyGDGameLayerListOfList.size();
            for (indexG in 0...sizeG) {
                final EnemyGDGameLayerList : BasicArrayList = (cast this.globals.EnemyGDGameLayerListOfList.get(indexG) : BasicArrayList);
                if (EnemyGDGameLayerList.size() == 0) {
                    return false;
                }
                final EnemyGDGameLayer : GDGameLayer = (cast EnemyGDGameLayerList.get(0) : GDGameLayer);
                final Enemy : GD0GDObjectsFactory_Enemy = (cast EnemyGDGameLayer.gdObject : GD0GDObjectsFactory_Enemy);
                if (BaseGDGameLayer25.getCollidableInferface().isCollision(BaseGDGameLayer25, EnemyGDGameLayer)) {
                    if (BaseGDGameLayer25.isDestroyed()) {
                        this.logUtil.putF(this.CONDITION_AS_STRING_19171 + " GD Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                        return result;
                    }
                    gameLayerArray[0] = EnemyGDGameLayer;
                    gameLayerArray[44] = BaseGDGameLayer25;
                    result = true;
                }
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19171, this, this.commonStrings.PROCESS, e);
        }
        return result;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_1_10om6lp
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_1_10om6lp extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
        this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = "Condition nodeId=N82655 - </xsl:text><xsl:value-of select="$node17119"/><xsl:text> type=DepartScene parameters=,";
    }

    private final gameGlobalsFactory : GameGlobalsFactory;
    private final CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobalsFactory.newCanvas) {
            this.logUtil.putF(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>, this, this.commonStrings.PROCESS);
            return true;
        }
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_20_00hu5ed
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_20_00hu5ed extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19241 = "Condition nodeId=N84777 - 19241 type=VarScene parameters=enemyCount,&lt;,3,: ";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19241 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.globals.enemyCount &lt; 3) {
            super.processStatsE();
            return true;
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            if (this.globals.enemyCount &lt; 3) {
                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19241, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_21_0wypkqr
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_21_0wypkqr extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19301 = "Condition nodeId=N84837 - 19301 type=VarScene parameters=enemyCount,&lt;,7,: ";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19301 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.globals.enemyCount &lt; 7) {
            super.processStatsE();
            return true;
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            if (this.globals.enemyCount &lt; 7) {
                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19301, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_22_1uj2vi1
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_22_1uj2vi1 extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19361 = "Condition nodeId=N84897 - 19361 type=VarScene parameters=enemyCount,&lt;,12,: ";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19361 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.globals.enemyCount &lt; 12) {
            super.processStatsE();
            return true;
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            if (this.globals.enemyCount &lt; 12) {
                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19361, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_23_16dsmlr
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_23_16dsmlr extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19421 = "Condition nodeId=N84957 - 19421 type=VarScene parameters=enemyCount,&lt;,18,: ";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19421 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.globals.enemyCount &lt; 18) {
            super.processStatsE();
            return true;
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            if (this.globals.enemyCount &lt; 18) {
                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19421, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_24_01ud6fg
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>import org.allbinary.game.layer.GDCustomGameLayer;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_24_01ud6fg extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19481 = "Condition nodeId=N85017 - 19481 type=VarScene parameters=enemyCount,&lt;,23,: ";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19481 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.globals.enemyCount &lt; 23) {
            super.processStatsE();
            return true;
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            if (this.globals.enemyCount &lt; 23) {
                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19481, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_25_0vj48ka
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_25_0vj48ka extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19564 = "Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,";
        this.released = true;
    }

    private final touchMotionGestureFactory : TouchMotionGestureFactory;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19564 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19578].process();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19592].process();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19606].process();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19620].process();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19634].process();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19652].process();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19719].process();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19786].process();
        return true;
    }

    private var released : Bool;
    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (motionGestureEvent.getMotionGesture() == this.touchMotionGestureFactory.RELEASED) {
            this.released = true;
            return false;
        }
        if (motionGestureEvent.getMotionGesture() == this.touchMotionGestureFactory.PRESSED) {
            this.released = false;
        }
        if (this.released) {
            return false;
        }
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19578].processMotion(motionGestureEvent, lastMotionGestureInput);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19592].processMotion(motionGestureEvent, lastMotionGestureInput);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19606].processMotion(motionGestureEvent, lastMotionGestureInput);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19620].processMotion(motionGestureEvent, lastMotionGestureInput);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19634].processMotion(motionGestureEvent, lastMotionGestureInput);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19652].processMotion(motionGestureEvent, lastMotionGestureInput);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19719].processMotion(motionGestureEvent, lastMotionGestureInput);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19786].processMotion(motionGestureEvent, lastMotionGestureInput);
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        this.processReleasedStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19578].processReleased();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19592].processReleased();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19606].processReleased();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19620].processReleased();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19634].processReleased();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19652].processReleased();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19719].processReleased();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19786].processReleased();
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19564, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_26_1sk1b6o
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_26_1sk1b6o extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19657 = "Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=Left,,yes,,";
        this.runnable = new GD0SACGDN_Anon_init_26_Anon_init_0mb43i1();
    }

    private final touchMotionGestureFactory : TouchMotionGestureFactory;
    private final rectangleCollisionUtil : RectangleCollisionUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19657 : String;
    private final runnable : Runnable;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.currentRunnable = this.runnable;
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        final size : Int = this.globals.LeftGDGameLayerList.size();
        var gameLayer : GDGameLayer = null;
        for (index in 0...size) {
            gameLayer = (cast this.globals.LeftGDGameLayerList.get(index) : GDGameLayer);
            final point : GPoint = motionGestureEvent.getCurrentPoint();
            if (this.rectangleCollisionUtil.isInside(gameLayer.getXP(), gameLayer.getYP() - 2, gameLayer.getX2(), gameLayer.getY2() + 2, point.getX(), point.getY())) {
                if (lastMotionGestureInput == this.touchMotionGestureFactory.PRESSED) {
                    return this.process();
                } else if (lastMotionGestureInput == this.touchMotionGestureFactory.RELEASED) {
                    this.processReleased();
                }
            } else {
                this.processReleased();
            }
        }
        return false;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.currentRunnable != (cast (NullRunnable.getInstance()))) {
            this.currentRunnable = NullRunnable.getInstance();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19676].processReleased();
        } else {
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19657, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_26_Anon_init_0mb43i1
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>import org.allbinary.string.CommonSeps;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_26_Anon_init_0mb43i1 extends ABRunnable {
    public function new() {
        super();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
    }

    private final globals : GD0SpecialAnimationGlobals;
    private final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private final gdNodeStatsFactory : BaseGDNodeStats;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    public override function run() : Void {
        try {
            this.gdNodeStatsFactory.push(0, 19657);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19676].process();
            this.gdNodeStatsFactory.push(1, 19657);
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + "Runnable", this, this.commonStrings.RUN, e);
        }
    }

}
// GD_MODULE GD0SACGDN_Anon_init_27_18azfcm
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_27_18azfcm extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19681 = "Condition nodeId=N85217 - 19681 type=PosX parameters=Ship,&amp;gt;,50,";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19681 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final size : Int = this.globals.ShipGDGameLayerList.size();
        var ShipGDGameLayer : GDGameLayer = null;
        var Ship : GDObject = null;
        for (index in 0...size) {
            ShipGDGameLayer = (cast this.globals.ShipGDGameLayerList.get(index) : GDGameLayer);
            Ship = ShipGDGameLayer.gdObject;
            if (ShipGDGameLayer.getXP() &gt; 50) {
                return true;
            }
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            if (true) {
                throw new jre.lang.JavaException();
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19681, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_28_046k5pj
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>import org.allbinary.thread.NullRunnable;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_28_046k5pj extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19724 = "Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,";
        this.runnable = new GD0SACGDN_Anon_init_28_Anon_init_1hehaf8();
    }

    private final touchMotionGestureFactory : TouchMotionGestureFactory;
    private final rectangleCollisionUtil : RectangleCollisionUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19724 : String;
    private final runnable : Runnable;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.currentRunnable = this.runnable;
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        final size : Int = this.globals.RightGDGameLayerList.size();
        var gameLayer : GDGameLayer = null;
        for (index in 0...size) {
            gameLayer = (cast this.globals.RightGDGameLayerList.get(index) : GDGameLayer);
            final point : GPoint = motionGestureEvent.getCurrentPoint();
            if (this.rectangleCollisionUtil.isInside(gameLayer.getXP(), gameLayer.getYP() - 2, gameLayer.getX2(), gameLayer.getY2() + 2, point.getX(), point.getY())) {
                if (lastMotionGestureInput == this.touchMotionGestureFactory.PRESSED) {
                    return this.process();
                } else if (lastMotionGestureInput == this.touchMotionGestureFactory.RELEASED) {
                    this.processReleased();
                }
            } else {
                this.processReleased();
            }
        }
        return false;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.currentRunnable != (cast (NullRunnable.getInstance()))) {
            this.currentRunnable = NullRunnable.getInstance();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19743].processReleased();
        } else {
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19724, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_28_Anon_init_1hehaf8
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_28_Anon_init_1hehaf8 extends ABRunnable {
    public function new() {
        super();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
    }

    private final globals : GD0SpecialAnimationGlobals;
    private final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private final gdNodeStatsFactory : BaseGDNodeStats;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    public override function run() : Void {
        try {
            this.gdNodeStatsFactory.push(0, 19724);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19743].process();
            this.gdNodeStatsFactory.push(1, 19724);
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + "Runnable", this, this.commonStrings.RUN, e);
        }
    }

}
// GD_MODULE GD0SACGDN_Anon_init_29_0xbhnch
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>import org.allbinary.graphics.displayable.screen.DisplayPointScalar;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_29_0xbhnch extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19748 = "Condition nodeId=N85284 - 19748 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19748 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final size : Int = this.globals.ShipGDGameLayerList.size();
        var ShipGDGameLayer : GDGameLayer = null;
        var Ship : GDObject = null;
        for (index in 0...size) {
            ShipGDGameLayer = (cast this.globals.ShipGDGameLayerList.get(index) : GDGameLayer);
            Ship = ShipGDGameLayer.gdObject;
            if (ShipGDGameLayer.getXP() &lt; this.gdUtil.SceneWindowWidth()) {
                return true;
            }
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            if (true) {
                throw new jre.lang.JavaException();
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19748, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_2_0841efr
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_2_0841efr extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_17961 = "Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1Count,&lt;,9,: ";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_17961 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.globals.invader1Count &lt; 9) {
            super.processStatsE();
            return true;
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            if (this.globals.invader1Count &lt; 9) {
                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_17961, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_30_06vxcwk
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>import org.allbinary.game.layout.GDNodeStatsFactory;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_30_06vxcwk extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19791 = "Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=Fire,,yes,,";
        this.runnable = new GD0SACGDN_Anon_init_30_Anon_init_0gvzlcy();
    }

    private final touchMotionGestureFactory : TouchMotionGestureFactory;
    private final rectangleCollisionUtil : RectangleCollisionUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19791 : String;
    private final runnable : Runnable;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.currentRunnable = this.runnable;
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        final size : Int = this.globals.FireGDGameLayerList.size();
        var gameLayer : GDGameLayer = null;
        for (index in 0...size) {
            gameLayer = (cast this.globals.FireGDGameLayerList.get(index) : GDGameLayer);
            final point : GPoint = motionGestureEvent.getCurrentPoint();
            if (this.rectangleCollisionUtil.isInside(gameLayer.getXP(), gameLayer.getYP() - 2, gameLayer.getX2(), gameLayer.getY2() + 2, point.getX(), point.getY())) {
                if (lastMotionGestureInput == this.touchMotionGestureFactory.PRESSED) {
                    return this.process();
                } else if (lastMotionGestureInput == this.touchMotionGestureFactory.RELEASED) {
                    this.processReleased();
                }
            } else {
                this.processReleased();
            }
        }
        return false;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.currentRunnable != (cast (NullRunnable.getInstance()))) {
            this.currentRunnable = NullRunnable.getInstance();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19810].processReleased();
        } else {
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19791, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_30_Anon_init_0gvzlcy
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_30_Anon_init_0gvzlcy extends ABRunnable {
    public function new() {
        super();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
    }

    private final globals : GD0SpecialAnimationGlobals;
    private final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private final gdNodeStatsFactory : BaseGDNodeStats;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    public override function run() : Void {
        try {
            this.gdNodeStatsFactory.push(0, 19791);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19810].process();
            this.gdNodeStatsFactory.push(1, 19791);
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + "Runnable", this, this.commonStrings.RUN, e);
        }
    }

}
// GD_MODULE GD0SACGDN_Anon_init_31_0v12bya
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>import org.allbinary.game.input.GDRGameInputProcessor;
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_31_0v12bya extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.groupLayerManagerListener = GroupLayerManagerListener.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19815 = "Condition nodeId=N85351 - 19815 type=NbObjet parameters=Bullet,&lt;,1,";
    }

    private final groupLayerManagerListener : GroupLayerManagerListener;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19815 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final result : Bool = this.processC();
        super.processStatsE();
        return result;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19815, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    // throws Exception
    public override function processC() : Bool {
        final size : Int = this.groupLayerManagerListener.getGroupSize(this.globals.BulletGroupInterface);
        if (size &lt; 1) {
            return true;
        } else {
            return false;
        }
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_32_1whtsqg
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_32_1whtsqg extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19911 = "Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19911 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.logUtil.putF(this.CONDITION_AS_STRING_19911, this, this.commonStrings.PROCESS);
        this.globals.inputProcessorArray[Canvas.LEFT] = new GD0SACGDN_Anon_init_32_Anon_init_1vy5duq();
        final size : Int = InputFactory.getInstance().MAX;
        for (index in 0...size) {
            if (index != Canvas.LEFT) {
                this.globals.unmappedInputProcessorArray[index] = new GD0SACGDN_Anon_init_32_Anon_init_0ui19zs();
            }
        }
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19911] = new GDNode(19911);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19911, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_32_Anon_init_0ui19zs
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_32_Anon_init_0ui19zs extends GameInputProcessor {
    public function new() {
        super();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.hasPressed = false;
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private var hasPressed : Bool;
    // throws Exception
    public override function processEvent(allbinaryLayerManager : AllBinaryLayerManager, gameKeyEvent : GameKeyEvent) : Void {
    }

    // throws Exception
    public override function processReleasedEvent(allbinaryLayerManager : AllBinaryLayerManager, gameKeyEvent : GameKeyEvent) : Void {
    }

    // throws Exception
    public override function process(allbinaryLayerManager : AllBinaryLayerManager, keyAsInteger : Null&lt;Int&gt;) : Void {
    }

    // throws Exception
    public override function processReleased(allbinaryLayerManager : AllBinaryLayerManager, keyAsInteger : Null&lt;Int&gt;) : Void {
    }

}
// GD_MODULE GD0SACGDN_Anon_init_32_Anon_init_1vy5duq
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_32_Anon_init_1vy5duq extends GDRGameInputProcessor {
    public function new() {
        super();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.hasPressed = false;
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private var hasPressed : Bool;
    // throws Exception
    public override function processEvent(allbinaryLayerManager : AllBinaryLayerManager, gameKeyEvent : GameKeyEvent) : Void {
        this.releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19925].process();
    }

    // throws Exception
    public override function processReleasedEvent(allbinaryLayerManager : AllBinaryLayerManager, gameKeyEvent : GameKeyEvent) : Void {
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19925].processReleased();
        this.releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
    }

}
// GD_MODULE GD0SACGDN_Anon_init_33_1013msu
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layout.GDObjectStrings;
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>import org.allbinary.game.rand.MyRandomFactory;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_33_1013msu extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19930 = "Condition nodeId=N85466 - 19930 type=PosX parameters=Ship,&amp;gt;,50,";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19930 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final size : Int = this.globals.ShipGDGameLayerList.size();
        var ShipGDGameLayer : GDGameLayer = null;
        var Ship : GDObject = null;
        for (index in 0...size) {
            ShipGDGameLayer = (cast this.globals.ShipGDGameLayerList.get(index) : GDGameLayer);
            Ship = ShipGDGameLayer.gdObject;
            if (ShipGDGameLayer.getXP() &gt; 50) {
                return true;
            }
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            if (true) {
                throw new jre.lang.JavaException();
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19930, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_34_08t4ux9
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_34_08t4ux9 extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19973 = "Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19973 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.logUtil.putF(this.CONDITION_AS_STRING_19973, this, this.commonStrings.PROCESS);
        this.globals.inputProcessorArray[Canvas.RIGHT] = new GD0SACGDN_Anon_init_34_Anon_init_0f070gv();
        final size : Int = InputFactory.getInstance().MAX;
        for (index in 0...size) {
            if (index != Canvas.RIGHT) {
                this.globals.unmappedInputProcessorArray[index] = new GD0SACGDN_Anon_init_34_Anon_init_1cl6so5();
            }
        }
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19973] = new GDNode(19973);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19973, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_34_Anon_init_0f070gv
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDCustomGameLayer;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_34_Anon_init_0f070gv extends GDRGameInputProcessor {
    public function new() {
        super();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.hasPressed = false;
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private var hasPressed : Bool;
    // throws Exception
    public override function processEvent(allbinaryLayerManager : AllBinaryLayerManager, gameKeyEvent : GameKeyEvent) : Void {
        this.releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19987].process();
    }

    // throws Exception
    public override function processReleasedEvent(allbinaryLayerManager : AllBinaryLayerManager, gameKeyEvent : GameKeyEvent) : Void {
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_19987].processReleased();
        this.releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
    }

}
// GD_MODULE GD0SACGDN_Anon_init_34_Anon_init_1cl6so5
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_34_Anon_init_1cl6so5 extends GameInputProcessor {
    public function new() {
        super();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.hasPressed = false;
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private var hasPressed : Bool;
    // throws Exception
    public override function processEvent(allbinaryLayerManager : AllBinaryLayerManager, gameKeyEvent : GameKeyEvent) : Void {
    }

    // throws Exception
    public override function processReleasedEvent(allbinaryLayerManager : AllBinaryLayerManager, gameKeyEvent : GameKeyEvent) : Void {
    }

    // throws Exception
    public override function process(allbinaryLayerManager : AllBinaryLayerManager, keyAsInteger : Null&lt;Int&gt;) : Void {
    }

    // throws Exception
    public override function processReleased(allbinaryLayerManager : AllBinaryLayerManager, keyAsInteger : Null&lt;Int&gt;) : Void {
    }

}
// GD_MODULE GD0SACGDN_Anon_init_35_0t21gyj
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>import org.allbinary.thread.NullRunnable;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_35_0t21gyj extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_19992 = "Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_19992 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final size : Int = this.globals.ShipGDGameLayerList.size();
        var ShipGDGameLayer : GDGameLayer = null;
        var Ship : GDObject = null;
        for (index in 0...size) {
            ShipGDGameLayer = (cast this.globals.ShipGDGameLayerList.get(index) : GDGameLayer);
            Ship = ShipGDGameLayer.gdObject;
            if (ShipGDGameLayer.getXP() &lt; this.gdUtil.SceneWindowWidth() - 50) {
                return true;
            }
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            if (true) {
                throw new jre.lang.JavaException();
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_19992, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_36_1v27r8h
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_36_1v27r8h extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_20035 = "Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_20035 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.logUtil.putF(this.CONDITION_AS_STRING_20035, this, this.commonStrings.PROCESS);
        this.globals.inputProcessorArray[Canvas.KEY_NUM0] = new GD0SACGDN_Anon_init_36_Anon_init_0x7yfck();
        final size : Int = InputFactory.getInstance().MAX;
        for (index in 0...size) {
            if (index != Canvas.KEY_NUM0) {
                this.globals.unmappedInputProcessorArray[index] = new GD0SACGDN_Anon_init_36_Anon_init_1u89wge();
            }
        }
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_20035] = new GDNode(20035);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20035, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_36_Anon_init_0x7yfck
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>import org.allbinary.game.layout.GDObjectStrings;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_36_Anon_init_0x7yfck extends GDRGameInputProcessor {
    public function new() {
        super();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.hasPressed = false;
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private var hasPressed : Bool;
    // throws Exception
    public override function processEvent(allbinaryLayerManager : AllBinaryLayerManager, gameKeyEvent : GameKeyEvent) : Void {
        this.releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_20049].process();
    }

    // throws Exception
    public override function processReleasedEvent(allbinaryLayerManager : AllBinaryLayerManager, gameKeyEvent : GameKeyEvent) : Void {
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_20049].processReleased();
        this.releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
    }

}
// GD_MODULE GD0SACGDN_Anon_init_36_Anon_init_1u89wge
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_36_Anon_init_1u89wge extends GameInputProcessor {
    public function new() {
        super();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.hasPressed = false;
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private var hasPressed : Bool;
    // throws Exception
    public override function processEvent(allbinaryLayerManager : AllBinaryLayerManager, gameKeyEvent : GameKeyEvent) : Void {
    }

    // throws Exception
    public override function processReleasedEvent(allbinaryLayerManager : AllBinaryLayerManager, gameKeyEvent : GameKeyEvent) : Void {
    }

    // throws Exception
    public override function process(allbinaryLayerManager : AllBinaryLayerManager, keyAsInteger : Null&lt;Int&gt;) : Void {
    }

    // throws Exception
    public override function processReleased(allbinaryLayerManager : AllBinaryLayerManager, keyAsInteger : Null&lt;Int&gt;) : Void {
    }

}
// GD_MODULE GD0SACGDN_Anon_init_37_11dlyk7
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_37_11dlyk7 extends GDNode {
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>    public function new(jarg0 : Any) {
        super(jarg0);
        this.groupLayerManagerListener = GroupLayerManagerListener.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_20054 = "Condition nodeId=N85590 - 20054 type=NbObjet parameters=Bullet,&lt;,1,";
    }

    private final groupLayerManagerListener : GroupLayerManagerListener;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_20054 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final result : Bool = this.processC();
        super.processStatsE();
        return result;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20054, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    // throws Exception
    public override function processC() : Bool {
        final size : Int = this.groupLayerManagerListener.getGroupSize(this.globals.BulletGroupInterface);
        if (size &lt; 1) {
            return true;
        } else {
            return false;
        }
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_38_0644kva
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_38_0644kva extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_20149 = "Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_20149 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        var result : Bool = false;
        final gdGameLayerList2 : BasicArrayList = this.globals.BulletGDGameLayerList;
        final EnemySize3 : Int = this.globals.EnemyGDGameLayerListOfList.size();
        for (EnemyIndex3 in 0...EnemySize3) {
            final gdGameLayerList : BasicArrayList = ((cast this.globals.EnemyGDGameLayerListOfList.get(EnemyIndex3) : BasicArrayList));
            var index2 : Int = 0;
            while (index2 &lt; gdGameLayerList2.size()) {
                final initialSize2 : Int = gdGameLayerList2.size();
                final gameLayer2 : GDGameLayer = (cast gdGameLayerList2.get(index2) : GDGameLayer);
                var index : Int = 0;
                while (index &lt; gdGameLayerList.size()) {
                    final initialSize : Int = gdGameLayerList.size();
                    final gameLayer : GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
                    if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed()) {
                            this.logUtil.putF(this.CONDITION_AS_STRING_20149 + " Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                            return result;
                        }
                        this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                        this.gameGlobals.tempGameLayerArray[9] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[25] = gameLayer;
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

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        var result : Bool = false;
        final gdGameLayerList2 : BasicArrayList = this.globals.BulletGDGameLayerList;
        final EnemySize3 : Int = this.globals.EnemyGDGameLayerListOfList.size();
        for (EnemyIndex3 in 0...EnemySize3) {
            final gdGameLayerList : BasicArrayList = ((cast this.globals.EnemyGDGameLayerListOfList.get(EnemyIndex3) : BasicArrayList));
            final gameLayer2 : GDGameLayer = (cast gdGameLayerList2.get(index3) : GDGameLayer);
            var index : Int = 0;
            while (index &lt; gdGameLayerList.size()) {
                final initialSize : Int = gdGameLayerList.size();
                final gameLayer : GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed()) {
                        this.logUtil.putF(this.CONDITION_AS_STRING_20149 + " Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                        return result;
                    }
                    this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                    this.gameGlobals.tempGameLayerArray[9] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[25] = gameLayer;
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

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        var result : Bool = false;
        try {
            final BulletGDGameLayerList : BasicArrayList = this.globals.BulletGDGameLayerList;
            if (BulletGDGameLayerList.size() == 0) {
                return false;
            }
            final BulletGDGameLayer : GDGameLayer = (cast BulletGDGameLayerList.get(0) : GDGameLayer);
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>            final Bullet : GD0GDObjectsFactory_Bullet = (cast BulletGDGameLayer.gdObject : GD0GDObjectsFactory_Bullet);
            final sizeG25 : Int = this.globals.EnemyGDGameLayerListOfList.size();
            for (indexG25 in 0...sizeG25) {
                final EnemyGDGameLayerList25 : BasicArrayList = (cast this.globals.EnemyGDGameLayerListOfList.get(indexG25) : BasicArrayList);
                if (EnemyGDGameLayerList25.size() == 0) {
                    return false;
                }
                final EnemyGDGameLayer25 : GDGameLayer = (cast EnemyGDGameLayerList25.get(0) : GDGameLayer);
                final Enemy25 : GD0GDObjectsFactory_Enemy = (cast EnemyGDGameLayer25.gdObject : GD0GDObjectsFactory_Enemy);
                if (EnemyGDGameLayer25.getCollidableInferface().isCollision(EnemyGDGameLayer25, BulletGDGameLayer)) {
                    if (EnemyGDGameLayer25.isDestroyed()) {
                        this.logUtil.putF(this.CONDITION_AS_STRING_20149 + " GD Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                        return result;
                    }
                    gameLayerArray[9] = BulletGDGameLayer;
                    gameLayerArray[25] = EnemyGDGameLayer25;
                    result = true;
                }
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20149, this, this.commonStrings.PROCESS, e);
        }
        return result;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_39_0qxh8hc
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_39_0qxh8hc extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_20263 = "Condition nodeId=N85799 - 20263 type=CollisionNP parameters=Bullet,Bomb,,,";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_20263 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        var result : Bool = false;
        final gdGameLayerList2 : BasicArrayList = this.globals.BulletGDGameLayerList;
        final gdGameLayerList : BasicArrayList = this.globals.BombGDGameLayerList;
        var index2 : Int = 0;
        while (index2 &lt; gdGameLayerList2.size()) {
            final initialSize2 : Int = gdGameLayerList2.size();
            final gameLayer2 : GDGameLayer = (cast gdGameLayerList2.get(index2) : GDGameLayer);
            var index : Int = 0;
            while (index &lt; gdGameLayerList.size()) {
                final initialSize : Int = gdGameLayerList.size();
                final gameLayer : GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed()) {
                        this.logUtil.putF(this.CONDITION_AS_STRING_20263 + " Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                        return result;
                    }
                    this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                    this.gameGlobals.tempGameLayerArray[9] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[41] = gameLayer;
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

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        var result : Bool = false;
        final gdGameLayerList2 : BasicArrayList = this.globals.BulletGDGameLayerList;
        final gdGameLayerList : BasicArrayList = this.globals.BombGDGameLayerList;
        final gameLayer2 : GDGameLayer = (cast gdGameLayerList2.get(index3) : GDGameLayer);
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            final gameLayer : GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                if (gameLayer2.isDestroyed()) {
                    this.logUtil.putF(this.CONDITION_AS_STRING_20263 + " Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                    return result;
                }
                this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                this.gameGlobals.tempGameLayerArray[9] = gameLayer2;
                this.gameGlobals.tempGameLayerArray[41] = gameLayer;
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

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        var result : Bool = false;
        try {
            final BulletGDGameLayerList : BasicArrayList = this.globals.BulletGDGameLayerList;
            if (BulletGDGameLayerList.size() == 0) {
                return false;
            }
            final BulletGDGameLayer : GDGameLayer = (cast BulletGDGameLayerList.get(0) : GDGameLayer);
            final Bullet : GD0GDObjectsFactory_Bullet = (cast BulletGDGameLayer.gdObject : GD0GDObjectsFactory_Bullet);
            final BombGDGameLayerList : BasicArrayList = this.globals.BombGDGameLayerList;
            if (BombGDGameLayerList.size() == 0) {
                return false;
            }
            final BombGDGameLayer25 : GDGameLayer = (cast BombGDGameLayerList.get(0) : GDGameLayer);
            final Bomb25 : GD0GDObjectsFactory_Bomb = (cast BombGDGameLayer25.gdObject : GD0GDObjectsFactory_Bomb);
            if (BombGDGameLayer25.getCollidableInferface().isCollision(BombGDGameLayer25, BulletGDGameLayer)) {
                if (BombGDGameLayer25.isDestroyed()) {
                    this.logUtil.putF(this.CONDITION_AS_STRING_20263 + " GD Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                    return result;
                }
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>                gameLayerArray[9] = BulletGDGameLayer;
                gameLayerArray[41] = BombGDGameLayer25;
                result = true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20263, this, this.commonStrings.PROCESS, e);
        }
        return result;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_3_0th4n9d
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_3_0th4n9d extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_17981 = "Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1Count,&lt;,9,: ";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_17981 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.globals.invader1Count &lt; 9) {
            super.processStatsE();
            return true;
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            if (this.globals.invader1Count &lt; 9) {
                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_17981, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_40_0oarv4j
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_40_0oarv4j extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_20359 = "Condition nodeId=N85895 - 20359 type=CollisionNP parameters=Bullet,Base,,,";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_20359 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        var result : Bool = false;
        final gdGameLayerList2 : BasicArrayList = this.globals.BulletGDGameLayerList;
        final gdGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList;
        var index2 : Int = 0;
        while (index2 &lt; gdGameLayerList2.size()) {
            final initialSize2 : Int = gdGameLayerList2.size();
            final gameLayer2 : GDGameLayer = (cast gdGameLayerList2.get(index2) : GDGameLayer);
            var index : Int = 0;
            while (index &lt; gdGameLayerList.size()) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>                final initialSize : Int = gdGameLayerList.size();
                final gameLayer : GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed()) {
                        this.logUtil.putF(this.CONDITION_AS_STRING_20359 + " Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                        return result;
                    }
                    this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                    this.gameGlobals.tempGameLayerArray[9] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[44] = gameLayer;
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

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        var result : Bool = false;
        final gdGameLayerList2 : BasicArrayList = this.globals.BulletGDGameLayerList;
        final gdGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList;
        final gameLayer2 : GDGameLayer = (cast gdGameLayerList2.get(index3) : GDGameLayer);
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            final gameLayer : GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                if (gameLayer2.isDestroyed()) {
                    this.logUtil.putF(this.CONDITION_AS_STRING_20359 + " Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                    return result;
                }
                this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                this.gameGlobals.tempGameLayerArray[9] = gameLayer2;
                this.gameGlobals.tempGameLayerArray[44] = gameLayer;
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

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        var result : Bool = false;
        try {
            final BulletGDGameLayerList : BasicArrayList = this.globals.BulletGDGameLayerList;
            if (BulletGDGameLayerList.size() == 0) {
                return false;
            }
            final BulletGDGameLayer : GDGameLayer = (cast BulletGDGameLayerList.get(0) : GDGameLayer);
            final Bullet : GD0GDObjectsFactory_Bullet = (cast BulletGDGameLayer.gdObject : GD0GDObjectsFactory_Bullet);
            final BaseGDGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList;
            if (BaseGDGameLayerList.size() == 0) {
                return false;
            }
            final BaseGDGameLayer25 : GDGameLayer = (cast BaseGDGameLayerList.get(0) : GDGameLayer);
            final Base25 : GD0GDObjectsFactory_Base = (cast BaseGDGameLayer25.gdObject : GD0GDObjectsFactory_Base);
            if (BaseGDGameLayer25.getCollidableInferface().isCollision(BaseGDGameLayer25, BulletGDGameLayer)) {
                if (BaseGDGameLayer25.isDestroyed()) {
                    this.logUtil.putF(this.CONDITION_AS_STRING_20359 + " GD Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                    return result;
                }
                gameLayerArray[9] = BulletGDGameLayer;
                gameLayerArray[44] = BaseGDGameLayer25;
                result = true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20359, this, this.commonStrings.PROCESS, e);
        }
        return result;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_41_091fv7p
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_41_091fv7p extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_20460 = "Condition nodeId=N85996 - 20460 type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_20460 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            final BulletGDGameLayer : GDGameLayer = gameLayerArray[9];
            final Bullet : GD0GDObjectsFactory_Bullet = (cast BulletGDGameLayer.gdObject : GD0GDObjectsFactory_Bullet);
            if (BulletGDGameLayer.getYP() &lt; -Bullet.Height(null)) {
                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20460, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_42_1fi2ni7
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_42_1fi2ni7 extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_20548 = "Condition nodeId=N86084 - 20548 type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_20548 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            final BombGDGameLayer : GDGameLayer = gameLayerArray[16];
            final Bomb : GD0GDObjectsFactory_Bomb = (cast BombGDGameLayer.gdObject : GD0GDObjectsFactory_Bomb);
            if (BombGDGameLayer.getYP() &gt; this.gdUtil.SceneWindowHeight()) {
                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20548, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_43_1lbptrd
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_43_1lbptrd extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_20608 = "Condition nodeId=N86144 - 20608 type=CollisionNP parameters=Bomb,Base,,,";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_20608 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        var result : Bool = false;
        final gdGameLayerList2 : BasicArrayList = this.globals.BombGDGameLayerList;
        final gdGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList;
        var index2 : Int = 0;
        while (index2 &lt; gdGameLayerList2.size()) {
            final initialSize2 : Int = gdGameLayerList2.size();
            final gameLayer2 : GDGameLayer = (cast gdGameLayerList2.get(index2) : GDGameLayer);
            var index : Int = 0;
            while (index &lt; gdGameLayerList.size()) {
                final initialSize : Int = gdGameLayerList.size();
                final gameLayer : GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed()) {
                        this.logUtil.putF(this.CONDITION_AS_STRING_20608 + " Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                        return result;
                    }
                    this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[1] = gameLayer;
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>                    this.gameGlobals.tempGameLayerArray[16] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[44] = gameLayer;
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

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        var result : Bool = false;
        final gdGameLayerList2 : BasicArrayList = this.globals.BombGDGameLayerList;
        final gdGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList;
        final gameLayer2 : GDGameLayer = (cast gdGameLayerList2.get(index3) : GDGameLayer);
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            final gameLayer : GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                if (gameLayer2.isDestroyed()) {
                    this.logUtil.putF(this.CONDITION_AS_STRING_20608 + " Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                    return result;
                }
                this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                this.gameGlobals.tempGameLayerArray[16] = gameLayer2;
                this.gameGlobals.tempGameLayerArray[44] = gameLayer;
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

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        var result : Bool = false;
        try {
            final BombGDGameLayerList : BasicArrayList = this.globals.BombGDGameLayerList;
            if (BombGDGameLayerList.size() == 0) {
                return false;
            }
            final BombGDGameLayer : GDGameLayer = (cast BombGDGameLayerList.get(0) : GDGameLayer);
            final Bomb : GD0GDObjectsFactory_Bomb = (cast BombGDGameLayer.gdObject : GD0GDObjectsFactory_Bomb);
            final BaseGDGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList;
            if (BaseGDGameLayerList.size() == 0) {
                return false;
            }
            final BaseGDGameLayer25 : GDGameLayer = (cast BaseGDGameLayerList.get(0) : GDGameLayer);
            final Base25 : GD0GDObjectsFactory_Base = (cast BaseGDGameLayer25.gdObject : GD0GDObjectsFactory_Base);
            if (BaseGDGameLayer25.getCollidableInferface().isCollision(BaseGDGameLayer25, BombGDGameLayer)) {
                if (BaseGDGameLayer25.isDestroyed()) {
                    this.logUtil.putF(this.CONDITION_AS_STRING_20608 + " GD Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                    return result;
                }
                gameLayerArray[16] = BombGDGameLayer;
                gameLayerArray[44] = BaseGDGameLayer25;
                result = true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20608, this, this.commonStrings.PROCESS, e);
        }
        return result;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_44_0mh0ocq
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_44_0mh0ocq extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.resources = GD0SpecialAnimationGDResources.getInstance();
        this.EVENT_AS_STRING_20722 = "Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable=";
        this.CONDITION_AS_STRING_20727 = "Condition nodeId=N86263 - 20727 type=Timer parameters=,15,UFOTimer,";
    }

    private final gameTickTimeDelayHelper : GameTickTimeDelayHelper;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final resources : GD0SpecialAnimationGDResources;
    private final EVENT_AS_STRING_20722 : String;
    private final CONDITION_AS_STRING_20727 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.globals.UFOTimerTimeDelayHelper.delay = (1000 * 15);
        if (this.globals.UFOTimerTimeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
            return true;
        } else {
            return false;
        }
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20727, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_45_0b3akf0
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>import org.allbinary.game.canvas.GDExtensionGDNodes;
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_45_0b3akf0 extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.groupLayerManagerListener = GroupLayerManagerListener.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_20749 = "Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,";
    }

    private final groupLayerManagerListener : GroupLayerManagerListener;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_20749 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final result : Bool = this.processC();
        super.processStatsE();
        return result;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20749, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    // throws Exception
    public override function processC() : Bool {
        final size : Int = this.groupLayerManagerListener.getGroupSize(this.globals.UFOGroupInterface);
        if (size &lt; 1) {
            return true;
        } else {
            return false;
        }
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_46_1gz86ee
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_46_1gz86ee extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.CONDITION_AS_STRING_20833 = "Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,";
    }

    private final CONDITION_AS_STRING_20833 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20833, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_47_1k1dgj4
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>import org.allbinary.game.input.GDRGameInputProcessor;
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_47_1k1dgj4 extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_20882 = "Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,Bullet,,,";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_20882 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        var result : Bool = false;
        final gdGameLayerList2 : BasicArrayList = this.globals.UFOGDGameLayerList;
        final gdGameLayerList : BasicArrayList = this.globals.BulletGDGameLayerList;
        var index2 : Int = 0;
        while (index2 &lt; gdGameLayerList2.size()) {
            final initialSize2 : Int = gdGameLayerList2.size();
            final gameLayer2 : GDGameLayer = (cast gdGameLayerList2.get(index2) : GDGameLayer);
            var index : Int = 0;
            while (index &lt; gdGameLayerList.size()) {
                final initialSize : Int = gdGameLayerList.size();
                final gameLayer : GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed()) {
                        this.logUtil.putF(this.CONDITION_AS_STRING_20882 + " Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                        return result;
                    }
                    this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                    this.gameGlobals.tempGameLayerArray[15] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[34] = gameLayer;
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

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        var result : Bool = false;
        final gdGameLayerList2 : BasicArrayList = this.globals.UFOGDGameLayerList;
        final gdGameLayerList : BasicArrayList = this.globals.BulletGDGameLayerList;
        final gameLayer2 : GDGameLayer = (cast gdGameLayerList2.get(index3) : GDGameLayer);
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            final gameLayer : GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                if (gameLayer2.isDestroyed()) {
                    this.logUtil.putF(this.CONDITION_AS_STRING_20882 + " Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                    return result;
                }
                this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                this.gameGlobals.tempGameLayerArray[15] = gameLayer2;
                this.gameGlobals.tempGameLayerArray[34] = gameLayer;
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

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        var result : Bool = false;
        try {
            final BulletGDGameLayerList : BasicArrayList = this.globals.BulletGDGameLayerList;
            if (BulletGDGameLayerList.size() == 0) {
                return false;
            }
            final BulletGDGameLayer25 : GDGameLayer = (cast BulletGDGameLayerList.get(0) : GDGameLayer);
            final Bullet25 : GD0GDObjectsFactory_Bullet = (cast BulletGDGameLayer25.gdObject : GD0GDObjectsFactory_Bullet);
            final UFOGDGameLayerList : BasicArrayList = this.globals.UFOGDGameLayerList;
            if (UFOGDGameLayerList.size() == 0) {
                return false;
            }
            final UFOGDGameLayer : GDGameLayer = (cast UFOGDGameLayerList.get(0) : GDGameLayer);
            final UFO : GD0GDObjectsFactory_UFO = (cast UFOGDGameLayer.gdObject : GD0GDObjectsFactory_UFO);
            if (BulletGDGameLayer25.getCollidableInferface().isCollision(BulletGDGameLayer25, UFOGDGameLayer)) {
                if (BulletGDGameLayer25.isDestroyed()) {
                    this.logUtil.putF(this.CONDITION_AS_STRING_20882 + " GD Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                    return result;
                }
                gameLayerArray[15] = UFOGDGameLayer;
                gameLayerArray[34] = BulletGDGameLayer25;
                result = true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_20882, this, this.commonStrings.PROCESS, e);
        }
        return result;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_48_0ort1lt
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>import org.allbinary.graphics.displayable.screen.DisplayPointScalar;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_48_0ort1lt extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.groupLayerManagerListener = GroupLayerManagerListener.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_21019 = "Condition nodeId=N86555 - 21019 type=NbObjet parameters=Enemy,=,0,";
    }

    private final groupLayerManagerListener : GroupLayerManagerListener;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_21019 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final result : Bool = this.processC();
        super.processStatsE();
        return result;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_21019, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    // throws Exception
    public override function processC() : Bool {
        final size : Int = this.groupLayerManagerListener.getGroupSize(this.globals.EnemyGroupInterface);
        if (size == 0) {
            return true;
        } else {
            return false;
        }
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_49_0cuklpz
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_49_0cuklpz extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_21177 = "Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters=";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_21177 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        var result : Bool = false;
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21179].process()) {
            result = true;
        }
        if (result) {
            this.processSub();
            return result;
        }
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21198].process()) {
            result = true;
        }
        if (result) {
            this.processSub();
            return result;
        }
        return result;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21179].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.processMotionSub(motionGestureEvent, lastMotionGestureInput);
            return true;
        }
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21198].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.processMotionSub(motionGestureEvent, lastMotionGestureInput);
            return true;
        }
        return false;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21179].processGD(gameLayerArray)) {
            this.processArraySub(gameLayerArray);
            return true;
        }
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21198].processGD(gameLayerArray)) {
            this.processArraySub(gameLayerArray);
            return true;
        }
        return false;
    }

    // throws Exception
    public override function processSub() : Void {
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21224].process();
    }

    // throws Exception
    public override function processMotionSub(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Void {
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21224].processMotion(motionGestureEvent, lastMotionGestureInput);
    }

    // throws Exception
    public override function processArraySub(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Void {
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21224].processGD(gameLayerArray);
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_4_1vsyele
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_4_1vsyele extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_18246 = "Condition nodeId=N83782 - 18246 type=NumberVariable parameters=controlsTimeoutTime,=,-1,";
    }

    private final gameTickTimeDelayHelper : GameTickTimeDelayHelper;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_18246 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        var result : Bool = false;
        if (this.gameGlobals.controlsTimeoutTime == -haxe.Int64.ofInt(1)) {
            result = true;
        } else {
        }
        super.processStatsE();
        return result;
    }

    // throws Exception
    public override function processIndex(index : Int) : Bool {
        super.processIndexStats(index);
        return this.process();
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18246, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_50_0lsgc2a
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_50_0lsgc2a extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_21179 = "Condition nodeId=N86715 - 21179 type=CollisionNP parameters=Ship,Enemy,,,";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_21179 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        var result : Bool = false;
        final gdGameLayerList2 : BasicArrayList = this.globals.ShipGDGameLayerList;
        final EnemySize3 : Int = this.globals.EnemyGDGameLayerListOfList.size();
        for (EnemyIndex3 in 0...EnemySize3) {
            final gdGameLayerList : BasicArrayList = ((cast this.globals.EnemyGDGameLayerListOfList.get(EnemyIndex3) : BasicArrayList));
            var index2 : Int = 0;
            while (index2 &lt; gdGameLayerList2.size()) {
                final initialSize2 : Int = gdGameLayerList2.size();
                final gameLayer2 : GDGameLayer = (cast gdGameLayerList2.get(index2) : GDGameLayer);
                var index : Int = 0;
                while (index &lt; gdGameLayerList.size()) {
                    final initialSize : Int = gdGameLayerList.size();
                    final gameLayer : GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
                    if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>                        if (gameLayer2.isDestroyed()) {
                            this.logUtil.putF(this.CONDITION_AS_STRING_21179 + " Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                            return result;
                        }
                        this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                        this.gameGlobals.tempGameLayerArray[7] = gameLayer2;
                        this.gameGlobals.tempGameLayerArray[25] = gameLayer;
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

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        var result : Bool = false;
        final gdGameLayerList2 : BasicArrayList = this.globals.ShipGDGameLayerList;
        final EnemySize3 : Int = this.globals.EnemyGDGameLayerListOfList.size();
        for (EnemyIndex3 in 0...EnemySize3) {
            final gdGameLayerList : BasicArrayList = ((cast this.globals.EnemyGDGameLayerListOfList.get(EnemyIndex3) : BasicArrayList));
            final gameLayer2 : GDGameLayer = (cast gdGameLayerList2.get(index3) : GDGameLayer);
            var index : Int = 0;
            while (index &lt; gdGameLayerList.size()) {
                final initialSize : Int = gdGameLayerList.size();
                final gameLayer : GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed()) {
                        this.logUtil.putF(this.CONDITION_AS_STRING_21179 + " Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                        return result;
                    }
                    this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                    this.gameGlobals.tempGameLayerArray[7] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[25] = gameLayer;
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

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        var result : Bool = false;
        try {
            final ShipGDGameLayerList : BasicArrayList = this.globals.ShipGDGameLayerList;
            if (ShipGDGameLayerList.size() == 0) {
                return false;
            }
            final ShipGDGameLayer : GDGameLayer = (cast ShipGDGameLayerList.get(0) : GDGameLayer);
            final Ship : GD0GDObjectsFactory_Ship = (cast ShipGDGameLayer.gdObject : GD0GDObjectsFactory_Ship);
            final sizeG25 : Int = this.globals.EnemyGDGameLayerListOfList.size();
            for (indexG25 in 0...sizeG25) {
                final EnemyGDGameLayerList25 : BasicArrayList = (cast this.globals.EnemyGDGameLayerListOfList.get(indexG25) : BasicArrayList);
                if (EnemyGDGameLayerList25.size() == 0) {
                    return false;
                }
                final EnemyGDGameLayer25 : GDGameLayer = (cast EnemyGDGameLayerList25.get(0) : GDGameLayer);
                final Enemy25 : GD0GDObjectsFactory_Enemy = (cast EnemyGDGameLayer25.gdObject : GD0GDObjectsFactory_Enemy);
                if (EnemyGDGameLayer25.getCollidableInferface().isCollision(EnemyGDGameLayer25, ShipGDGameLayer)) {
                    if (EnemyGDGameLayer25.isDestroyed()) {
                        this.logUtil.putF(this.CONDITION_AS_STRING_21179 + " GD Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                        return result;
                    }
                    gameLayerArray[7] = ShipGDGameLayer;
                    gameLayerArray[25] = EnemyGDGameLayer25;
                    result = true;
                }
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_21179, this, this.commonStrings.PROCESS, e);
        }
        return result;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_51_0fyyflw
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_51_0fyyflw extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_21198 = "Condition nodeId=N86734 - 21198 type=CollisionNP parameters=Ship,Bomb,,,";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_21198 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        var result : Bool = false;
        final gdGameLayerList2 : BasicArrayList = this.globals.ShipGDGameLayerList;
        final gdGameLayerList : BasicArrayList = this.globals.BombGDGameLayerList;
        var index2 : Int = 0;
        while (index2 &lt; gdGameLayerList2.size()) {
            final initialSize2 : Int = gdGameLayerList2.size();
            final gameLayer2 : GDGameLayer = (cast gdGameLayerList2.get(index2) : GDGameLayer);
            var index : Int = 0;
            while (index &lt; gdGameLayerList.size()) {
                final initialSize : Int = gdGameLayerList.size();
                final gameLayer : GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed()) {
                        this.logUtil.putF(this.CONDITION_AS_STRING_21198 + " Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                        return result;
                    }
                    this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                    this.gameGlobals.tempGameLayerArray[7] = gameLayer2;
                    this.gameGlobals.tempGameLayerArray[41] = gameLayer;
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>                    result = true;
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

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        var result : Bool = false;
        final gdGameLayerList2 : BasicArrayList = this.globals.ShipGDGameLayerList;
        final gdGameLayerList : BasicArrayList = this.globals.BombGDGameLayerList;
        final gameLayer2 : GDGameLayer = (cast gdGameLayerList2.get(index3) : GDGameLayer);
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            final gameLayer : GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                if (gameLayer2.isDestroyed()) {
                    this.logUtil.putF(this.CONDITION_AS_STRING_21198 + " Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                    return result;
                }
                this.gameGlobals.tempGameLayerArray[0] = gameLayer2;
                this.gameGlobals.tempGameLayerArray[1] = gameLayer;
                this.gameGlobals.tempGameLayerArray[7] = gameLayer2;
                this.gameGlobals.tempGameLayerArray[41] = gameLayer;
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

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        var result : Bool = false;
        try {
            final ShipGDGameLayerList : BasicArrayList = this.globals.ShipGDGameLayerList;
            if (ShipGDGameLayerList.size() == 0) {
                return false;
            }
            final ShipGDGameLayer : GDGameLayer = (cast ShipGDGameLayerList.get(0) : GDGameLayer);
            final Ship : GD0GDObjectsFactory_Ship = (cast ShipGDGameLayer.gdObject : GD0GDObjectsFactory_Ship);
            final BombGDGameLayerList : BasicArrayList = this.globals.BombGDGameLayerList;
            if (BombGDGameLayerList.size() == 0) {
                return false;
            }
            final BombGDGameLayer25 : GDGameLayer = (cast BombGDGameLayerList.get(0) : GDGameLayer);
            final Bomb25 : GD0GDObjectsFactory_Bomb = (cast BombGDGameLayer25.gdObject : GD0GDObjectsFactory_Bomb);
            if (BombGDGameLayer25.getCollidableInferface().isCollision(BombGDGameLayer25, ShipGDGameLayer)) {
                if (BombGDGameLayer25.isDestroyed()) {
                    this.logUtil.putF(this.CONDITION_AS_STRING_21198 + " GD Collision not allowed is already destroyed", this, this.commonStrings.PROCESS);
                    return result;
                }
                gameLayerArray[7] = ShipGDGameLayer;
                gameLayerArray[41] = BombGDGameLayer25;
                result = true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_21198, this, this.commonStrings.PROCESS, e);
        }
        return result;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_5_10fypys
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_5_10fypys extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_18306 = "Condition nodeId=N83842 - 18306 type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,";
    }

    private final gameTickTimeDelayHelper : GameTickTimeDelayHelper;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_18306 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        var result : Bool = false;
        if (this.gameGlobals.controlsTimeoutTime &lt; gameTickTimeDelayHelper.startTime - 3000) {
            result = true;
        } else {
        }
        super.processStatsE();
        return result;
    }

    // throws Exception
    public override function processIndex(index : Int) : Bool {
        super.processIndexStats(index);
        return this.process();
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18306, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_6_07avscu
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>import org.allbinary.game.configuration.persistance.JSONPersistance;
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_6_07avscu extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.resources = GD0SpecialAnimationGDResources.getInstance();
        this.EVENT_AS_STRING_18375 = "Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable=";
        this.CONDITION_AS_STRING_18380 = "Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,";
    }

    private final gameTickTimeDelayHelper : GameTickTimeDelayHelper;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final resources : GD0SpecialAnimationGDResources;
    private final EVENT_AS_STRING_18375 : String;
    private final CONDITION_AS_STRING_18380 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.globals.InvaderTimerTimeDelayHelper.delay = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.divide(1000 * this.gdUtil.Variable(this.globals.delayNominator), this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator))));
        if (this.globals.InvaderTimerTimeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
            return true;
        } else {
            return false;
        }
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18380, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_7_0uc50wo
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_7_0uc50wo extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_18461 = "Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters=";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_18461 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        var result : Bool = true;
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18463].process()) {
            result = false;
        }
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18481].process()) {
            result = false;
        }
        if (result) {
            this.processSub();
        }
        return result;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        var result : Bool = true;
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18463].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            result = false;
        }
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18481].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            result = false;
        }
        if (result) {
            this.processMotionSub(motionGestureEvent, lastMotionGestureInput);
        }
        return result;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>        super.processGDStats(gameLayerArray);
        var result : Bool = true;
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18463].processGD(gameLayerArray)) {
            result = false;
        }
        if (!this.gameGlobals.nodeArray[this.gameGlobals.NODE_18481].processGD(gameLayerArray)) {
            result = false;
        }
        if (result) {
            this.processArraySub(gameLayerArray);
        }
        return result;
    }

    // throws Exception
    public override function processSub() : Void {
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506].processCreate();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18528].process();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506].processEnd();
    }

    // throws Exception
    public override function processMotionSub(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Void {
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506].processCreate();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18528].processMotion(motionGestureEvent, lastMotionGestureInput);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506].processEnd();
    }

    // throws Exception
    public override function processArraySub(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Void {
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506].processGD(this.gameGlobals.tempGameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18528].processGD(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506].processEnd();
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_8_1yg8ytl
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_8_1yg8ytl extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_18463 = "Condition nodeId=N83999 - 18463 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_18463 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.globals.bombCount &lt; this.gdUtil.Variable(this.globals.BOMB_MAX)) {
            super.processStatsE();
            return true;
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            final Invader1GDGameLayer : GDGameLayer = gameLayerArray[4];
            final Invader1 : GD0GDObjectsFactory_Invader1 = (cast Invader1GDGameLayer.gdObject : GD0GDObjectsFactory_Invader1);
            if (this.globals.bombCount &lt; this.gdUtil.Variable(this.globals.BOMB_MAX)) {
                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18463, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD0SACGDN_Anon_init_9_12jqy8v
/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>import org.allbinary.game.physics.velocity.VelocityProperties;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.logic.system.os.GenericOperatingSystem;
import org.allbinary.logic.system.os.OperatingSystemFactory;
import org.allbinary.thread.ABRunnable;
import org.allbinary.game.layout.GDUtil;

@:allow(org.allbinary.game.canvas) class GD0SACGDN_Anon_init_9_12jqy8v extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_18481 = "Condition nodeId=N84017 - 18481 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD0SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_18481 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.globals.randomValue &lt; this.gdUtil.Variable(this.globals.bombFrequency)) {
            super.processStatsE();
            return true;
        }
        super.processStatsE();
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            final Invader1GDGameLayer : GDGameLayer = gameLayerArray[4];
            final Invader1 : GD0GDObjectsFactory_Invader1 = (cast Invader1GDGameLayer.gdObject : GD0GDObjectsFactory_Invader1);
            if (this.globals.randomValue &lt; this.gdUtil.Variable(this.globals.bombFrequency)) {
                return true;
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_18481, this, this.commonStrings.PROCESS, e);
        }
        return false;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

//LayoutCondition name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
@:allow(org.allbinary.game.canvas) class GD1SpecialAnimationConditionGDNodes extends SpecialAnimation {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstance() : GD1SpecialAnimationConditionGDNodes {
        if (GD1SpecialAnimationConditionGDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1SpecialAnimationConditionGDNodes.instance = new GD1SpecialAnimationConditionGDNodes();
        }
        return (cast GD1SpecialAnimationConditionGDNodes.instance : GD1SpecialAnimationConditionGDNodes);
    }

    private final nullUtil : NullUtil;
    private final arrayUtil : ArrayUtil;
    private final stringUtil : StringUtil;
    private final EMPTY_STRING : String;
    private final touchScreenFactory : TouchScreenFactory;
    private final touchMotionGestureFactory : TouchMotionGestureFactory;
    private final rectangleCollisionUtil : RectangleCollisionUtil;
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory;
    private final groupLayerManagerListener : GroupLayerManagerListener;
    private final gameGlobalsFactory : GameGlobalsFactory;
    private final gdNodes : GDNodes;
    private final objectStrings : GDObjectStrings;
    private final gdNodeStatsFactory : BaseGDNodeStats;
    private final gameTickTimeDelayHelper : GameTickTimeDelayHelper;
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton;
    private final gdBehaviorUtil : GDBehaviorUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD1SpecialAnimationGlobals;
    private final gdObjectsFactory : GD1GDObjectsFactory;
    private final imageResources : GD1SpecialAnimationImageResources;
    private final resources : GD1SpecialAnimationGDResources;
    public function new() {
        super(AnimationBehavior.getInstance());
        this.nullUtil = NullUtil.getInstance();
        this.arrayUtil = ArrayUtil.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.EMPTY_STRING = this.stringUtil.EMPTY_STRING;
        this.touchScreenFactory = TouchScreenFactory.getInstance();
        this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        this.groupLayerManagerListener = GroupLayerManagerListener.getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
        this.gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(1);
        this.objectStrings = GDObjectStrings.getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
        this.gdBehaviorUtil = GDBehaviorUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.gdObjectsFactory = GD1GDObjectsFactory.getInstance();
        this.imageResources = GD1SpecialAnimationImageResources.getInstance();
        this.resources = GD1SpecialAnimationGDResources.getInstance();
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
            final NODE_22255 : GDNode = new GD1SACGDN_Anon_init_1_0azyboh(22255);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22255] != null) {
                throw new jre.lang.JavaException("22255");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22255] = NODE_22255;
            final NODE_22392 : GDNode = new GD1SACGDN_Anon_init_2_1gwieqj(22392);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22392] != null) {
                throw new jre.lang.JavaException("22392");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22392] = NODE_22392;
            final NODE_22429 : GDNode = new GD1SACGDN_Anon_init_3_1jyif7x(22429);
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22429] != null) {
                throw new jre.lang.JavaException("22429");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22429] = NODE_22429;
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}
// GD_MODULE GD1SACGDN_Anon_init_1_0azyboh
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD1SACGDN_Anon_init_1_0azyboh extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
        this.CONDITION_AS_STRING_22255 = "Condition nodeId=N87791 - 22255 type=DepartScene parameters=,";
    }

    private final gameGlobalsFactory : GameGlobalsFactory;
    private final CONDITION_AS_STRING_22255 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobalsFactory.newCanvas) {
            this.logUtil.putF(this.CONDITION_AS_STRING_22255, this, this.commonStrings.PROCESS);
            return true;
        }
        return false;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_22255, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD1SACGDN_Anon_init_2_1gwieqj
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD1SACGDN_Anon_init_2_1gwieqj extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_22392 = "Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,";
        this.released = true;
    }

    private final touchMotionGestureFactory : TouchMotionGestureFactory;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD1SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_22392 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_22406].process();
        return true;
    }

    private var released : Bool;
    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (motionGestureEvent.getMotionGesture() == this.touchMotionGestureFactory.RELEASED) {
            this.released = true;
            return false;
        }
        if (motionGestureEvent.getMotionGesture() == this.touchMotionGestureFactory.PRESSED) {
            this.released = false;
        }
        if (this.released) {
            return false;
        }
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_22406].processMotion(motionGestureEvent, lastMotionGestureInput);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        this.processReleasedStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_22406].processReleased();
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_22392, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD1SACGDN_Anon_init_3_1jyif7x
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>import org.allbinary.game.score.HighScores;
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD1SACGDN_Anon_init_3_1jyif7x extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.CONDITION_AS_STRING_22429 = "Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,";
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD1SpecialAnimationGlobals;
    private final CONDITION_AS_STRING_22429 : String;
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.logUtil.putF(this.CONDITION_AS_STRING_22429, this, this.commonStrings.PROCESS);
        this.globals.anyKeyProcessorArray[0] = new GD1SACGDN_Anon_init_3_Anon_init__1vbbo1h();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_22429] = new GDNode(22429);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        try {
            return this.process();
        } catch (e : haxe.Exception) {
            this.logUtil.put(jre.lang.JavaField.text(this.commonStrings.EXCEPTION_LABEL) + this.CONDITION_AS_STRING_22429, this, this.commonStrings.PROCESS, e);
        }
        return true;
    }

    public override function processGDGameLayer(gameLayer : GDGameLayer, x : Int, y : Int) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        this.processGDObject(gdObject, x, y);
    }

    public override function processGDObject(gdObject : GDObject, x : Int, y : Int) : Void {
        throw new jre.lang.JavaException();
    }

}
// GD_MODULE GD1SACGDN_Anon_init_3_Anon_init__1vbbo1h
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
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
import org.allbinary.game.layout.BaseGDNodeStats;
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

@:allow(org.allbinary.game.canvas) class GD1SACGDN_Anon_init_3_Anon_init__1vbbo1h extends GDRGameInputProcessor {
    public function new() {
        super();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = GD1SpecialAnimationGlobals.getInstance();
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final globals : GD1SpecialAnimationGlobals;
    // throws Exception
    public override function process(allbinaryLayerManager : AllBinaryLayerManager, keyAsInteger : Null&lt;Int&gt;) : Void {
        this.releasedGameInputProcessor.process(allbinaryLayerManager, keyAsInteger);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_22440].process();
    }

    // throws Exception
    public override function processReleased(allbinaryLayerManager : AllBinaryLayerManager, keyAsInteger : Null&lt;Int&gt;) : Void {
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_22440].processReleased();
        this.releasedGameInputProcessor.processReleased(allbinaryLayerManager, keyAsInteger);
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
