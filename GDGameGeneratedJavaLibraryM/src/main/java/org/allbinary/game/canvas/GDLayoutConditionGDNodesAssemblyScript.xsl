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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.canvas.GameGlobalsFactory
// import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.input.GDRGameInputProcessor
// import org.allbinary.game.score.HighScore
// import org.allbinary.game.score.HighScores
// import org.allbinary.game.input.GameInputProcessor
// import org.allbinary.game.input.InputFactory
// import org.allbinary.game.input.event.GameKeyEvent
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDCustomGameLayer
// import org.allbinary.game.layer.GDGameLayerFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layout.GDNodes
// import org.allbinary.game.layout.GDNodeUtil
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.game.layer.identification.GroupLayerManagerListener
// import org.allbinary.game.layout.GDObjectStrings
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.graphics.displayable.screen.DisplayPointScalar
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.layer.AllBinaryLayerManager
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.input.motion.button.TouchScreenFactory
// import org.allbinary.math.LayerDistanceUtil
// import org.allbinary.math.RectangleCollisionUtil
// import org.allbinary.thread.NullRunnable
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.time.GameTickTimeDelayHelperFactory
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.game.layer.behavior.GDBehaviorUtil
// import org.allbinary.game.physics.velocity.VelocityProperties
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.logic.system.os.GenericOperatingSystem
// import org.allbinary.logic.system.os.OperatingSystemFactory
// import org.allbinary.thread.ABRunnable
// import org.allbinary.game.layout.GDUtil

