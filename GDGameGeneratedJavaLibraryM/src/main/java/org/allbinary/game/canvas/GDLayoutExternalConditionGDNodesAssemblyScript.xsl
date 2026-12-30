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
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.canvas.GameGlobalsFactory
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.input.GDRGameInputProcessor
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.identification.GroupLayerManagerListener
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layout.GDNodes
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDNodeUtil
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.color.SmallBasicColorCacheFactory
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.button.TouchScreenFactory
// import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.math.RectangleCollisionUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.logic.system.os.GenericOperatingSystem
// import org.allbinary.logic.system.os.OperatingSystemFactory
// import org.allbinary.time.GameTickTimeDelayHelperFactory
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil
// import org.allbinary.thread.NullRunnable
// import org.allbinary.game.layout.GDUtil

//LayoutExternalCondition name=Phase1
@global export class GD0SpecialAnimationExternalConditionGDNodes extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationExternalConditionGDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0SpecialAnimationExternalConditionGDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0SpecialAnimationExternalConditionGDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0SpecialAnimationExternalConditionGDNodes.jclinitDone = true;
        GD0SpecialAnimationExternalConditionGDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0SpecialAnimationExternalConditionGDNodes.jclinit();
        return GD0SpecialAnimationExternalConditionGDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0SpecialAnimationExternalConditionGDNodes.jclinit();
        GD0SpecialAnimationExternalConditionGDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0SpecialAnimationExternalConditionGDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    rectangleCollisionUtil: RectangleCollisionUtil | null = null;
    basicColorUtil: BasicColorUtil | null = null;
    smallBasicColorCacheFactory: SmallBasicColorCacheFactory | null = null;
    touchScreenFactory: TouchScreenFactory | null = null;
    touchMotionGestureFactory: TouchMotionGestureFactory | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    gameTickTimeDelayHelper: GameTickTimeDelayHelper | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    groupLayerManagerListener: GroupLayerManagerListener | null = null;
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    gdNodes: GDNodes | null = null;
    gdNodeStatsFactory: BaseGDNodeStats | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;
    imageResources: GD0SpecialAnimationImageResources | null = null;

    jfields_GD0SpecialAnimationExternalConditionGDNodes(): void {
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    this.basicColorUtil = BasicColorUtil.getInstance();
    this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    this.touchScreenFactory = TouchScreenFactory.getInstance();
    this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.groupLayerManagerListener = GroupLayerManagerListener.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.gdNodes = jnp&lt;GDNodeUtil | null&gt;(GDNodeUtil.getInstance()).getOrCreateInstance(0);
    this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
    this.imageResources = GD0SpecialAnimationImageResources.getInstance();
    }
    

    static getInstance(): GD0SpecialAnimationExternalConditionGDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD0SpecialAnimationExternalConditionGDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0SpecialAnimationExternalConditionGDNodes().jinit_GD0SpecialAnimationExternalConditionGDNodes_0(); if (JThrowable.pending !== null) return null; GD0SpecialAnimationExternalConditionGDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0SpecialAnimationExternalConditionGDNodes | null&gt;(GD0SpecialAnimationExternalConditionGDNodes.instance);
    }
    

    jinit_GD0SpecialAnimationExternalConditionGDNodes_0(): GD0SpecialAnimationExternalConditionGDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD0SpecialAnimationExternalConditionGDNodes(); if (JThrowable.pending !== null) return this;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            let scale: f32 = jnn(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
            jnn(this.logUtil).putF(jnn(this.commonStrings).END, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.canvas.GameGlobalsFactory
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.input.GDRGameInputProcessor
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.identification.GroupLayerManagerListener
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layout.GDNodes
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDNodeUtil
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.color.SmallBasicColorCacheFactory
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.button.TouchScreenFactory
// import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.math.RectangleCollisionUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.logic.system.os.GenericOperatingSystem
// import org.allbinary.logic.system.os.OperatingSystemFactory
// import org.allbinary.time.GameTickTimeDelayHelperFactory
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil
// import org.allbinary.thread.NullRunnable
// import org.allbinary.game.layout.GDUtil

//LayoutExternalCondition name=Title
@global export class GD1SpecialAnimationExternalConditionGDNodes extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationExternalConditionGDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1SpecialAnimationExternalConditionGDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1SpecialAnimationExternalConditionGDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1SpecialAnimationExternalConditionGDNodes.jclinitDone = true;
        GD1SpecialAnimationExternalConditionGDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1SpecialAnimationExternalConditionGDNodes.jclinit();
        return GD1SpecialAnimationExternalConditionGDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1SpecialAnimationExternalConditionGDNodes.jclinit();
        GD1SpecialAnimationExternalConditionGDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1SpecialAnimationExternalConditionGDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    rectangleCollisionUtil: RectangleCollisionUtil | null = null;
    basicColorUtil: BasicColorUtil | null = null;
    smallBasicColorCacheFactory: SmallBasicColorCacheFactory | null = null;
    touchScreenFactory: TouchScreenFactory | null = null;
    touchMotionGestureFactory: TouchMotionGestureFactory | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    gameTickTimeDelayHelper: GameTickTimeDelayHelper | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    groupLayerManagerListener: GroupLayerManagerListener | null = null;
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    gdNodes: GDNodes | null = null;
    gdNodeStatsFactory: BaseGDNodeStats | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD1GDObjectsFactory | null = null;
    imageResources: GD1SpecialAnimationImageResources | null = null;

    jfields_GD1SpecialAnimationExternalConditionGDNodes(): void {
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    this.basicColorUtil = BasicColorUtil.getInstance();
    this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    this.touchScreenFactory = TouchScreenFactory.getInstance();
    this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.groupLayerManagerListener = GroupLayerManagerListener.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.gdNodes = jnp&lt;GDNodeUtil | null&gt;(GDNodeUtil.getInstance()).getOrCreateInstance(1);
    this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.globals = GD1SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD1GDObjectsFactory.getInstance();
    this.imageResources = GD1SpecialAnimationImageResources.getInstance();
    }
    

    static getInstance(): GD1SpecialAnimationExternalConditionGDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD1SpecialAnimationExternalConditionGDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1SpecialAnimationExternalConditionGDNodes().jinit_GD1SpecialAnimationExternalConditionGDNodes_0(); if (JThrowable.pending !== null) return null; GD1SpecialAnimationExternalConditionGDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1SpecialAnimationExternalConditionGDNodes | null&gt;(GD1SpecialAnimationExternalConditionGDNodes.instance);
    }
    

    jinit_GD1SpecialAnimationExternalConditionGDNodes_0(): GD1SpecialAnimationExternalConditionGDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD1SpecialAnimationExternalConditionGDNodes(); if (JThrowable.pending !== null) return this;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            let scale: f32 = jnn(GD1LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = jnn(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) break;
            jnn(this.logUtil).putF(jnn(this.commonStrings).END, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