//LayoutCondition name=Phase1
@global export class GD0SpecialAnimationConditionGDNodes extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0SpecialAnimationConditionGDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0SpecialAnimationConditionGDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0SpecialAnimationConditionGDNodes.jclinitDone = true;
        GD0SpecialAnimationConditionGDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0SpecialAnimationConditionGDNodes.jclinit();
        return GD0SpecialAnimationConditionGDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0SpecialAnimationConditionGDNodes.jclinit();
        GD0SpecialAnimationConditionGDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0SpecialAnimationConditionGDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    stringUtil: StringUtil | null = null;
    EMPTY_STRING: string | null = null;
    touchScreenFactory: TouchScreenFactory | null = null;
    touchMotionGestureFactory: TouchMotionGestureFactory | null = null;
    rectangleCollisionUtil: RectangleCollisionUtil | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    groupLayerManagerListener: GroupLayerManagerListener | null = null;
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    gdNodes: GDNodes | null = null;
    objectStrings: GDObjectStrings | null = null;
    gdNodeStatsFactory: BaseGDNodeStats | null = null;
    gameTickTimeDelayHelper: GameTickTimeDelayHelper | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    gdBehaviorUtil: GDBehaviorUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;
    imageResources: GD0SpecialAnimationImageResources | null = null;
    resources: GD0SpecialAnimationGDResources | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes(): void {
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.EMPTY_STRING = this.stringUtil!.EMPTY_STRING;
    this.touchScreenFactory = TouchScreenFactory.getInstance();
    this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
    this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.groupLayerManagerListener = GroupLayerManagerListener.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.gdNodes = jnp&lt;GDNodeUtil | null&gt;(GDNodeUtil.getInstance()).getOrCreateInstance(0);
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
    }
    

    static getInstance(): GD0SpecialAnimationConditionGDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD0SpecialAnimationConditionGDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0SpecialAnimationConditionGDNodes().jinit_GD0SpecialAnimationConditionGDNodes_0(); if (JThrowable.pending !== null) return null; GD0SpecialAnimationConditionGDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0SpecialAnimationConditionGDNodes | null&gt;(GD0SpecialAnimationConditionGDNodes.instance);
    }
    

    jinit_GD0SpecialAnimationConditionGDNodes_0(): GD0SpecialAnimationConditionGDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD0SpecialAnimationConditionGDNodes(); if (JThrowable.pending !== null) return this;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            let scale: f32 = jnn(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
            let NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_1().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_1_1(</xsl:text><xsl:value-of select="$node17119"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>, NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>); if (JThrowable.pending !== null) break;
            let NODE_17961: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_2().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_2_1(17961); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17961) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17961")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17961, NODE_17961); if (JThrowable.pending !== null) break;
            let NODE_17981: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_3().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_3_1(17981); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17981) != null) { if (JThrowable.pending !== null) break;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17981")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17981, NODE_17981); if (JThrowable.pending !== null) break;
            let NODE_18246: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_4().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_4_1(18246); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18246) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18246")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18246, NODE_18246); if (JThrowable.pending !== null) break;
            let NODE_18306: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_5().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_5_1(18306); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18306) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18306")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18306, NODE_18306); if (JThrowable.pending !== null) break;
            let NODE_18380: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_6().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_6_1(18380); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18380) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18380")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18380, NODE_18380); if (JThrowable.pending !== null) break;
            let NODE_18461: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_7().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_7_1(18461); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18461) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18461")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18461, NODE_18461); if (JThrowable.pending !== null) break;
            let NODE_18463: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_8().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_8_1(18463); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18463) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18463")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18463, NODE_18463); if (JThrowable.pending !== null) break;
            let NODE_18481: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_9().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_9_1(18481); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18481) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18481")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18481, NODE_18481); if (JThrowable.pending !== null) break;
            let NODE_18615: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_10().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_10_1(18615); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18615) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18615")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18615, NODE_18615); if (JThrowable.pending !== null) break;
            let NODE_18617: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_11().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_11_1(18617); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18617) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18617")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18617, NODE_18617); if (JThrowable.pending !== null) break;
            let NODE_18635: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_12().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_12_1(18635); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18635) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18635")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18635, NODE_18635); if (JThrowable.pending !== null) break;
            let NODE_18775: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_13().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_13_1(18775); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18775) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18775")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18775, NODE_18775); if (JThrowable.pending !== null) break;
            let NODE_18777: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_14().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_14_1(18777); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18777) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18777")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18777, NODE_18777); if (JThrowable.pending !== null) break;
            let NODE_18795: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_15().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_15_1(18795); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18795) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18795")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18795, NODE_18795); if (JThrowable.pending !== null) break;
            let NODE_18975: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_16().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_16_1(18975); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18975) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18975")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18975, NODE_18975); if (JThrowable.pending !== null) break;
            let NODE_19034: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_17().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_17_1(19034); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19034) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19034")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19034, NODE_19034); if (JThrowable.pending !== null) break;
            let NODE_19077: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_18().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_18_1(19077); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19077) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19077")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19077, NODE_19077); if (JThrowable.pending !== null) break;
            let NODE_19171: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_19().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_19_1(19171); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19171) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19171")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19171, NODE_19171); if (JThrowable.pending !== null) break;
            let NODE_19241: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_20().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_20_1(19241); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19241) != null) { if (JThrowable.pending !== null) break;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19241")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19241, NODE_19241); if (JThrowable.pending !== null) break;
            let NODE_19301: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_21().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_21_1(19301); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19301) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19301")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19301, NODE_19301); if (JThrowable.pending !== null) break;
            let NODE_19361: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_22().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_22_1(19361); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19361) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19361")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19361, NODE_19361); if (JThrowable.pending !== null) break;
            let NODE_19421: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_23().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_23_1(19421); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19421) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19421")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19421, NODE_19421); if (JThrowable.pending !== null) break;
            let NODE_19481: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_24().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_24_1(19481); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19481) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19481")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19481, NODE_19481); if (JThrowable.pending !== null) break;
            let NODE_19564: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_25().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_25_1(19564); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19564) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19564")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19564, NODE_19564); if (JThrowable.pending !== null) break;
            let NODE_19657: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_26().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_26_1(19657); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19657) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19657")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19657, NODE_19657); if (JThrowable.pending !== null) break;
            jnn(jnn(this.gdNodes).runnableList).add(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19657)); if (JThrowable.pending !== null) break;
            let NODE_19681: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_27().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_27_1(19681); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19681) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19681")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19681, NODE_19681); if (JThrowable.pending !== null) break;
            let NODE_19724: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_28().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_28_1(19724); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19724) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19724")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19724, NODE_19724); if (JThrowable.pending !== null) break;
            jnn(jnn(this.gdNodes).runnableList).add(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19724)); if (JThrowable.pending !== null) break;
            let NODE_19748: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_29().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_29_1(19748); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19748) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19748")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19748, NODE_19748); if (JThrowable.pending !== null) break;
            let NODE_19791: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_30().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_30_1(19791); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19791) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19791")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19791, NODE_19791); if (JThrowable.pending !== null) break;
            jnn(jnn(this.gdNodes).runnableList).add(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19791)); if (JThrowable.pending !== null) break;
            let NODE_19815: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_31().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_31_1(19815); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19815) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19815")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19815, NODE_19815); if (JThrowable.pending !== null) break;
            let NODE_19911: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_32().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_32_1(19911); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19911) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19911")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19911, NODE_19911); if (JThrowable.pending !== null) break;
            let NODE_19930: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_33().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_33_1(19930); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19930) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19930")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19930, NODE_19930); if (JThrowable.pending !== null) break;
            let NODE_19973: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_34().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_34_1(19973); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19973) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19973")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19973, NODE_19973); if (JThrowable.pending !== null) break;
            let NODE_19992: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_35().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_35_1(19992); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19992) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19992")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19992, NODE_19992); if (JThrowable.pending !== null) break;
            let NODE_20035: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_36().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_36_1(20035); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20035) != null) { if (JThrowable.pending !== null) break;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20035")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20035, NODE_20035); if (JThrowable.pending !== null) break;
            let NODE_20054: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_37().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_37_1(20054); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20054) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20054")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20054, NODE_20054); if (JThrowable.pending !== null) break;
            let NODE_20149: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_38().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_38_1(20149); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20149) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20149")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20149, NODE_20149); if (JThrowable.pending !== null) break;
            let NODE_20263: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_39().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_39_1(20263); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20263) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20263")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20263, NODE_20263); if (JThrowable.pending !== null) break;
            let NODE_20359: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_40().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_40_1(20359); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20359) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20359")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20359, NODE_20359); if (JThrowable.pending !== null) break;
            let NODE_20460: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_41().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_41_1(20460); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20460) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20460")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20460, NODE_20460); if (JThrowable.pending !== null) break;
            let NODE_20548: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_42().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_42_1(20548); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20548) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20548")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20548, NODE_20548); if (JThrowable.pending !== null) break;
            let NODE_20608: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_43().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_43_1(20608); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20608) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20608")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20608, NODE_20608); if (JThrowable.pending !== null) break;
            let NODE_20727: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_44().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_44_1(20727); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20727) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20727")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20727, NODE_20727); if (JThrowable.pending !== null) break;
            let NODE_20749: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_45().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_45_1(20749); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20749) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20749")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20749, NODE_20749); if (JThrowable.pending !== null) break;
            let NODE_20833: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_46().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_46_1(20833); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20833) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20833")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20833, NODE_20833); if (JThrowable.pending !== null) break;
            let NODE_20882: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_47().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_47_1(20882); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20882) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20882")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20882, NODE_20882); if (JThrowable.pending !== null) break;
            let NODE_21019: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_48().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_48_1(21019); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21019) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("21019")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21019, NODE_21019); if (JThrowable.pending !== null) break;
            let NODE_21177: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_49().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_49_1(21177); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21177) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("21177")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21177, NODE_21177); if (JThrowable.pending !== null) break;
            let NODE_21179: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_50().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_50_1(21179); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21179) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("21179")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21179, NODE_21179); if (JThrowable.pending !== null) break;
            let NODE_21198: GDNode | null = new GD0SpecialAnimationConditionGDNodes_Anon_init_51().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_51_1(21198); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21198) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("21198")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21198, NODE_21198); if (JThrowable.pending !== null) break;
            jnn(this.logUtil).putF(jnn(this.commonStrings).END, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_1 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_1";
    }
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>: string | null = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>
    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_1(): void {
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_1_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_1();
            { const jt = GameGlobalsFactory.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobalsFactory = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = "Condition nodeId=N82655 - </xsl:text><xsl:value-of select="$node17119"/><xsl:text> type=DepartScene parameters=,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (this.gameGlobalsFactory!.newCanvas) {
                this.logUtil!.putF(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>, this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_2 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_2";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_17961: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_2(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_2_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_2 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_2();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_17961 = "Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1Count,&lt;,9,: ";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (this.globals!.invader1Count &lt; 9) {
                super.processStatsE(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                if (jnn(this.globals).invader1Count &lt; 9) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_17961), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_3 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_3";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_17981: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_3(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_3_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_3 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_3();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_17981 = "Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1Count,&lt;,9,: ";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (this.globals!.invader1Count &lt; 9) {
                super.processStatsE(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                if (jnn(this.globals).invader1Count &lt; 9) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_17981), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_4 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_4";
    }
    gameTickTimeDelayHelper: GameTickTimeDelayHelper | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_18246: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_4(): void {
        
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_4_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_4 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_4();
            { const jt = GameTickTimeDelayHelperFactory.getInstance(); if (JThrowable.pending !== null) return this; this.gameTickTimeDelayHelper = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDExtensionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; this.gdExtensionGDNodes = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_18246 = "Condition nodeId=N83782 - 18246 type=NumberVariable parameters=controlsTimeoutTime,=,-1,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            if (this.gameGlobals!.controlsTimeoutTime == -(&lt;i64&gt;1)) {
                result = true;
            } else {
            }
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processIndex(index: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processIndexStats(index); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_18246), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_5 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_5";
    }
    gameTickTimeDelayHelper: GameTickTimeDelayHelper | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_18306: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_5(): void {
        
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_5_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_5 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_5();
            { const jt = GameTickTimeDelayHelperFactory.getInstance(); if (JThrowable.pending !== null) return this; this.gameTickTimeDelayHelper = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDExtensionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; this.gdExtensionGDNodes = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_18306 = "Condition nodeId=N83842 - 18306 type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            if (this.gameGlobals!.controlsTimeoutTime &lt; this.gameTickTimeDelayHelper!.startTime - 3000) {
                result = true;
            } else {
            }
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processIndex(index: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processIndexStats(index); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_18306), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_6 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_6";
    }
    gameTickTimeDelayHelper: GameTickTimeDelayHelper | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    resources: GD0SpecialAnimationGDResources | null = null;
    EVENT_AS_STRING_18375: string | null = null;
    CONDITION_AS_STRING_18380: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_6(): void {
        
        
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_6_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_6 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_6();
            { const jt = GameTickTimeDelayHelperFactory.getInstance(); if (JThrowable.pending !== null) return this; this.gameTickTimeDelayHelper = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGDResources.getInstance(); if (JThrowable.pending !== null) return this; this.resources = jt; }; if (JThrowable.pending !== null) return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            this.EVENT_AS_STRING_18375 = "Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable=";
            this.CONDITION_AS_STRING_18380 = "Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            { const jo = this.globals!.InvaderTimerTimeDelayHelper; const jt = (&lt;i32&gt;((1000 * this.gdUtil!.Variable_1_int(this.globals!.delayNominator) / this.gdUtil!.GlobalVariable_1_int(this.gameGlobals!.defaultDenominator)))); if (JThrowable.pending !== null) return false; jo!.delay = jt; }; if (JThrowable.pending !== null) return false;
            if (this.globals!.InvaderTimerTimeDelayHelper!.isTime(this.gameTickTimeDelayHelper!.startTime)) { if (JThrowable.pending !== null) return false;
                return true;
            } else { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_18380), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_7 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_7";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_18461: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_7(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_7_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_7 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_7();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_18461 = "Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters=";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = true;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18463)).process()) { if (JThrowable.pending !== null) return false;
                result = false;
            } if (JThrowable.pending !== null) return false;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18481)).process()) { if (JThrowable.pending !== null) return false;
                result = false;
            } if (JThrowable.pending !== null) return false;
            if (result) {
                this.processSub(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            let result: bool = true;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18463)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                result = false;
            } if (JThrowable.pending !== null) return false;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18481)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                result = false;
            } if (JThrowable.pending !== null) return false;
            if (result) {
                this.processMotionSub(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let result: bool = true;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18463)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                result = false;
            } if (JThrowable.pending !== null) return false;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18481)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                result = false;
            } if (JThrowable.pending !== null) return false;
            if (result) {
                this.processArraySub(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processSub(): void {
            if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18506)).processCreate(); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18528)).process(); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18506)).processEnd(); if (JThrowable.pending !== null) return;
        }
        

        processMotionSub(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): void {
            if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18506)).processCreate(); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18528)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18506)).processEnd(); if (JThrowable.pending !== null) return;
        }
        

        processArraySub(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): void {
            if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18506)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18528)).processGD(gameLayerArray); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18506)).processEnd(); if (JThrowable.pending !== null) return;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_8 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_8";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_18463: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_8(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_8_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_8 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_8();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_18463 = "Condition nodeId=N83999 - 18463 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (this.globals!.bombCount &lt; this.gdUtil!.Variable_1_int(this.globals!.BOMB_MAX)) { if (JThrowable.pending !== null) return false;
                super.processStatsE(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                let Invader1GDGameLayer: GDGameLayer | null = JArrays.getn(gameLayerArray, 4); if (JThrowable.pending !== null) break;
                let Invader1: Invader1 | null = changetype&lt;Invader1 | null&gt;(jnn(Invader1GDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                if (jnn(this.globals).bombCount &lt; jnn(this.gdUtil).Variable_1_int(jnn(this.globals).BOMB_MAX)) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_18463), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_9 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_9";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_18481: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_9(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_9_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_9 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_9();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_18481 = "Condition nodeId=N84017 - 18481 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (this.globals!.randomValue &lt; this.gdUtil!.Variable_1_int(this.globals!.bombFrequency)) { if (JThrowable.pending !== null) return false;
                super.processStatsE(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                let Invader1GDGameLayer: GDGameLayer | null = JArrays.getn(gameLayerArray, 4); if (JThrowable.pending !== null) break;
                let Invader1: Invader1 | null = changetype&lt;Invader1 | null&gt;(jnn(Invader1GDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                if (jnn(this.globals).randomValue &lt; jnn(this.gdUtil).Variable_1_int(jnn(this.globals).bombFrequency)) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_18481), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_10 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_10";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_18615: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_10(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_10_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_10 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_10();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_18615 = "Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters=";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = true;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18617)).process()) { if (JThrowable.pending !== null) return false;
                result = false;
            } if (JThrowable.pending !== null) return false;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18635)).process()) { if (JThrowable.pending !== null) return false;
                result = false;
            } if (JThrowable.pending !== null) return false;
            if (result) {
                this.processSub(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            let result: bool = true;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18617)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                result = false;
            } if (JThrowable.pending !== null) return false;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18635)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                result = false;
            } if (JThrowable.pending !== null) return false;
            if (result) {
                this.processMotionSub(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let result: bool = true;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18617)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                result = false;
            } if (JThrowable.pending !== null) return false;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18635)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                result = false;
            } if (JThrowable.pending !== null) return false;
            if (result) {
                this.processArraySub(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processSub(): void {
            if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18660)).processCreate(); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18682)).process(); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18660)).processEnd(); if (JThrowable.pending !== null) return;
        }
        

        processMotionSub(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): void {
            if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18660)).processCreate(); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18682)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18660)).processEnd(); if (JThrowable.pending !== null) return;
        }
        

        processArraySub(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): void {
            if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18660)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18682)).processGD(gameLayerArray); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18660)).processEnd(); if (JThrowable.pending !== null) return;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_11 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_11";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_18617: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_11(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_11_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_11 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_11();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_18617 = "Condition nodeId=N84153 - 18617 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (this.globals!.bombCount &lt; this.gdUtil!.Variable_1_int(this.globals!.BOMB_MAX)) { if (JThrowable.pending !== null) return false;
                super.processStatsE(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                let Invader2GDGameLayer: GDGameLayer | null = JArrays.getn(gameLayerArray, 5); if (JThrowable.pending !== null) break;
                let Invader2: Invader2 | null = changetype&lt;Invader2 | null&gt;(jnn(Invader2GDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                if (jnn(this.globals).bombCount &lt; jnn(this.gdUtil).Variable_1_int(jnn(this.globals).BOMB_MAX)) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_18617), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_12 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_12";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_18635: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_12(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_12_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_12 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_12();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_18635 = "Condition nodeId=N84171 - 18635 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (this.globals!.randomValue &lt; this.gdUtil!.Variable_1_int(this.globals!.bombFrequency)) { if (JThrowable.pending !== null) return false;
                super.processStatsE(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                let Invader2GDGameLayer: GDGameLayer | null = JArrays.getn(gameLayerArray, 5); if (JThrowable.pending !== null) break;
                let Invader2: Invader2 | null = changetype&lt;Invader2 | null&gt;(jnn(Invader2GDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                if (jnn(this.globals).randomValue &lt; jnn(this.gdUtil).Variable_1_int(jnn(this.globals).bombFrequency)) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_18635), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_13 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_13";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_18775: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_13(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_13_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_13 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_13();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_18775 = "Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters=";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = true;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18777)).process()) { if (JThrowable.pending !== null) return false;
                result = false;
            } if (JThrowable.pending !== null) return false;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18795)).process()) { if (JThrowable.pending !== null) return false;
                result = false;
            } if (JThrowable.pending !== null) return false;
            if (result) {
                this.processSub(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            let result: bool = true;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18777)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                result = false;
            } if (JThrowable.pending !== null) return false;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18795)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                result = false;
            } if (JThrowable.pending !== null) return false;
            if (result) {
                this.processMotionSub(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            let result: bool = true;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18777)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                result = false;
            } if (JThrowable.pending !== null) return false;
            if (!jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18795)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                result = false;
            } if (JThrowable.pending !== null) return false;
            if (result) {
                this.processArraySub(gameLayerArray); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processSub(): void {
            if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)).processCreate(); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18842)).process(); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18860)).process(); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)).processEnd(); if (JThrowable.pending !== null) return;
        }
        

        processMotionSub(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): void {
            if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)).processCreate(); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18842)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18860)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)).processEnd(); if (JThrowable.pending !== null) return;
        }
        

        processArraySub(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): void {
            if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)).processGD(this.gameGlobals!.tempGameLayerArray); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18842)).processGD(gameLayerArray); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_18860)).processGD(gameLayerArray); if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)).processEnd(); if (JThrowable.pending !== null) return;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_14 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_14";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_18777: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_14(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_14_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_14 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_14();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_18777 = "Condition nodeId=N84313 - 18777 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ";
            return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (this.globals!.bombCount &lt; this.gdUtil!.Variable_1_int(this.globals!.BOMB_MAX)) { if (JThrowable.pending !== null) return false;
                super.processStatsE(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                let Invader3GDGameLayer: GDGameLayer | null = JArrays.getn(gameLayerArray, 6); if (JThrowable.pending !== null) break;
                let Invader3: Invader3 | null = changetype&lt;Invader3 | null&gt;(jnn(Invader3GDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                if (jnn(this.globals).bombCount &lt; jnn(this.gdUtil).Variable_1_int(jnn(this.globals).BOMB_MAX)) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_18777), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_15 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_15";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_18795: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_15(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_15_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_15 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_15();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_18795 = "Condition nodeId=N84331 - 18795 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (this.globals!.randomValue &lt; this.gdUtil!.Variable_1_int(this.globals!.bombFrequency)) { if (JThrowable.pending !== null) return false;
                super.processStatsE(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                let Invader3GDGameLayer: GDGameLayer | null = JArrays.getn(gameLayerArray, 6); if (JThrowable.pending !== null) break;
                let Invader3: Invader3 | null = changetype&lt;Invader3 | null&gt;(jnn(Invader3GDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                if (jnn(this.globals).randomValue &lt; jnn(this.gdUtil).Variable_1_int(jnn(this.globals).bombFrequency)) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_18795), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_16 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_16";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_18975: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_16(): void {
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_16_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_16 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_16();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDExtensionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; this.gdExtensionGDNodes = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_18975 = "Condition nodeId=N84511 - 18975 type=PosX parameters=Enemy,&lt;,60,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                let EnemyGDGameLayer: GDGameLayer | null = JArrays.getn(gameLayerArray, 0); if (JThrowable.pending !== null) break;
                let Enemy: Enemy | null = changetype&lt;Enemy | null&gt;(jnn(EnemyGDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                if (jnn(EnemyGDGameLayer).getXP() &lt; 60) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_18975), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_17 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_17";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19034: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_17(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_17_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_17 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_17();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19034 = "Condition nodeId=N84570 - 19034 type=VarScene parameters=delayNominator,&amp;gt;,0.1,: ";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if ((&lt;f64&gt;(this.globals!.delayNominator)) &gt; 0.1) {
                super.processStatsE(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                let EnemyGDGameLayer: GDGameLayer | null = JArrays.getn(gameLayerArray, 0); if (JThrowable.pending !== null) break;
                let Enemy: Enemy | null = changetype&lt;Enemy | null&gt;(jnn(EnemyGDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                if ((&lt;f64&gt;(jnn(this.globals).delayNominator)) &gt; 0.1) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19034), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_18 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_18";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19077: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_18(): void {
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_18_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_18 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_18();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDExtensionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; this.gdExtensionGDNodes = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19077 = "Condition nodeId=N84613 - 19077 type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                let EnemyGDGameLayer: GDGameLayer | null = JArrays.getn(gameLayerArray, 0); if (JThrowable.pending !== null) break;
                let Enemy: Enemy | null = changetype&lt;Enemy | null&gt;(jnn(EnemyGDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                if (jnn(EnemyGDGameLayer).getXP() &gt; jnn(this.gdUtil).SceneWindowWidth()) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19077), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_19 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_19";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19171: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_19(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_19_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_19 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_19();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19171 = "Condition nodeId=N84707 - 19171 type=CollisionNP parameters=Enemy,Base,,,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            let EnemySize2: i32 = this.globals!.EnemyGDGameLayerListOfList!.size(); if (JThrowable.pending !== null) return false;
            for (let EnemyIndex2: i32 = 0; EnemyIndex2 &lt; EnemySize2; EnemyIndex2++) {
                let gdGameLayerList2: BasicArrayList | null = (changetype&lt;BasicArrayList | null&gt;(this.globals!.EnemyGDGameLayerListOfList!.get(EnemyIndex2))); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>                let gdGameLayerList: BasicArrayList | null = this.globals!.BaseGDGameLayerList;
                let index2: i32 = 0;
                while ((index2 &lt; gdGameLayerList2!.size()) &amp;&amp; JThrowable.pending === null) {
                    let initialSize2: i32 = gdGameLayerList2!.size(); if (JThrowable.pending !== null) return false;
                    let gameLayer2: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList2!.get(index2)); if (JThrowable.pending !== null) return false;
                    let index: i32 = 0;
                    while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                        let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return false;
                        let gameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
                        if (jnp(gameLayer2!.getCollidableInferface()).isCollision(gameLayer2, gameLayer)) { if (JThrowable.pending !== null) return false;
                            if (gameLayer2!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                                this.logUtil!.putF(jstr(this.CONDITION_AS_STRING_19171) + jstr(" Collision not allowed is already destroyed"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                                return result;
                            } if (JThrowable.pending !== null) return false;
                            JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                            JArrays.put(this.gameGlobals!.tempGameLayerArray, 1, gameLayer); if (JThrowable.pending !== null) return false;
                            JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                            JArrays.put(this.gameGlobals!.tempGameLayerArray, 44, gameLayer); if (JThrowable.pending !== null) return false;
                            result = true;
                        } if (JThrowable.pending !== null) return false;
                        if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return false;
                            index--;
                        } if (JThrowable.pending !== null) return false;
                        index++;
                    } if (JThrowable.pending !== null) return false;
                    if (initialSize2 &gt; gdGameLayerList2!.size()) { if (JThrowable.pending !== null) return false;
                        index2--;
                    } if (JThrowable.pending !== null) return false;
                    index2++;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            let EnemySize2: i32 = this.globals!.EnemyGDGameLayerListOfList!.size(); if (JThrowable.pending !== null) return false;
            for (let EnemyIndex2: i32 = 0; EnemyIndex2 &lt; EnemySize2; EnemyIndex2++) {
                let gdGameLayerList2: BasicArrayList | null = (changetype&lt;BasicArrayList | null&gt;(this.globals!.EnemyGDGameLayerListOfList!.get(EnemyIndex2))); if (JThrowable.pending !== null) return false;
                let gdGameLayerList: BasicArrayList | null = this.globals!.BaseGDGameLayerList;
                let gameLayer2: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList2!.get(index3)); if (JThrowable.pending !== null) return false;
                let index: i32 = 0;
                while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                    let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return false;
                    let gameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
                    if (jnp(gameLayer2!.getCollidableInferface()).isCollision(gameLayer2, gameLayer)) { if (JThrowable.pending !== null) return false;
                        if (gameLayer2!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                            this.logUtil!.putF(jstr(this.CONDITION_AS_STRING_19171) + jstr(" Collision not allowed is already destroyed"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                            return result;
                        } if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 1, gameLayer); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 44, gameLayer); if (JThrowable.pending !== null) return false;
                        result = true;
                    } if (JThrowable.pending !== null) return false;
                    if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return false;
                        index--;
                    } if (JThrowable.pending !== null) return false;
                    index++;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            let result: bool = false;
            do {
                let BaseGDGameLayerList: BasicArrayList | null = jnn(this.globals).BaseGDGameLayerList; if (JThrowable.pending !== null) break;
                if (jnn(BaseGDGameLayerList).size() == 0) { if (JThrowable.pending !== null) break;
                    return false;
                } if (JThrowable.pending !== null) break;
                let BaseGDGameLayer25: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(jnn(BaseGDGameLayerList).get(0)); if (JThrowable.pending !== null) break;
                let Base25: Base | null = changetype&lt;Base | null&gt;(jnn(BaseGDGameLayer25).gdObject); if (JThrowable.pending !== null) break;
                let sizeG: i32 = jnn(jnn(this.globals).EnemyGDGameLayerListOfList).size(); if (JThrowable.pending !== null) break;
                for (let indexG: i32 = 0; indexG &lt; sizeG; indexG++) {
                    let EnemyGDGameLayerList: BasicArrayList | null = changetype&lt;BasicArrayList | null&gt;(jnn(jnn(this.globals).EnemyGDGameLayerListOfList).get(indexG)); if (JThrowable.pending !== null) break;
                    if (jnn(EnemyGDGameLayerList).size() == 0) { if (JThrowable.pending !== null) break;
                        return false;
                    } if (JThrowable.pending !== null) break;
                    let EnemyGDGameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(jnn(EnemyGDGameLayerList).get(0)); if (JThrowable.pending !== null) break;
                    let Enemy: Enemy | null = changetype&lt;Enemy | null&gt;(jnn(EnemyGDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                    if (jnn(jnn(BaseGDGameLayer25).getCollidableInferface()).isCollision(BaseGDGameLayer25, EnemyGDGameLayer)) { if (JThrowable.pending !== null) break;
                        if (jnn(BaseGDGameLayer25).isDestroyed()) { if (JThrowable.pending !== null) break;
                            jnn(this.logUtil).putF(jstr(this.CONDITION_AS_STRING_19171) + jstr(" GD Collision not allowed is already destroyed"), this, jnn(this.commonStrings).PROCESS); if (JThrowable.pending !== null) break;
                            return result;
                        } if (JThrowable.pending !== null) break;
                        JArrays.putn(gameLayerArray, 0, EnemyGDGameLayer); if (JThrowable.pending !== null) break;
                        JArrays.putn(gameLayerArray, 44, BaseGDGameLayer25); if (JThrowable.pending !== null) break;
                        result = true;
                    } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19171), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_20 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_20";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19241: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_20(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_20_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_20 {
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_20();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19241 = "Condition nodeId=N84777 - 19241 type=VarScene parameters=enemyCount,&lt;,3,: ";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (this.globals!.enemyCount &lt; 3) {
                super.processStatsE(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                if (jnn(this.globals).enemyCount &lt; 3) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19241), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_21 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_21";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19301: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_21(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_21_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_21 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_21();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19301 = "Condition nodeId=N84837 - 19301 type=VarScene parameters=enemyCount,&lt;,7,: ";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (this.globals!.enemyCount &lt; 7) {
                super.processStatsE(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                if (jnn(this.globals).enemyCount &lt; 7) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19301), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_22 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_22";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19361: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_22(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_22_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_22 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_22();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19361 = "Condition nodeId=N84897 - 19361 type=VarScene parameters=enemyCount,&lt;,12,: ";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (this.globals!.enemyCount &lt; 12) {
                super.processStatsE(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                if (jnn(this.globals).enemyCount &lt; 12) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19361), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_23 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_23";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19421: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_23(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_23_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_23 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_23();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19421 = "Condition nodeId=N84957 - 19421 type=VarScene parameters=enemyCount,&lt;,18,: ";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (this.globals!.enemyCount &lt; 18) {
                super.processStatsE(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                if (jnn(this.globals).enemyCount &lt; 18) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19421), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_24 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_24";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19481: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_24(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_24_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_24 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_24();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19481 = "Condition nodeId=N85017 - 19481 type=VarScene parameters=enemyCount,&lt;,23,: ";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (this.globals!.enemyCount &lt; 23) {
                super.processStatsE(); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                if (jnn(this.globals).enemyCount &lt; 23) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19481), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_25 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_25";
    }
    touchMotionGestureFactory: TouchMotionGestureFactory | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19564: string | null = null;
    released: bool = false;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_25(): void {
        
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_25_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_25 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_25();
            { const jt = TouchMotionGestureFactory.getInstance(); if (JThrowable.pending !== null) return this; this.touchMotionGestureFactory = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19564 = "Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,";
            this.released = true;
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19578)).process(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19592)).process(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19606)).process(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19620)).process(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19634)).process(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19652)).process(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19719)).process(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19786)).process(); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (motionGestureEvent!.getMotionGesture() == this.touchMotionGestureFactory!.RELEASED) { if (JThrowable.pending !== null) return false;
                this.released = true;
                return false;
            } if (JThrowable.pending !== null) return false;
            if (motionGestureEvent!.getMotionGesture() == this.touchMotionGestureFactory!.PRESSED) { if (JThrowable.pending !== null) return false;
                this.released = false;
            } if (JThrowable.pending !== null) return false;
            if (this.released) {
                return false;
            }
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19578)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19592)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19606)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19620)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19634)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19652)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19719)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19786)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            this.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19578)).processReleased_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19592)).processReleased_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19606)).processReleased_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19620)).processReleased_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19634)).processReleased_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19652)).processReleased_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19719)).processReleased_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19786)).processReleased_0(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19564), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_26 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_26";
    }
    touchMotionGestureFactory: TouchMotionGestureFactory | null = null;
    rectangleCollisionUtil: RectangleCollisionUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19657: string | null = null;
    runnable: JRunnable | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_26(): void {
        
        
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_26_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_26 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_26();
            { const jt = TouchMotionGestureFactory.getInstance(); if (JThrowable.pending !== null) return this; this.touchMotionGestureFactory = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = RectangleCollisionUtil.getInstance(); if (JThrowable.pending !== null) return this; this.rectangleCollisionUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19657 = "Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=Left,,yes,,";
            { const jt = new GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1_0(); if (JThrowable.pending !== null) return this; this.runnable = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            this.currentRunnable = this.runnable;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            let size: i32 = this.globals!.LeftGDGameLayerList!.size(); if (JThrowable.pending !== null) return false;
            let gameLayer: GDGameLayer | null = null;
            for (let index: i32 = 0; index &lt; size; index++) {
                { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.LeftGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return false; gameLayer = jt; }; if (JThrowable.pending !== null) return false;
                let point: GPoint | null = motionGestureEvent!.getCurrentPoint(); if (JThrowable.pending !== null) return false;
                if (this.rectangleCollisionUtil!.isInside(gameLayer!.getXP(), gameLayer!.getYP() - 2, gameLayer!.getX2(), gameLayer!.getY2() + 2, point!.getX(), point!.getY())) { if (JThrowable.pending !== null) return false;
                    if (lastMotionGestureInput == this.touchMotionGestureFactory!.PRESSED) {
                        return this.process();
                    } else if (lastMotionGestureInput == this.touchMotionGestureFactory!.RELEASED) {
                        this.processReleased_0(); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                } else { if (JThrowable.pending !== null) return false;
                    this.processReleased_0(); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (this.currentRunnable != NullRunnable.getInstance()) { if (JThrowable.pending !== null) return false;
                { const jt = NullRunnable.getInstance(); if (JThrowable.pending !== null) return false; this.currentRunnable = jt; }; if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19676)).processReleased_0(); if (JThrowable.pending !== null) return false;
            } else { if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19657), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1 extends ABRunnable {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1";
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    gdNodeStatsFactory: BaseGDNodeStats | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1(): void {
            
            
            
            
            
            
    }
            

            jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1_0(): GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1 {
                if (JThrowable.pending !== null) return this;
                super.jinit_ABRunnable_0();
                this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1();
                { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = LogUtil.getInstance(); if (JThrowable.pending !== null) return this; this.logUtil = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = CommonStrings.getInstance(); if (JThrowable.pending !== null) return this; this.commonStrings = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GDNodeStatsFactory.getInstance(); if (JThrowable.pending !== null) return this; this.gdNodeStatsFactory = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
                return this;
            }
            

            run(): void {
                if (JThrowable.pending !== null) return;
                do {
                    jnn(this.gdNodeStatsFactory).push(0, 19657); if (JThrowable.pending !== null) break;
                    jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19676)).process(); if (JThrowable.pending !== null) break;
                    jnn(this.gdNodeStatsFactory).push(1, 19657); if (JThrowable.pending !== null) break;
                } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                    let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                    this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr("Runnable"), this, this.commonStrings!.RUN, e); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_27 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_27";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19681: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_27(): void {
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_27_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_27 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_27();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDExtensionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; this.gdExtensionGDNodes = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19681 = "Condition nodeId=N85217 - 19681 type=PosX parameters=Ship,&amp;gt;,50,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let size: i32 = this.globals!.ShipGDGameLayerList!.size(); if (JThrowable.pending !== null) return false;
            let ShipGDGameLayer: GDGameLayer | null = null;
            let Ship: GDObject | null = null;
            for (let index: i32 = 0; index &lt; size; index++) {
                { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.ShipGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return false; ShipGDGameLayer = jt; }; if (JThrowable.pending !== null) return false;
                Ship = ShipGDGameLayer!.gdObject;
                if (ShipGDGameLayer!.getXP() &gt; 50) { if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                if (true) {
                    { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); break; }
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19681), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_28 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_28";
    }
    touchMotionGestureFactory: TouchMotionGestureFactory | null = null;
    rectangleCollisionUtil: RectangleCollisionUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19724: string | null = null;
    runnable: JRunnable | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_28(): void {
        
        
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_28_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_28 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_28();
            { const jt = TouchMotionGestureFactory.getInstance(); if (JThrowable.pending !== null) return this; this.touchMotionGestureFactory = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = RectangleCollisionUtil.getInstance(); if (JThrowable.pending !== null) return this; this.rectangleCollisionUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19724 = "Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,";
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>            { const jt = new GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1_0(); if (JThrowable.pending !== null) return this; this.runnable = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            this.currentRunnable = this.runnable;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            let size: i32 = this.globals!.RightGDGameLayerList!.size(); if (JThrowable.pending !== null) return false;
            let gameLayer: GDGameLayer | null = null;
            for (let index: i32 = 0; index &lt; size; index++) {
                { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.RightGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return false; gameLayer = jt; }; if (JThrowable.pending !== null) return false;
                let point: GPoint | null = motionGestureEvent!.getCurrentPoint(); if (JThrowable.pending !== null) return false;
                if (this.rectangleCollisionUtil!.isInside(gameLayer!.getXP(), gameLayer!.getYP() - 2, gameLayer!.getX2(), gameLayer!.getY2() + 2, point!.getX(), point!.getY())) { if (JThrowable.pending !== null) return false;
                    if (lastMotionGestureInput == this.touchMotionGestureFactory!.PRESSED) {
                        return this.process();
                    } else if (lastMotionGestureInput == this.touchMotionGestureFactory!.RELEASED) {
                        this.processReleased_0(); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                } else { if (JThrowable.pending !== null) return false;
                    this.processReleased_0(); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (this.currentRunnable != NullRunnable.getInstance()) { if (JThrowable.pending !== null) return false;
                { const jt = NullRunnable.getInstance(); if (JThrowable.pending !== null) return false; this.currentRunnable = jt; }; if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19743)).processReleased_0(); if (JThrowable.pending !== null) return false;
            } else { if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19724), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1 extends ABRunnable {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1";
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    gdNodeStatsFactory: BaseGDNodeStats | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1(): void {
            
            
            
            
            
            
    }
            

            jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1_0(): GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1 {
                if (JThrowable.pending !== null) return this;
                super.jinit_ABRunnable_0();
                this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1();
                { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = LogUtil.getInstance(); if (JThrowable.pending !== null) return this; this.logUtil = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = CommonStrings.getInstance(); if (JThrowable.pending !== null) return this; this.commonStrings = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GDNodeStatsFactory.getInstance(); if (JThrowable.pending !== null) return this; this.gdNodeStatsFactory = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
                return this;
            }
            

            run(): void {
                if (JThrowable.pending !== null) return;
                do {
                    jnn(this.gdNodeStatsFactory).push(0, 19724); if (JThrowable.pending !== null) break;
                    jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19743)).process(); if (JThrowable.pending !== null) break;
                    jnn(this.gdNodeStatsFactory).push(1, 19724); if (JThrowable.pending !== null) break;
                } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                    let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                    this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr("Runnable"), this, this.commonStrings!.RUN, e); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_29 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_29";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19748: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_29(): void {
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_29_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_29 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_29();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDExtensionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; this.gdExtensionGDNodes = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19748 = "Condition nodeId=N85284 - 19748 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let size: i32 = this.globals!.ShipGDGameLayerList!.size(); if (JThrowable.pending !== null) return false;
            let ShipGDGameLayer: GDGameLayer | null = null;
            let Ship: GDObject | null = null;
            for (let index: i32 = 0; index &lt; size; index++) {
                { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.ShipGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return false; ShipGDGameLayer = jt; }; if (JThrowable.pending !== null) return false;
                Ship = ShipGDGameLayer!.gdObject;
                if (ShipGDGameLayer!.getXP() &lt; this.gdUtil!.SceneWindowWidth()) { if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                if (true) {
                    { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); break; }
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19748), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_30 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_30";
    }
    touchMotionGestureFactory: TouchMotionGestureFactory | null = null;
    rectangleCollisionUtil: RectangleCollisionUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19791: string | null = null;
    runnable: JRunnable | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_30(): void {
        
        
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_30_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_30 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_30();
            { const jt = TouchMotionGestureFactory.getInstance(); if (JThrowable.pending !== null) return this; this.touchMotionGestureFactory = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = RectangleCollisionUtil.getInstance(); if (JThrowable.pending !== null) return this; this.rectangleCollisionUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19791 = "Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=Fire,,yes,,";
            { const jt = new GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1_0(); if (JThrowable.pending !== null) return this; this.runnable = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            this.currentRunnable = this.runnable;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            let size: i32 = this.globals!.FireGDGameLayerList!.size(); if (JThrowable.pending !== null) return false;
            let gameLayer: GDGameLayer | null = null;
            for (let index: i32 = 0; index &lt; size; index++) {
                { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.FireGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return false; gameLayer = jt; }; if (JThrowable.pending !== null) return false;
                let point: GPoint | null = motionGestureEvent!.getCurrentPoint(); if (JThrowable.pending !== null) return false;
                if (this.rectangleCollisionUtil!.isInside(gameLayer!.getXP(), gameLayer!.getYP() - 2, gameLayer!.getX2(), gameLayer!.getY2() + 2, point!.getX(), point!.getY())) { if (JThrowable.pending !== null) return false;
                    if (lastMotionGestureInput == this.touchMotionGestureFactory!.PRESSED) {
                        return this.process();
                    } else if (lastMotionGestureInput == this.touchMotionGestureFactory!.RELEASED) {
                        this.processReleased_0(); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                } else { if (JThrowable.pending !== null) return false;
                    this.processReleased_0(); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            super.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            if (this.currentRunnable != NullRunnable.getInstance()) { if (JThrowable.pending !== null) return false;
                { const jt = NullRunnable.getInstance(); if (JThrowable.pending !== null) return false; this.currentRunnable = jt; }; if (JThrowable.pending !== null) return false;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19810)).processReleased_0(); if (JThrowable.pending !== null) return false;
            } else { if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19791), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1 extends ABRunnable {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1";
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    gdNodeStatsFactory: BaseGDNodeStats | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1(): void {
            
            
            
            
            
            
    }
            

            jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1_0(): GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1 {
                if (JThrowable.pending !== null) return this;
                super.jinit_ABRunnable_0();
                this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1();
                { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = LogUtil.getInstance(); if (JThrowable.pending !== null) return this; this.logUtil = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = CommonStrings.getInstance(); if (JThrowable.pending !== null) return this; this.commonStrings = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GDNodeStatsFactory.getInstance(); if (JThrowable.pending !== null) return this; this.gdNodeStatsFactory = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
                return this;
            }
            

            run(): void {
                if (JThrowable.pending !== null) return;
                do {
                    jnn(this.gdNodeStatsFactory).push(0, 19791); if (JThrowable.pending !== null) break;
                    jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19810)).process(); if (JThrowable.pending !== null) break;
                    jnn(this.gdNodeStatsFactory).push(1, 19791); if (JThrowable.pending !== null) break;
                } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>                    let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                    this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr("Runnable"), this, this.commonStrings!.RUN, e); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_31 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_31";
    }
    groupLayerManagerListener: GroupLayerManagerListener | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19815: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_31(): void {
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_31_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_31 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_31();
            { const jt = GroupLayerManagerListener.getInstance(); if (JThrowable.pending !== null) return this; this.groupLayerManagerListener = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19815 = "Condition nodeId=N85351 - 19815 type=NbObjet parameters=Bullet,&lt;,1,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = this.processC(); if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19815), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processC(): bool {
            if (JThrowable.pending !== null) return false;
            let size: i32 = this.groupLayerManagerListener!.getGroupSize(this.globals!.BulletGroupInterface); if (JThrowable.pending !== null) return false;
            if (size &lt; 1) {
                return true;
            } else {
                return false;
            }
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_32 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_32";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19911: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_32(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_32_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_32 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_32();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19911 = "Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            this.logUtil!.putF(this.CONDITION_AS_STRING_19911, this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
            JArrays.put(this.globals!.inputProcessorArray, Canvas.LEFT, new GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1_0()); if (JThrowable.pending !== null) return false;
            let size: i32 = jnp(InputFactory.getInstance()).MAX; if (JThrowable.pending !== null) return false;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (index != Canvas.LEFT) {
                    JArrays.put(this.globals!.unmappedInputProcessorArray, index, new GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2_0()); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            JArrays.put(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19911, new GDNode().jinit_GDNode_1(19911)); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19911), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1 extends GDRGameInputProcessor {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    hasPressed: bool = false;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1(): void {
            
            
            
            
    }
            

            jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1_0(): GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1 {
                if (JThrowable.pending !== null) return this;
                super.jinit_GDRGameInputProcessor_0();
                this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1();
                { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
                this.hasPressed = false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>                return this;
            }
            

            processEvent(allbinaryLayerManager: AllBinaryLayerManager | null, gameKeyEvent: GameKeyEvent | null): void {
                if (JThrowable.pending !== null) return;
                this.releasedGameInputProcessor!.processEvent(allbinaryLayerManager, gameKeyEvent); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19925)).process(); if (JThrowable.pending !== null) return;
            }
            

            processReleasedEvent(allbinaryLayerManager: AllBinaryLayerManager | null, gameKeyEvent: GameKeyEvent | null): void {
                if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19925)).processReleased_0(); if (JThrowable.pending !== null) return;
                this.releasedGameInputProcessor!.processReleasedEvent(allbinaryLayerManager, gameKeyEvent); if (JThrowable.pending !== null) return;
            }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2 extends GameInputProcessor {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    hasPressed: bool = false;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2(): void {
            
            
            
    }
            

            jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2_0(): GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2 {
                if (JThrowable.pending !== null) return this;
                super.jinit_GameInputProcessor_0();
                this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2();
                { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
                this.hasPressed = false;
                return this;
            }
            

            processEvent(allbinaryLayerManager: AllBinaryLayerManager | null, gameKeyEvent: GameKeyEvent | null): void {
            }
            

            processReleasedEvent(allbinaryLayerManager: AllBinaryLayerManager | null, gameKeyEvent: GameKeyEvent | null): void {
            }
            

            process(allbinaryLayerManager: AllBinaryLayerManager | null, keyAsInteger: JInteger | null): void {
            }
            

            processReleased(allbinaryLayerManager: AllBinaryLayerManager | null, keyAsInteger: JInteger | null): void {
            }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_33 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_33";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19930: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_33(): void {
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_33_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_33 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_33();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDExtensionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; this.gdExtensionGDNodes = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19930 = "Condition nodeId=N85466 - 19930 type=PosX parameters=Ship,&amp;gt;,50,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let size: i32 = this.globals!.ShipGDGameLayerList!.size(); if (JThrowable.pending !== null) return false;
            let ShipGDGameLayer: GDGameLayer | null = null;
            let Ship: GDObject | null = null;
            for (let index: i32 = 0; index &lt; size; index++) {
                { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.ShipGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return false; ShipGDGameLayer = jt; }; if (JThrowable.pending !== null) return false;
                Ship = ShipGDGameLayer!.gdObject;
                if (ShipGDGameLayer!.getXP() &gt; 50) { if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                if (true) {
                    { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); break; }
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19930), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_34 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_34";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19973: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_34(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_34_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_34 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_34();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19973 = "Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            this.logUtil!.putF(this.CONDITION_AS_STRING_19973, this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
            JArrays.put(this.globals!.inputProcessorArray, Canvas.RIGHT, new GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1_0()); if (JThrowable.pending !== null) return false;
            let size: i32 = jnp(InputFactory.getInstance()).MAX; if (JThrowable.pending !== null) return false;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (index != Canvas.RIGHT) {
                    JArrays.put(this.globals!.unmappedInputProcessorArray, index, new GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2_0()); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            JArrays.put(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19973, new GDNode().jinit_GDNode_1(19973)); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19973), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1 extends GDRGameInputProcessor {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    hasPressed: bool = false;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1(): void {
            
            
            
            
    }
            

            jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1_0(): GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1 {
                if (JThrowable.pending !== null) return this;
                super.jinit_GDRGameInputProcessor_0();
                this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1();
                { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
                this.hasPressed = false;
                return this;
            }
            

            processEvent(allbinaryLayerManager: AllBinaryLayerManager | null, gameKeyEvent: GameKeyEvent | null): void {
                if (JThrowable.pending !== null) return;
                this.releasedGameInputProcessor!.processEvent(allbinaryLayerManager, gameKeyEvent); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19987)).process(); if (JThrowable.pending !== null) return;
            }
            

            processReleasedEvent(allbinaryLayerManager: AllBinaryLayerManager | null, gameKeyEvent: GameKeyEvent | null): void {
                if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19987)).processReleased_0(); if (JThrowable.pending !== null) return;
                this.releasedGameInputProcessor!.processReleasedEvent(allbinaryLayerManager, gameKeyEvent); if (JThrowable.pending !== null) return;
            }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2 extends GameInputProcessor {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    hasPressed: bool = false;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2(): void {
            
            
            
    }
            

            jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2_0(): GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2 {
                if (JThrowable.pending !== null) return this;
                super.jinit_GameInputProcessor_0();
                this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2();
                { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
                this.hasPressed = false;
                return this;
            }
            

            processEvent(allbinaryLayerManager: AllBinaryLayerManager | null, gameKeyEvent: GameKeyEvent | null): void {
            }
            

            processReleasedEvent(allbinaryLayerManager: AllBinaryLayerManager | null, gameKeyEvent: GameKeyEvent | null): void {
            }
            

            process(allbinaryLayerManager: AllBinaryLayerManager | null, keyAsInteger: JInteger | null): void {
            }
            

            processReleased(allbinaryLayerManager: AllBinaryLayerManager | null, keyAsInteger: JInteger | null): void {
            }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_35 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_35";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_19992: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_35(): void {
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_35_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_35 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_35();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDExtensionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; this.gdExtensionGDNodes = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_19992 = "Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let size: i32 = this.globals!.ShipGDGameLayerList!.size(); if (JThrowable.pending !== null) return false;
            let ShipGDGameLayer: GDGameLayer | null = null;
            let Ship: GDObject | null = null;
            for (let index: i32 = 0; index &lt; size; index++) {
                { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.ShipGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return false; ShipGDGameLayer = jt; }; if (JThrowable.pending !== null) return false;
                Ship = ShipGDGameLayer!.gdObject;
                if (ShipGDGameLayer!.getXP() &lt; this.gdUtil!.SceneWindowWidth() - 50) { if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                if (true) {
                    { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); break; }
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_19992), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_36 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_36";
    }
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_20035: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_36(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_36_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_36 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_36();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_20035 = "Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            this.logUtil!.putF(this.CONDITION_AS_STRING_20035, this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
            JArrays.put(this.globals!.inputProcessorArray, Canvas.KEY_NUM0, new GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1_0()); if (JThrowable.pending !== null) return false;
            let size: i32 = jnp(InputFactory.getInstance()).MAX; if (JThrowable.pending !== null) return false;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (index != Canvas.KEY_NUM0) {
                    JArrays.put(this.globals!.unmappedInputProcessorArray, index, new GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2().jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2_0()); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            JArrays.put(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20035, new GDNode().jinit_GDNode_1(20035)); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_20035), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1 extends GDRGameInputProcessor {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    hasPressed: bool = false;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1(): void {
            
            
            
            
    }
            

            jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1_0(): GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1 {
                if (JThrowable.pending !== null) return this;
                super.jinit_GDRGameInputProcessor_0();
                this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1();
                { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
                this.hasPressed = false;
                return this;
            }
            

            processEvent(allbinaryLayerManager: AllBinaryLayerManager | null, gameKeyEvent: GameKeyEvent | null): void {
                if (JThrowable.pending !== null) return;
                this.releasedGameInputProcessor!.processEvent(allbinaryLayerManager, gameKeyEvent); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20049)).process(); if (JThrowable.pending !== null) return;
            }
            

            processReleasedEvent(allbinaryLayerManager: AllBinaryLayerManager | null, gameKeyEvent: GameKeyEvent | null): void {
                if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_20049)).processReleased_0(); if (JThrowable.pending !== null) return;
                this.releasedGameInputProcessor!.processReleasedEvent(allbinaryLayerManager, gameKeyEvent); if (JThrowable.pending !== null) return;
            }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2 extends GameInputProcessor {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    hasPressed: bool = false;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2(): void {
            
            
            
    }
            

            jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2_0(): GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2 {
                if (JThrowable.pending !== null) return this;
                super.jinit_GameInputProcessor_0();
                this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2();
                { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
                this.hasPressed = false;
                return this;
            }
            

            processEvent(allbinaryLayerManager: AllBinaryLayerManager | null, gameKeyEvent: GameKeyEvent | null): void {
            }
            

            processReleasedEvent(allbinaryLayerManager: AllBinaryLayerManager | null, gameKeyEvent: GameKeyEvent | null): void {
            }
            

            process(allbinaryLayerManager: AllBinaryLayerManager | null, keyAsInteger: JInteger | null): void {
            }
            

            processReleased(allbinaryLayerManager: AllBinaryLayerManager | null, keyAsInteger: JInteger | null): void {
            }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_37 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_37";
    }
    groupLayerManagerListener: GroupLayerManagerListener | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_20054: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_37(): void {
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_37_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_37 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_37();
            { const jt = GroupLayerManagerListener.getInstance(); if (JThrowable.pending !== null) return this; this.groupLayerManagerListener = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_20054 = "Condition nodeId=N85590 - 20054 type=NbObjet parameters=Bullet,&lt;,1,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>            let result: bool = this.processC(); if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_20054), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processC(): bool {
            if (JThrowable.pending !== null) return false;
            let size: i32 = this.groupLayerManagerListener!.getGroupSize(this.globals!.BulletGroupInterface); if (JThrowable.pending !== null) return false;
            if (size &lt; 1) {
                return true;
            } else {
                return false;
            }
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_38 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_38";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_20149: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_38(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_38_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_38 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_38();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_20149 = "Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            let gdGameLayerList2: BasicArrayList | null = this.globals!.BulletGDGameLayerList;
            let EnemySize3: i32 = this.globals!.EnemyGDGameLayerListOfList!.size(); if (JThrowable.pending !== null) return false;
            for (let EnemyIndex3: i32 = 0; EnemyIndex3 &lt; EnemySize3; EnemyIndex3++) {
                let gdGameLayerList: BasicArrayList | null = (changetype&lt;BasicArrayList | null&gt;(this.globals!.EnemyGDGameLayerListOfList!.get(EnemyIndex3))); if (JThrowable.pending !== null) return false;
                let index2: i32 = 0;
                while ((index2 &lt; gdGameLayerList2!.size()) &amp;&amp; JThrowable.pending === null) {
                    let initialSize2: i32 = gdGameLayerList2!.size(); if (JThrowable.pending !== null) return false;
                    let gameLayer2: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList2!.get(index2)); if (JThrowable.pending !== null) return false;
                    let index: i32 = 0;
                    while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                        let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return false;
                        let gameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
                        if (jnp(gameLayer2!.getCollidableInferface()).isCollision(gameLayer2, gameLayer)) { if (JThrowable.pending !== null) return false;
                            if (gameLayer2!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                                this.logUtil!.putF(jstr(this.CONDITION_AS_STRING_20149) + jstr(" Collision not allowed is already destroyed"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                                return result;
                            } if (JThrowable.pending !== null) return false;
                            JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                            JArrays.put(this.gameGlobals!.tempGameLayerArray, 1, gameLayer); if (JThrowable.pending !== null) return false;
                            JArrays.put(this.gameGlobals!.tempGameLayerArray, 9, gameLayer2); if (JThrowable.pending !== null) return false;
                            JArrays.put(this.gameGlobals!.tempGameLayerArray, 25, gameLayer); if (JThrowable.pending !== null) return false;
                            result = true;
                        } if (JThrowable.pending !== null) return false;
                        if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return false;
                            index--;
                        } if (JThrowable.pending !== null) return false;
                        index++;
                    } if (JThrowable.pending !== null) return false;
                    if (initialSize2 &gt; gdGameLayerList2!.size()) { if (JThrowable.pending !== null) return false;
                        index2--;
                    } if (JThrowable.pending !== null) return false;
                    index2++;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            let gdGameLayerList2: BasicArrayList | null = this.globals!.BulletGDGameLayerList;
            let EnemySize3: i32 = this.globals!.EnemyGDGameLayerListOfList!.size(); if (JThrowable.pending !== null) return false;
            for (let EnemyIndex3: i32 = 0; EnemyIndex3 &lt; EnemySize3; EnemyIndex3++) {
                let gdGameLayerList: BasicArrayList | null = (changetype&lt;BasicArrayList | null&gt;(this.globals!.EnemyGDGameLayerListOfList!.get(EnemyIndex3))); if (JThrowable.pending !== null) return false;
                let gameLayer2: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList2!.get(index3)); if (JThrowable.pending !== null) return false;
                let index: i32 = 0;
                while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                    let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return false;
                    let gameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
                    if (jnp(gameLayer2!.getCollidableInferface()).isCollision(gameLayer2, gameLayer)) { if (JThrowable.pending !== null) return false;
                        if (gameLayer2!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                            this.logUtil!.putF(jstr(this.CONDITION_AS_STRING_20149) + jstr(" Collision not allowed is already destroyed"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                            return result;
                        } if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 1, gameLayer); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 9, gameLayer2); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 25, gameLayer); if (JThrowable.pending !== null) return false;
                        result = true;
                    } if (JThrowable.pending !== null) return false;
                    if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return false;
                        index--;
                    } if (JThrowable.pending !== null) return false;
                    index++;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            let result: bool = false;
            do {
                let BulletGDGameLayerList: BasicArrayList | null = jnn(this.globals).BulletGDGameLayerList; if (JThrowable.pending !== null) break;
                if (jnn(BulletGDGameLayerList).size() == 0) { if (JThrowable.pending !== null) break;
                    return false;
                } if (JThrowable.pending !== null) break;
                let BulletGDGameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(jnn(BulletGDGameLayerList).get(0)); if (JThrowable.pending !== null) break;
                let Bullet: Bullet | null = changetype&lt;Bullet | null&gt;(jnn(BulletGDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                let sizeG25: i32 = jnn(jnn(this.globals).EnemyGDGameLayerListOfList).size(); if (JThrowable.pending !== null) break;
                for (let indexG25: i32 = 0; indexG25 &lt; sizeG25; indexG25++) {
                    let EnemyGDGameLayerList25: BasicArrayList | null = changetype&lt;BasicArrayList | null&gt;(jnn(jnn(this.globals).EnemyGDGameLayerListOfList).get(indexG25)); if (JThrowable.pending !== null) break;
                    if (jnn(EnemyGDGameLayerList25).size() == 0) { if (JThrowable.pending !== null) break;
                        return false;
                    } if (JThrowable.pending !== null) break;
                    let EnemyGDGameLayer25: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(jnn(EnemyGDGameLayerList25).get(0)); if (JThrowable.pending !== null) break;
                    let Enemy25: Enemy | null = changetype&lt;Enemy | null&gt;(jnn(EnemyGDGameLayer25).gdObject); if (JThrowable.pending !== null) break;
                    if (jnn(jnn(EnemyGDGameLayer25).getCollidableInferface()).isCollision(EnemyGDGameLayer25, BulletGDGameLayer)) { if (JThrowable.pending !== null) break;
                        if (jnn(EnemyGDGameLayer25).isDestroyed()) { if (JThrowable.pending !== null) break;
                            jnn(this.logUtil).putF(jstr(this.CONDITION_AS_STRING_20149) + jstr(" GD Collision not allowed is already destroyed"), this, jnn(this.commonStrings).PROCESS); if (JThrowable.pending !== null) break;
                            return result;
                        } if (JThrowable.pending !== null) break;
                        JArrays.putn(gameLayerArray, 9, BulletGDGameLayer); if (JThrowable.pending !== null) break;
                        JArrays.putn(gameLayerArray, 25, EnemyGDGameLayer25); if (JThrowable.pending !== null) break;
                        result = true;
                    } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_20149), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_39 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_39";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_20263: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_39(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_39_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_39 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_39();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_20263 = "Condition nodeId=N85799 - 20263 type=CollisionNP parameters=Bullet,Bomb,,,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            let gdGameLayerList2: BasicArrayList | null = this.globals!.BulletGDGameLayerList;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BombGDGameLayerList;
            let index2: i32 = 0;
            while ((index2 &lt; gdGameLayerList2!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize2: i32 = gdGameLayerList2!.size(); if (JThrowable.pending !== null) return false;
                let gameLayer2: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList2!.get(index2)); if (JThrowable.pending !== null) return false;
                let index: i32 = 0;
                while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                    let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return false;
                    let gameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
                    if (jnp(gameLayer2!.getCollidableInferface()).isCollision(gameLayer2, gameLayer)) { if (JThrowable.pending !== null) return false;
                        if (gameLayer2!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                            this.logUtil!.putF(jstr(this.CONDITION_AS_STRING_20263) + jstr(" Collision not allowed is already destroyed"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                            return result;
                        } if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 1, gameLayer); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 9, gameLayer2); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 41, gameLayer); if (JThrowable.pending !== null) return false;
                        result = true;
                    } if (JThrowable.pending !== null) return false;
                    if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return false;
                        index--;
                    } if (JThrowable.pending !== null) return false;
                    index++;
                } if (JThrowable.pending !== null) return false;
                if (initialSize2 &gt; gdGameLayerList2!.size()) { if (JThrowable.pending !== null) return false;
                    index2--;
                } if (JThrowable.pending !== null) return false;
                index2++;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            let gdGameLayerList2: BasicArrayList | null = this.globals!.BulletGDGameLayerList;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BombGDGameLayerList;
            let gameLayer2: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList2!.get(index3)); if (JThrowable.pending !== null) return false;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return false;
                let gameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
                if (jnp(gameLayer2!.getCollidableInferface()).isCollision(gameLayer2, gameLayer)) { if (JThrowable.pending !== null) return false;
                    if (gameLayer2!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                        this.logUtil!.putF(jstr(this.CONDITION_AS_STRING_20263) + jstr(" Collision not allowed is already destroyed"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                        return result;
                    } if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 1, gameLayer); if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 9, gameLayer2); if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 41, gameLayer); if (JThrowable.pending !== null) return false;
                    result = true;
                } if (JThrowable.pending !== null) return false;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>                    index--;
                } if (JThrowable.pending !== null) return false;
                index++;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            let result: bool = false;
            do {
                let BulletGDGameLayerList: BasicArrayList | null = jnn(this.globals).BulletGDGameLayerList; if (JThrowable.pending !== null) break;
                if (jnn(BulletGDGameLayerList).size() == 0) { if (JThrowable.pending !== null) break;
                    return false;
                } if (JThrowable.pending !== null) break;
                let BulletGDGameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(jnn(BulletGDGameLayerList).get(0)); if (JThrowable.pending !== null) break;
                let Bullet: Bullet | null = changetype&lt;Bullet | null&gt;(jnn(BulletGDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                let BombGDGameLayerList: BasicArrayList | null = jnn(this.globals).BombGDGameLayerList; if (JThrowable.pending !== null) break;
                if (jnn(BombGDGameLayerList).size() == 0) { if (JThrowable.pending !== null) break;
                    return false;
                } if (JThrowable.pending !== null) break;
                let BombGDGameLayer25: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(jnn(BombGDGameLayerList).get(0)); if (JThrowable.pending !== null) break;
                let Bomb25: Bomb | null = changetype&lt;Bomb | null&gt;(jnn(BombGDGameLayer25).gdObject); if (JThrowable.pending !== null) break;
                if (jnn(jnn(BombGDGameLayer25).getCollidableInferface()).isCollision(BombGDGameLayer25, BulletGDGameLayer)) { if (JThrowable.pending !== null) break;
                    if (jnn(BombGDGameLayer25).isDestroyed()) { if (JThrowable.pending !== null) break;
                        jnn(this.logUtil).putF(jstr(this.CONDITION_AS_STRING_20263) + jstr(" GD Collision not allowed is already destroyed"), this, jnn(this.commonStrings).PROCESS); if (JThrowable.pending !== null) break;
                        return result;
                    } if (JThrowable.pending !== null) break;
                    JArrays.putn(gameLayerArray, 9, BulletGDGameLayer); if (JThrowable.pending !== null) break;
                    JArrays.putn(gameLayerArray, 41, BombGDGameLayer25); if (JThrowable.pending !== null) break;
                    result = true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_20263), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_40 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_40";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_20359: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_40(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_40_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_40 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_40();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_20359 = "Condition nodeId=N85895 - 20359 type=CollisionNP parameters=Bullet,Base,,,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            let gdGameLayerList2: BasicArrayList | null = this.globals!.BulletGDGameLayerList;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BaseGDGameLayerList;
            let index2: i32 = 0;
            while ((index2 &lt; gdGameLayerList2!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize2: i32 = gdGameLayerList2!.size(); if (JThrowable.pending !== null) return false;
                let gameLayer2: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList2!.get(index2)); if (JThrowable.pending !== null) return false;
                let index: i32 = 0;
                while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                    let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return false;
                    let gameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
                    if (jnp(gameLayer2!.getCollidableInferface()).isCollision(gameLayer2, gameLayer)) { if (JThrowable.pending !== null) return false;
                        if (gameLayer2!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                            this.logUtil!.putF(jstr(this.CONDITION_AS_STRING_20359) + jstr(" Collision not allowed is already destroyed"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                            return result;
                        } if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 1, gameLayer); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 9, gameLayer2); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 44, gameLayer); if (JThrowable.pending !== null) return false;
                        result = true;
                    } if (JThrowable.pending !== null) return false;
                    if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return false;
                        index--;
                    } if (JThrowable.pending !== null) return false;
                    index++;
                } if (JThrowable.pending !== null) return false;
                if (initialSize2 &gt; gdGameLayerList2!.size()) { if (JThrowable.pending !== null) return false;
                    index2--;
                } if (JThrowable.pending !== null) return false;
                index2++;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            let gdGameLayerList2: BasicArrayList | null = this.globals!.BulletGDGameLayerList;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BaseGDGameLayerList;
            let gameLayer2: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList2!.get(index3)); if (JThrowable.pending !== null) return false;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return false;
                let gameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
                if (jnp(gameLayer2!.getCollidableInferface()).isCollision(gameLayer2, gameLayer)) { if (JThrowable.pending !== null) return false;
                    if (gameLayer2!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                        this.logUtil!.putF(jstr(this.CONDITION_AS_STRING_20359) + jstr(" Collision not allowed is already destroyed"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                        return result;
                    } if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 1, gameLayer); if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 9, gameLayer2); if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 44, gameLayer); if (JThrowable.pending !== null) return false;
                    result = true;
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>                } if (JThrowable.pending !== null) return false;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return false;
                    index--;
                } if (JThrowable.pending !== null) return false;
                index++;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            let result: bool = false;
            do {
                let BulletGDGameLayerList: BasicArrayList | null = jnn(this.globals).BulletGDGameLayerList; if (JThrowable.pending !== null) break;
                if (jnn(BulletGDGameLayerList).size() == 0) { if (JThrowable.pending !== null) break;
                    return false;
                } if (JThrowable.pending !== null) break;
                let BulletGDGameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(jnn(BulletGDGameLayerList).get(0)); if (JThrowable.pending !== null) break;
                let Bullet: Bullet | null = changetype&lt;Bullet | null&gt;(jnn(BulletGDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                let BaseGDGameLayerList: BasicArrayList | null = jnn(this.globals).BaseGDGameLayerList; if (JThrowable.pending !== null) break;
                if (jnn(BaseGDGameLayerList).size() == 0) { if (JThrowable.pending !== null) break;
                    return false;
                } if (JThrowable.pending !== null) break;
                let BaseGDGameLayer25: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(jnn(BaseGDGameLayerList).get(0)); if (JThrowable.pending !== null) break;
                let Base25: Base | null = changetype&lt;Base | null&gt;(jnn(BaseGDGameLayer25).gdObject); if (JThrowable.pending !== null) break;
                if (jnn(jnn(BaseGDGameLayer25).getCollidableInferface()).isCollision(BaseGDGameLayer25, BulletGDGameLayer)) { if (JThrowable.pending !== null) break;
                    if (jnn(BaseGDGameLayer25).isDestroyed()) { if (JThrowable.pending !== null) break;
                        jnn(this.logUtil).putF(jstr(this.CONDITION_AS_STRING_20359) + jstr(" GD Collision not allowed is already destroyed"), this, jnn(this.commonStrings).PROCESS); if (JThrowable.pending !== null) break;
                        return result;
                    } if (JThrowable.pending !== null) break;
                    JArrays.putn(gameLayerArray, 9, BulletGDGameLayer); if (JThrowable.pending !== null) break;
                    JArrays.putn(gameLayerArray, 44, BaseGDGameLayer25); if (JThrowable.pending !== null) break;
                    result = true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_20359), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_41 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_41";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_20460: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_41(): void {
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_41_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_41 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_41();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDExtensionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; this.gdExtensionGDNodes = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_20460 = "Condition nodeId=N85996 - 20460 type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                let BulletGDGameLayer: GDGameLayer | null = JArrays.getn(gameLayerArray, 9); if (JThrowable.pending !== null) break;
                let Bullet: Bullet | null = changetype&lt;Bullet | null&gt;(jnn(BulletGDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                if (jnn(BulletGDGameLayer).getYP() &lt; -jnn(Bullet).Height(null)) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_20460), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_42 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_42";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_20548: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_42(): void {
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_42_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_42 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_42();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDExtensionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; this.gdExtensionGDNodes = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_20548 = "Condition nodeId=N86084 - 20548 type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                let BombGDGameLayer: GDGameLayer | null = JArrays.getn(gameLayerArray, 16); if (JThrowable.pending !== null) break;
                let Bomb: Bomb | null = changetype&lt;Bomb | null&gt;(jnn(BombGDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                if (jnn(BombGDGameLayer).getYP() &gt; jnn(this.gdUtil).SceneWindowHeight()) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_20548), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_43 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_43";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_20608: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_43(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_43_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_43 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_43();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_20608 = "Condition nodeId=N86144 - 20608 type=CollisionNP parameters=Bomb,Base,,,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            let gdGameLayerList2: BasicArrayList | null = this.globals!.BombGDGameLayerList;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BaseGDGameLayerList;
            let index2: i32 = 0;
            while ((index2 &lt; gdGameLayerList2!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize2: i32 = gdGameLayerList2!.size(); if (JThrowable.pending !== null) return false;
                let gameLayer2: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList2!.get(index2)); if (JThrowable.pending !== null) return false;
                let index: i32 = 0;
                while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                    let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return false;
                    let gameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
                    if (jnp(gameLayer2!.getCollidableInferface()).isCollision(gameLayer2, gameLayer)) { if (JThrowable.pending !== null) return false;
                        if (gameLayer2!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                            this.logUtil!.putF(jstr(this.CONDITION_AS_STRING_20608) + jstr(" Collision not allowed is already destroyed"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                            return result;
                        } if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 1, gameLayer); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 16, gameLayer2); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 44, gameLayer); if (JThrowable.pending !== null) return false;
                        result = true;
                    } if (JThrowable.pending !== null) return false;
                    if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return false;
                        index--;
                    } if (JThrowable.pending !== null) return false;
                    index++;
                } if (JThrowable.pending !== null) return false;
                if (initialSize2 &gt; gdGameLayerList2!.size()) { if (JThrowable.pending !== null) return false;
                    index2--;
                } if (JThrowable.pending !== null) return false;
                index2++;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            let gdGameLayerList2: BasicArrayList | null = this.globals!.BombGDGameLayerList;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BaseGDGameLayerList;
            let gameLayer2: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList2!.get(index3)); if (JThrowable.pending !== null) return false;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return false;
                let gameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
                if (jnp(gameLayer2!.getCollidableInferface()).isCollision(gameLayer2, gameLayer)) { if (JThrowable.pending !== null) return false;
                    if (gameLayer2!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                        this.logUtil!.putF(jstr(this.CONDITION_AS_STRING_20608) + jstr(" Collision not allowed is already destroyed"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                        return result;
                    } if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 1, gameLayer); if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 16, gameLayer2); if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 44, gameLayer); if (JThrowable.pending !== null) return false;
                    result = true;
                } if (JThrowable.pending !== null) return false;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return false;
                    index--;
                } if (JThrowable.pending !== null) return false;
                index++;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            let result: bool = false;
            do {
                let BombGDGameLayerList: BasicArrayList | null = jnn(this.globals).BombGDGameLayerList; if (JThrowable.pending !== null) break;
                if (jnn(BombGDGameLayerList).size() == 0) { if (JThrowable.pending !== null) break;
                    return false;
                } if (JThrowable.pending !== null) break;
                let BombGDGameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(jnn(BombGDGameLayerList).get(0)); if (JThrowable.pending !== null) break;
                let Bomb: Bomb | null = changetype&lt;Bomb | null&gt;(jnn(BombGDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                let BaseGDGameLayerList: BasicArrayList | null = jnn(this.globals).BaseGDGameLayerList; if (JThrowable.pending !== null) break;
                if (jnn(BaseGDGameLayerList).size() == 0) { if (JThrowable.pending !== null) break;
                    return false;
                } if (JThrowable.pending !== null) break;
                let BaseGDGameLayer25: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(jnn(BaseGDGameLayerList).get(0)); if (JThrowable.pending !== null) break;
                let Base25: Base | null = changetype&lt;Base | null&gt;(jnn(BaseGDGameLayer25).gdObject); if (JThrowable.pending !== null) break;
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>                if (jnn(jnn(BaseGDGameLayer25).getCollidableInferface()).isCollision(BaseGDGameLayer25, BombGDGameLayer)) { if (JThrowable.pending !== null) break;
                    if (jnn(BaseGDGameLayer25).isDestroyed()) { if (JThrowable.pending !== null) break;
                        jnn(this.logUtil).putF(jstr(this.CONDITION_AS_STRING_20608) + jstr(" GD Collision not allowed is already destroyed"), this, jnn(this.commonStrings).PROCESS); if (JThrowable.pending !== null) break;
                        return result;
                    } if (JThrowable.pending !== null) break;
                    JArrays.putn(gameLayerArray, 16, BombGDGameLayer); if (JThrowable.pending !== null) break;
                    JArrays.putn(gameLayerArray, 44, BaseGDGameLayer25); if (JThrowable.pending !== null) break;
                    result = true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_20608), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_44 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_44";
    }
    gameTickTimeDelayHelper: GameTickTimeDelayHelper | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    resources: GD0SpecialAnimationGDResources | null = null;
    EVENT_AS_STRING_20722: string | null = null;
    CONDITION_AS_STRING_20727: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_44(): void {
        
        
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_44_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_44 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_44();
            { const jt = GameTickTimeDelayHelperFactory.getInstance(); if (JThrowable.pending !== null) return this; this.gameTickTimeDelayHelper = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGDResources.getInstance(); if (JThrowable.pending !== null) return this; this.resources = jt; }; if (JThrowable.pending !== null) return this;
            this.EVENT_AS_STRING_20722 = "Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable=";
            this.CONDITION_AS_STRING_20727 = "Condition nodeId=N86263 - 20727 type=Timer parameters=,15,UFOTimer,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            this.globals!.UFOTimerTimeDelayHelper!.delay = (1000 * 15);
            if (this.globals!.UFOTimerTimeDelayHelper!.isTime(this.gameTickTimeDelayHelper!.startTime)) { if (JThrowable.pending !== null) return false;
                return true;
            } else { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_20727), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_45 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_45";
    }
    groupLayerManagerListener: GroupLayerManagerListener | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_20749: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_45(): void {
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_45_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_45 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_45();
            { const jt = GroupLayerManagerListener.getInstance(); if (JThrowable.pending !== null) return this; this.groupLayerManagerListener = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_20749 = "Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = this.processC(); if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_20749), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processC(): bool {
            if (JThrowable.pending !== null) return false;
            let size: i32 = this.groupLayerManagerListener!.getGroupSize(this.globals!.UFOGroupInterface); if (JThrowable.pending !== null) return false;
            if (size &lt; 1) {
                return true;
            } else {
                return false;
            }
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_46 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_46";
    }
    CONDITION_AS_STRING_20833: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_46(): void {
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_46_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_46 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_46();
            this.CONDITION_AS_STRING_20833 = "Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_20833), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_47 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_47";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_20882: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_47(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_47_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_47 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_47();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_20882 = "Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,Bullet,,,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            let gdGameLayerList2: BasicArrayList | null = this.globals!.UFOGDGameLayerList;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BulletGDGameLayerList;
            let index2: i32 = 0;
            while ((index2 &lt; gdGameLayerList2!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize2: i32 = gdGameLayerList2!.size(); if (JThrowable.pending !== null) return false;
                let gameLayer2: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList2!.get(index2)); if (JThrowable.pending !== null) return false;
                let index: i32 = 0;
                while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                    let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return false;
                    let gameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
                    if (jnp(gameLayer2!.getCollidableInferface()).isCollision(gameLayer2, gameLayer)) { if (JThrowable.pending !== null) return false;
                        if (gameLayer2!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                            this.logUtil!.putF(jstr(this.CONDITION_AS_STRING_20882) + jstr(" Collision not allowed is already destroyed"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                            return result;
                        } if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 1, gameLayer); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 15, gameLayer2); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 34, gameLayer); if (JThrowable.pending !== null) return false;
                        result = true;
                    } if (JThrowable.pending !== null) return false;
                    if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return false;
                        index--;
                    } if (JThrowable.pending !== null) return false;
                    index++;
                } if (JThrowable.pending !== null) return false;
                if (initialSize2 &gt; gdGameLayerList2!.size()) { if (JThrowable.pending !== null) return false;
                    index2--;
                } if (JThrowable.pending !== null) return false;
                index2++;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            let gdGameLayerList2: BasicArrayList | null = this.globals!.UFOGDGameLayerList;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BulletGDGameLayerList;
            let gameLayer2: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList2!.get(index3)); if (JThrowable.pending !== null) return false;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return false;
                let gameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
                if (jnp(gameLayer2!.getCollidableInferface()).isCollision(gameLayer2, gameLayer)) { if (JThrowable.pending !== null) return false;
                    if (gameLayer2!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                        this.logUtil!.putF(jstr(this.CONDITION_AS_STRING_20882) + jstr(" Collision not allowed is already destroyed"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                        return result;
                    } if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 1, gameLayer); if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 15, gameLayer2); if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 34, gameLayer); if (JThrowable.pending !== null) return false;
                    result = true;
                } if (JThrowable.pending !== null) return false;
                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return false;
                    index--;
                } if (JThrowable.pending !== null) return false;
                index++;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            let result: bool = false;
            do {
                let BulletGDGameLayerList: BasicArrayList | null = jnn(this.globals).BulletGDGameLayerList; if (JThrowable.pending !== null) break;
                if (jnn(BulletGDGameLayerList).size() == 0) { if (JThrowable.pending !== null) break;
                    return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>                } if (JThrowable.pending !== null) break;
                let BulletGDGameLayer25: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(jnn(BulletGDGameLayerList).get(0)); if (JThrowable.pending !== null) break;
                let Bullet25: Bullet | null = changetype&lt;Bullet | null&gt;(jnn(BulletGDGameLayer25).gdObject); if (JThrowable.pending !== null) break;
                let UFOGDGameLayerList: BasicArrayList | null = jnn(this.globals).UFOGDGameLayerList; if (JThrowable.pending !== null) break;
                if (jnn(UFOGDGameLayerList).size() == 0) { if (JThrowable.pending !== null) break;
                    return false;
                } if (JThrowable.pending !== null) break;
                let UFOGDGameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(jnn(UFOGDGameLayerList).get(0)); if (JThrowable.pending !== null) break;
                let UFO: UFO | null = changetype&lt;UFO | null&gt;(jnn(UFOGDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                if (jnn(jnn(BulletGDGameLayer25).getCollidableInferface()).isCollision(BulletGDGameLayer25, UFOGDGameLayer)) { if (JThrowable.pending !== null) break;
                    if (jnn(BulletGDGameLayer25).isDestroyed()) { if (JThrowable.pending !== null) break;
                        jnn(this.logUtil).putF(jstr(this.CONDITION_AS_STRING_20882) + jstr(" GD Collision not allowed is already destroyed"), this, jnn(this.commonStrings).PROCESS); if (JThrowable.pending !== null) break;
                        return result;
                    } if (JThrowable.pending !== null) break;
                    JArrays.putn(gameLayerArray, 15, UFOGDGameLayer); if (JThrowable.pending !== null) break;
                    JArrays.putn(gameLayerArray, 34, BulletGDGameLayer25); if (JThrowable.pending !== null) break;
                    result = true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_20882), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_48 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_48";
    }
    groupLayerManagerListener: GroupLayerManagerListener | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_21019: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_48(): void {
        
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_48_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_48 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_48();
            { const jt = GroupLayerManagerListener.getInstance(); if (JThrowable.pending !== null) return this; this.groupLayerManagerListener = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_21019 = "Condition nodeId=N86555 - 21019 type=NbObjet parameters=Enemy,=,0,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = this.processC(); if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_21019), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processC(): bool {
            if (JThrowable.pending !== null) return false;
            let size: i32 = this.groupLayerManagerListener!.getGroupSize(this.globals!.EnemyGroupInterface); if (JThrowable.pending !== null) return false;
            if (size == 0) {
                return true;
            } else {
                return false;
            }
            return false;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_49 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_49";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_21177: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_49(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_49_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_49 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_49();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_21177 = "Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters=";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21179)).process()) { if (JThrowable.pending !== null) return false;
                result = true;
            } if (JThrowable.pending !== null) return false;
            if (result) {
                this.processSub(); if (JThrowable.pending !== null) return false;
                return result;
            } if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21198)).process()) { if (JThrowable.pending !== null) return false;
                result = true;
            } if (JThrowable.pending !== null) return false;
            if (result) {
                this.processSub(); if (JThrowable.pending !== null) return false;
                return result;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21179)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                this.processMotionSub(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21198)).processMotion(motionGestureEvent, lastMotionGestureInput)) { if (JThrowable.pending !== null) return false;
                this.processMotionSub(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21179)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                this.processArraySub(gameLayerArray); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            if (jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21198)).processGD(gameLayerArray)) { if (JThrowable.pending !== null) return false;
                this.processArraySub(gameLayerArray); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processSub(): void {
            if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21224)).process(); if (JThrowable.pending !== null) return;
        }
        

        processMotionSub(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): void {
            if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21224)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return;
        }
        

        processArraySub(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): void {
            if (JThrowable.pending !== null) return;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_21224)).processGD(gameLayerArray); if (JThrowable.pending !== null) return;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_50 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_50";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_21179: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_50(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_50_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_50 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_50();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_21179 = "Condition nodeId=N86715 - 21179 type=CollisionNP parameters=Ship,Enemy,,,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            let gdGameLayerList2: BasicArrayList | null = this.globals!.ShipGDGameLayerList;
            let EnemySize3: i32 = this.globals!.EnemyGDGameLayerListOfList!.size(); if (JThrowable.pending !== null) return false;
            for (let EnemyIndex3: i32 = 0; EnemyIndex3 &lt; EnemySize3; EnemyIndex3++) {
                let gdGameLayerList: BasicArrayList | null = (changetype&lt;BasicArrayList | null&gt;(this.globals!.EnemyGDGameLayerListOfList!.get(EnemyIndex3))); if (JThrowable.pending !== null) return false;
                let index2: i32 = 0;
                while ((index2 &lt; gdGameLayerList2!.size()) &amp;&amp; JThrowable.pending === null) {
                    let initialSize2: i32 = gdGameLayerList2!.size(); if (JThrowable.pending !== null) return false;
                    let gameLayer2: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList2!.get(index2)); if (JThrowable.pending !== null) return false;
                    let index: i32 = 0;
                    while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                        let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return false;
                        let gameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
                        if (jnp(gameLayer2!.getCollidableInferface()).isCollision(gameLayer2, gameLayer)) { if (JThrowable.pending !== null) return false;
                            if (gameLayer2!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                                this.logUtil!.putF(jstr(this.CONDITION_AS_STRING_21179) + jstr(" Collision not allowed is already destroyed"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                                return result;
                            } if (JThrowable.pending !== null) return false;
                            JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                            JArrays.put(this.gameGlobals!.tempGameLayerArray, 1, gameLayer); if (JThrowable.pending !== null) return false;
                            JArrays.put(this.gameGlobals!.tempGameLayerArray, 7, gameLayer2); if (JThrowable.pending !== null) return false;
                            JArrays.put(this.gameGlobals!.tempGameLayerArray, 25, gameLayer); if (JThrowable.pending !== null) return false;
                            result = true;
                        } if (JThrowable.pending !== null) return false;
                        if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return false;
                            index--;
                        } if (JThrowable.pending !== null) return false;
                        index++;
                    } if (JThrowable.pending !== null) return false;
                    if (initialSize2 &gt; gdGameLayerList2!.size()) { if (JThrowable.pending !== null) return false;
                        index2--;
                    } if (JThrowable.pending !== null) return false;
                    index2++;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            let gdGameLayerList2: BasicArrayList | null = this.globals!.ShipGDGameLayerList;
            let EnemySize3: i32 = this.globals!.EnemyGDGameLayerListOfList!.size(); if (JThrowable.pending !== null) return false;
            for (let EnemyIndex3: i32 = 0; EnemyIndex3 &lt; EnemySize3; EnemyIndex3++) {
                let gdGameLayerList: BasicArrayList | null = (changetype&lt;BasicArrayList | null&gt;(this.globals!.EnemyGDGameLayerListOfList!.get(EnemyIndex3))); if (JThrowable.pending !== null) return false;
                let gameLayer2: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList2!.get(index3)); if (JThrowable.pending !== null) return false;
                let index: i32 = 0;
                while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                    let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return false;
                    let gameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
                    if (jnp(gameLayer2!.getCollidableInferface()).isCollision(gameLayer2, gameLayer)) { if (JThrowable.pending !== null) return false;
                        if (gameLayer2!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                            this.logUtil!.putF(jstr(this.CONDITION_AS_STRING_21179) + jstr(" Collision not allowed is already destroyed"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                            return result;
                        } if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 1, gameLayer); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 7, gameLayer2); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 25, gameLayer); if (JThrowable.pending !== null) return false;
                        result = true;
                    } if (JThrowable.pending !== null) return false;
                    if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return false;
                        index--;
                    } if (JThrowable.pending !== null) return false;
                    index++;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            let result: bool = false;
            do {
                let ShipGDGameLayerList: BasicArrayList | null = jnn(this.globals).ShipGDGameLayerList; if (JThrowable.pending !== null) break;
                if (jnn(ShipGDGameLayerList).size() == 0) { if (JThrowable.pending !== null) break;
                    return false;
                } if (JThrowable.pending !== null) break;
                let ShipGDGameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(jnn(ShipGDGameLayerList).get(0)); if (JThrowable.pending !== null) break;
                let Ship: Ship | null = changetype&lt;Ship | null&gt;(jnn(ShipGDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                let sizeG25: i32 = jnn(jnn(this.globals).EnemyGDGameLayerListOfList).size(); if (JThrowable.pending !== null) break;
                for (let indexG25: i32 = 0; indexG25 &lt; sizeG25; indexG25++) {
                    let EnemyGDGameLayerList25: BasicArrayList | null = changetype&lt;BasicArrayList | null&gt;(jnn(jnn(this.globals).EnemyGDGameLayerListOfList).get(indexG25)); if (JThrowable.pending !== null) break;
                    if (jnn(EnemyGDGameLayerList25).size() == 0) { if (JThrowable.pending !== null) break;
                        return false;
                    } if (JThrowable.pending !== null) break;
                    let EnemyGDGameLayer25: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(jnn(EnemyGDGameLayerList25).get(0)); if (JThrowable.pending !== null) break;
                    let Enemy25: Enemy | null = changetype&lt;Enemy | null&gt;(jnn(EnemyGDGameLayer25).gdObject); if (JThrowable.pending !== null) break;
                    if (jnn(jnn(EnemyGDGameLayer25).getCollidableInferface()).isCollision(EnemyGDGameLayer25, ShipGDGameLayer)) { if (JThrowable.pending !== null) break;
                        if (jnn(EnemyGDGameLayer25).isDestroyed()) { if (JThrowable.pending !== null) break;
                            jnn(this.logUtil).putF(jstr(this.CONDITION_AS_STRING_21179) + jstr(" GD Collision not allowed is already destroyed"), this, jnn(this.commonStrings).PROCESS); if (JThrowable.pending !== null) break;
                            return result;
                        } if (JThrowable.pending !== null) break;
                        JArrays.putn(gameLayerArray, 7, ShipGDGameLayer); if (JThrowable.pending !== null) break;
                        JArrays.putn(gameLayerArray, 25, EnemyGDGameLayer25); if (JThrowable.pending !== null) break;
                        result = true;
                    } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_21179), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD0SpecialAnimationConditionGDNodes_Anon_init_51 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_Anon_init_51";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_21198: string | null = null;

    jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_51(): void {
        
        
        
        
    }
        

        jinit_GD0SpecialAnimationConditionGDNodes_Anon_init_51_1(jarg0: Object | null): GD0SpecialAnimationConditionGDNodes_Anon_init_51 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationConditionGDNodes_Anon_init_51();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_21198 = "Condition nodeId=N86734 - 21198 type=CollisionNP parameters=Ship,Bomb,,,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            let gdGameLayerList2: BasicArrayList | null = this.globals!.ShipGDGameLayerList;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BombGDGameLayerList;
            let index2: i32 = 0;
            while ((index2 &lt; gdGameLayerList2!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize2: i32 = gdGameLayerList2!.size(); if (JThrowable.pending !== null) return false;
                let gameLayer2: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList2!.get(index2)); if (JThrowable.pending !== null) return false;
                let index: i32 = 0;
                while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                    let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return false;
                    let gameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
                    if (jnp(gameLayer2!.getCollidableInferface()).isCollision(gameLayer2, gameLayer)) { if (JThrowable.pending !== null) return false;
                        if (gameLayer2!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                            this.logUtil!.putF(jstr(this.CONDITION_AS_STRING_21198) + jstr(" Collision not allowed is already destroyed"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                            return result;
                        } if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 1, gameLayer); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 7, gameLayer2); if (JThrowable.pending !== null) return false;
                        JArrays.put(this.gameGlobals!.tempGameLayerArray, 41, gameLayer); if (JThrowable.pending !== null) return false;
                        result = true;
                    } if (JThrowable.pending !== null) return false;
                    if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return false;
                        index--;
                    } if (JThrowable.pending !== null) return false;
                    index++;
                } if (JThrowable.pending !== null) return false;
                if (initialSize2 &gt; gdGameLayerList2!.size()) { if (JThrowable.pending !== null) return false;
                    index2--;
                } if (JThrowable.pending !== null) return false;
                index2++;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processIndex(index3: i32): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            let result: bool = false;
            let gdGameLayerList2: BasicArrayList | null = this.globals!.ShipGDGameLayerList;
            let gdGameLayerList: BasicArrayList | null = this.globals!.BombGDGameLayerList;
            let gameLayer2: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList2!.get(index3)); if (JThrowable.pending !== null) return false;
            let index: i32 = 0;
            while ((index &lt; gdGameLayerList!.size()) &amp;&amp; JThrowable.pending === null) {
                let initialSize: i32 = gdGameLayerList!.size(); if (JThrowable.pending !== null) return false;
                let gameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(gdGameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
                if (jnp(gameLayer2!.getCollidableInferface()).isCollision(gameLayer2, gameLayer)) { if (JThrowable.pending !== null) return false;
                    if (gameLayer2!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                        this.logUtil!.putF(jstr(this.CONDITION_AS_STRING_21198) + jstr(" Collision not allowed is already destroyed"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                        return result;
                    } if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 0, gameLayer2); if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 1, gameLayer); if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 7, gameLayer2); if (JThrowable.pending !== null) return false;
                    JArrays.put(this.gameGlobals!.tempGameLayerArray, 41, gameLayer); if (JThrowable.pending !== null) return false;
                    result = true;
                } if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>                if (initialSize &gt; gdGameLayerList!.size()) { if (JThrowable.pending !== null) return false;
                    index--;
                } if (JThrowable.pending !== null) return false;
                index++;
            } if (JThrowable.pending !== null) return false;
            super.processStatsE(); if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            let result: bool = false;
            do {
                let ShipGDGameLayerList: BasicArrayList | null = jnn(this.globals).ShipGDGameLayerList; if (JThrowable.pending !== null) break;
                if (jnn(ShipGDGameLayerList).size() == 0) { if (JThrowable.pending !== null) break;
                    return false;
                } if (JThrowable.pending !== null) break;
                let ShipGDGameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(jnn(ShipGDGameLayerList).get(0)); if (JThrowable.pending !== null) break;
                let Ship: Ship | null = changetype&lt;Ship | null&gt;(jnn(ShipGDGameLayer).gdObject); if (JThrowable.pending !== null) break;
                let BombGDGameLayerList: BasicArrayList | null = jnn(this.globals).BombGDGameLayerList; if (JThrowable.pending !== null) break;
                if (jnn(BombGDGameLayerList).size() == 0) { if (JThrowable.pending !== null) break;
                    return false;
                } if (JThrowable.pending !== null) break;
                let BombGDGameLayer25: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(jnn(BombGDGameLayerList).get(0)); if (JThrowable.pending !== null) break;
                let Bomb25: Bomb | null = changetype&lt;Bomb | null&gt;(jnn(BombGDGameLayer25).gdObject); if (JThrowable.pending !== null) break;
                if (jnn(jnn(BombGDGameLayer25).getCollidableInferface()).isCollision(BombGDGameLayer25, ShipGDGameLayer)) { if (JThrowable.pending !== null) break;
                    if (jnn(BombGDGameLayer25).isDestroyed()) { if (JThrowable.pending !== null) break;
                        jnn(this.logUtil).putF(jstr(this.CONDITION_AS_STRING_21198) + jstr(" GD Collision not allowed is already destroyed"), this, jnn(this.commonStrings).PROCESS); if (JThrowable.pending !== null) break;
                        return result;
                    } if (JThrowable.pending !== null) break;
                    JArrays.putn(gameLayerArray, 7, ShipGDGameLayer); if (JThrowable.pending !== null) break;
                    JArrays.putn(gameLayerArray, 41, BombGDGameLayer25); if (JThrowable.pending !== null) break;
                    result = true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_21198), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return result;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.canvas.GameGlobalsFactory
// import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.input.GDRGameInputProcessor
// import org.allbinary.game.score.HighScore
// import org.allbinary.game.score.HighScores
// import org.allbinary.game.input.GameInputProcessor
// import org.allbinary.game.input.InputFactory
// import org.allbinary.game.input.event.GameKeyEvent
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDCustomGameLayer
// import org.allbinary.game.layer.GDGameLayerFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layout.GDNodes
// import org.allbinary.game.layout.GDNodeUtil
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.game.layer.identification.GroupLayerManagerListener
// import org.allbinary.game.layout.GDObjectStrings
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.graphics.displayable.screen.DisplayPointScalar
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.layer.AllBinaryLayerManager
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.input.motion.button.TouchScreenFactory
// import org.allbinary.math.LayerDistanceUtil
// import org.allbinary.math.RectangleCollisionUtil
// import org.allbinary.thread.NullRunnable
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.time.GameTickTimeDelayHelperFactory
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.game.layer.behavior.GDBehaviorUtil
// import org.allbinary.game.physics.velocity.VelocityProperties
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.logic.system.os.GenericOperatingSystem
// import org.allbinary.logic.system.os.OperatingSystemFactory
// import org.allbinary.thread.ABRunnable
// import org.allbinary.game.layout.GDUtil

//LayoutCondition name=Title
@global export class GD1SpecialAnimationConditionGDNodes extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1SpecialAnimationConditionGDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1SpecialAnimationConditionGDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1SpecialAnimationConditionGDNodes.jclinitDone = true;
        GD1SpecialAnimationConditionGDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1SpecialAnimationConditionGDNodes.jclinit();
        return GD1SpecialAnimationConditionGDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1SpecialAnimationConditionGDNodes.jclinit();
        GD1SpecialAnimationConditionGDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1SpecialAnimationConditionGDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    stringUtil: StringUtil | null = null;
    EMPTY_STRING: string | null = null;
    touchScreenFactory: TouchScreenFactory | null = null;
    touchMotionGestureFactory: TouchMotionGestureFactory | null = null;
    rectangleCollisionUtil: RectangleCollisionUtil | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    groupLayerManagerListener: GroupLayerManagerListener | null = null;
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    gdNodes: GDNodes | null = null;
    objectStrings: GDObjectStrings | null = null;
    gdNodeStatsFactory: BaseGDNodeStats | null = null;
    gameTickTimeDelayHelper: GameTickTimeDelayHelper | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    gdBehaviorUtil: GDBehaviorUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD1GDObjectsFactory | null = null;
    imageResources: GD1SpecialAnimationImageResources | null = null;
    resources: GD1SpecialAnimationGDResources | null = null;

    jfields_GD1SpecialAnimationConditionGDNodes(): void {
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.EMPTY_STRING = this.stringUtil!.EMPTY_STRING;
    this.touchScreenFactory = TouchScreenFactory.getInstance();
    this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
    this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.groupLayerManagerListener = GroupLayerManagerListener.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.gdNodes = jnp&lt;GDNodeUtil | null&gt;(GDNodeUtil.getInstance()).getOrCreateInstance(1);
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
    }
    

    static getInstance(): GD1SpecialAnimationConditionGDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD1SpecialAnimationConditionGDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1SpecialAnimationConditionGDNodes().jinit_GD1SpecialAnimationConditionGDNodes_0(); if (JThrowable.pending !== null) return null; GD1SpecialAnimationConditionGDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1SpecialAnimationConditionGDNodes | null&gt;(GD1SpecialAnimationConditionGDNodes.instance);
    }
    

    jinit_GD1SpecialAnimationConditionGDNodes_0(): GD1SpecialAnimationConditionGDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD1SpecialAnimationConditionGDNodes(); if (JThrowable.pending !== null) return this;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            let scale: f32 = jnn(GD1LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = jnn(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) break;
            let NODE_22255: GDNode | null = new GD1SpecialAnimationConditionGDNodes_Anon_init_1().jinit_GD1SpecialAnimationConditionGDNodes_Anon_init_1_1(22255); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22255) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("22255")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22255, NODE_22255); if (JThrowable.pending !== null) break;
            let NODE_22392: GDNode | null = new GD1SpecialAnimationConditionGDNodes_Anon_init_2().jinit_GD1SpecialAnimationConditionGDNodes_Anon_init_2_1(22392); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22392) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("22392")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22392, NODE_22392); if (JThrowable.pending !== null) break;
            let NODE_22429: GDNode | null = new GD1SpecialAnimationConditionGDNodes_Anon_init_3().jinit_GD1SpecialAnimationConditionGDNodes_Anon_init_3_1(22429); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22429) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("22429")); break; }
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22429, NODE_22429); if (JThrowable.pending !== null) break;
            jnn(this.logUtil).putF(jnn(this.commonStrings).END, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

@global export class GD1SpecialAnimationConditionGDNodes_Anon_init_1 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes_Anon_init_1";
    }
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    CONDITION_AS_STRING_22255: string | null = null;

    jfields_GD1SpecialAnimationConditionGDNodes_Anon_init_1(): void {
        
        
    }
        

        jinit_GD1SpecialAnimationConditionGDNodes_Anon_init_1_1(jarg0: Object | null): GD1SpecialAnimationConditionGDNodes_Anon_init_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD1SpecialAnimationConditionGDNodes_Anon_init_1();
            { const jt = GameGlobalsFactory.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobalsFactory = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_22255 = "Condition nodeId=N87791 - 22255 type=DepartScene parameters=,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            if (this.gameGlobalsFactory!.newCanvas) {
                this.logUtil!.putF(this.CONDITION_AS_STRING_22255, this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_22255), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD1SpecialAnimationConditionGDNodes_Anon_init_2 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes_Anon_init_2";
    }
    touchMotionGestureFactory: TouchMotionGestureFactory | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_22392: string | null = null;
    released: bool = false;

    jfields_GD1SpecialAnimationConditionGDNodes_Anon_init_2(): void {
        
        
        
        
        
        
    }
        

        jinit_GD1SpecialAnimationConditionGDNodes_Anon_init_2_1(jarg0: Object | null): GD1SpecialAnimationConditionGDNodes_Anon_init_2 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD1SpecialAnimationConditionGDNodes_Anon_init_2();
            { const jt = TouchMotionGestureFactory.getInstance(); if (JThrowable.pending !== null) return this; this.touchMotionGestureFactory = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD1SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_22392 = "Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,";
            this.released = true;
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22406)).process(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            if (motionGestureEvent!.getMotionGesture() == this.touchMotionGestureFactory!.RELEASED) { if (JThrowable.pending !== null) return false;
                this.released = true;
                return false;
            } if (JThrowable.pending !== null) return false;
            if (motionGestureEvent!.getMotionGesture() == this.touchMotionGestureFactory!.PRESSED) { if (JThrowable.pending !== null) return false;
                this.released = false;
            } if (JThrowable.pending !== null) return false;
            if (this.released) {
                return false;
            }
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22406)).processMotion(motionGestureEvent, lastMotionGestureInput); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            this.processReleasedStats_0(); if (JThrowable.pending !== null) return false;
            jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22406)).processReleased_0(); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_22392), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD1SpecialAnimationConditionGDNodes_Anon_init_3 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes_Anon_init_3";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    CONDITION_AS_STRING_22429: string | null = null;

    jfields_GD1SpecialAnimationConditionGDNodes_Anon_init_3(): void {
        
        
        
        
    }
        

        jinit_GD1SpecialAnimationConditionGDNodes_Anon_init_3_1(jarg0: Object | null): GD1SpecialAnimationConditionGDNodes_Anon_init_3 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD1SpecialAnimationConditionGDNodes_Anon_init_3();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD1SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
            this.CONDITION_AS_STRING_22429 = "Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            super.processStats(); if (JThrowable.pending !== null) return false;
            this.logUtil!.putF(this.CONDITION_AS_STRING_22429, this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>            JArrays.put(this.globals!.anyKeyProcessorArray, 0, new GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1().jinit_GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1_0()); if (JThrowable.pending !== null) return false;
            JArrays.put(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22429, new GDNode().jinit_GDNode_1(22429)); if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processMotionStats(motionGestureEvent); if (JThrowable.pending !== null) return false;
            return this.process();
        }
        

        processGD(gameLayerArray: StaticArray&lt;GDGameLayer | null&gt; | null): bool {
            if (JThrowable.pending !== null) return false;
            super.processGDStats(gameLayerArray); if (JThrowable.pending !== null) return false;
            do {
                { const jrv = this.process(); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr(this.CONDITION_AS_STRING_22429), this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        }
        

        processGDGameLayer(gameLayer: GDGameLayer | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            let gdObject: GDObject | null = gameLayer!.gdObject;
            this.processGDObject(gdObject, x, y); if (JThrowable.pending !== null) return;
        }
        

        processGDObject(gdObject: GDObject | null, x: i32, y: i32): void {
            if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        }
}

@global export class GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1 extends GDRGameInputProcessor {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;

    jfields_GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1(): void {
            
            
            
    }
            

            jinit_GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1_0(): GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1 {
                if (JThrowable.pending !== null) return this;
                super.jinit_GDRGameInputProcessor_0();
                this.jfields_GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1();
                { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = GD1SpecialAnimationGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
                return this;
            }
            

            process(allbinaryLayerManager: AllBinaryLayerManager | null, keyAsInteger: JInteger | null): void {
                if (JThrowable.pending !== null) return;
                this.releasedGameInputProcessor!.process(allbinaryLayerManager, keyAsInteger); if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22440)).process(); if (JThrowable.pending !== null) return;
            }
            

            processReleased(allbinaryLayerManager: AllBinaryLayerManager | null, keyAsInteger: JInteger | null): void {
                if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22440)).processReleased_0(); if (JThrowable.pending !== null) return;
                this.releasedGameInputProcessor!.processReleased(allbinaryLayerManager, keyAsInteger); if (JThrowable.pending !== null) return;
            }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
