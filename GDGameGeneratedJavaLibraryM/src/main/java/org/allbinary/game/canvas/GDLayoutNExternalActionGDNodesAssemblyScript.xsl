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
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutNExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.json.me.JSONTokener
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.canvas.GameGlobalsFactory
// import org.allbinary.game.canvas.ABToGBUtil
// import org.allbinary.game.canvas.GD0LayoutUtil
// import org.allbinary.game.canvas.GD0GDObjectsFactory
// import org.allbinary.game.canvas.GD0SpecialAnimationGDResources
// import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
// import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.canvas.GDGameGlobals
// import org.allbinary.game.canvas.GDGameSoftwareInfo
// import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
// import org.allbinary.game.canvas.GDGlobalsGDResources
// import org.allbinary.game.configuration.persistance.GDStructure
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
// import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayerFactory
// import org.allbinary.game.layer.behavior.GDBehaviorUtil
// import org.allbinary.game.layout.GDObjectFactory
// import org.allbinary.game.layer.behavior.PathFindingBehavior
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.SmallBasicColorCacheFactory
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.time.GameTickTimeDelayHelperFactory
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.media.audio.PlayerComposite
// import org.allbinary.media.audio.Sound
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.thread.PathFindingThreadPool
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// import org.allbinary.string.CommonPhoneStrings
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.game.layout.GDUtil

//LayoutExternalAction name=Phase1
@global export class GD0ExternalAction0GDNodes extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.action.GD0ExternalAction0GDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0ExternalAction0GDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0ExternalAction0GDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0ExternalAction0GDNodes.jclinitDone = true;
        GD0ExternalAction0GDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0ExternalAction0GDNodes.jclinit();
        return GD0ExternalAction0GDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0ExternalAction0GDNodes.jclinit();
        GD0ExternalAction0GDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0ExternalAction0GDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    stringUtil: StringUtil | null = null;
    EMPTY_STRING: string | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    basicColorUtil: BasicColorUtil | null = null;
    smallBasicColorCacheFactory: SmallBasicColorCacheFactory | null = null;
    pointFactory: PointFactory | null = null;
    gameTickTimeDelayHelper: GameTickTimeDelayHelper | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    gdBehaviorUtil: GDBehaviorUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;
    imageResources: GD0SpecialAnimationImageResources | null = null;
    resources: GD0SpecialAnimationGDResources | null = null;
    abeClientInformation: AbeClientInformationInterface | null = null;
    scale: f32 = 0.0;
    halfScale: f32 = 0.0;
    scaleTouchButtons: f32 = 0.0;

    jfields_GD0ExternalAction0GDNodes(): void {
    this.stringUtil = StringUtil.getInstance();
    this.EMPTY_STRING = this.stringUtil!.EMPTY_STRING;
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.basicColorUtil = BasicColorUtil.getInstance();
    this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.gdBehaviorUtil = GDBehaviorUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
    this.imageResources = GD0SpecialAnimationImageResources.getInstance();
    this.resources = GD0SpecialAnimationGDResources.getInstance();
    this.abeClientInformation = changetype&lt;AbeClientInformationInterface | null&gt;(GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);
    this.scale = jnp&lt;GD0LayoutUtil | null&gt;(GD0LayoutUtil.getInstance()).scale;
    this.halfScale = (this.scale) / (&lt;f32&gt;2.0);
    this.scaleTouchButtons = (&lt;f32&gt;1.0);
    }

    jinit_GD0ExternalAction0GDNodes_0(): GD0ExternalAction0GDNodes {
        super.jinit_JObject_0();
        this.jfields_GD0ExternalAction0GDNodes();
        return this;
    }
    

    static getInstance(): GD0ExternalAction0GDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD0ExternalAction0GDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0ExternalAction0GDNodes().jinit_GD0ExternalAction0GDNodes_0(); if (JThrowable.pending !== null) return null; GD0ExternalAction0GDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0ExternalAction0GDNodes | null&gt;(GD0ExternalAction0GDNodes.instance);
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *objectsGroupsAsString=,,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.json.me.JSONTokener
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.canvas.GameGlobalsFactory
// import org.allbinary.game.canvas.ABToGBUtil
// import org.allbinary.game.canvas.GD0LayoutUtil
// import org.allbinary.game.canvas.GD0GDObjectsFactory
// import org.allbinary.game.canvas.GD0SpecialAnimationGDResources
// import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
// import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.canvas.GDGameGlobals
// import org.allbinary.game.canvas.GDGameSoftwareInfo
// import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
// import org.allbinary.game.canvas.GDGlobalsGDResources
// import org.allbinary.game.configuration.persistance.GDStructure
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
// import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayerFactory
// import org.allbinary.game.layer.behavior.GDBehaviorUtil
// import org.allbinary.game.layout.GDObjectFactory
// import org.allbinary.game.layer.behavior.PathFindingBehavior
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.SmallBasicColorCacheFactory
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.time.GameTickTimeDelayHelperFactory
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.media.audio.PlayerComposite
// import org.allbinary.media.audio.Sound
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.thread.PathFindingThreadPool
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// import org.allbinary.string.CommonPhoneStrings
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.game.layout.GDUtil

//LayoutExternalAction name=Phase1
@global export class GD0ExternalAction1GDNodes extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.action.GD0ExternalAction1GDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0ExternalAction1GDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0ExternalAction1GDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0ExternalAction1GDNodes.jclinitDone = true;
        GD0ExternalAction1GDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0ExternalAction1GDNodes.jclinit();
        return GD0ExternalAction1GDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0ExternalAction1GDNodes.jclinit();
        GD0ExternalAction1GDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0ExternalAction1GDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    stringUtil: StringUtil | null = null;
    EMPTY_STRING: string | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    basicColorUtil: BasicColorUtil | null = null;
    smallBasicColorCacheFactory: SmallBasicColorCacheFactory | null = null;
    pointFactory: PointFactory | null = null;
    gameTickTimeDelayHelper: GameTickTimeDelayHelper | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    gdBehaviorUtil: GDBehaviorUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;
    imageResources: GD0SpecialAnimationImageResources | null = null;
    resources: GD0SpecialAnimationGDResources | null = null;
    abeClientInformation: AbeClientInformationInterface | null = null;
    scale: f32 = 0.0;
    halfScale: f32 = 0.0;
    scaleTouchButtons: f32 = 0.0;

    jfields_GD0ExternalAction1GDNodes(): void {
    this.stringUtil = StringUtil.getInstance();
    this.EMPTY_STRING = this.stringUtil!.EMPTY_STRING;
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.basicColorUtil = BasicColorUtil.getInstance();
    this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.gdBehaviorUtil = GDBehaviorUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
    this.imageResources = GD0SpecialAnimationImageResources.getInstance();
    this.resources = GD0SpecialAnimationGDResources.getInstance();
    this.abeClientInformation = changetype&lt;AbeClientInformationInterface | null&gt;(GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);
    this.scale = jnp&lt;GD0LayoutUtil | null&gt;(GD0LayoutUtil.getInstance()).scale;
    this.halfScale = (this.scale) / (&lt;f32&gt;2.0);
    this.scaleTouchButtons = (&lt;f32&gt;1.0);
    }

    jinit_GD0ExternalAction1GDNodes_0(): GD0ExternalAction1GDNodes {
        super.jinit_JObject_0();
        this.jfields_GD0ExternalAction1GDNodes();
        return this;
    }
    

    static getInstance(): GD0ExternalAction1GDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD0ExternalAction1GDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0ExternalAction1GDNodes().jinit_GD0ExternalAction1GDNodes_0(); if (JThrowable.pending !== null) return null; GD0ExternalAction1GDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0ExternalAction1GDNodes | null&gt;(GD0ExternalAction1GDNodes.instance);
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>/*
 *objectsGroupsAsString=,,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.json.me.JSONTokener
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.canvas.GameGlobalsFactory
// import org.allbinary.game.canvas.ABToGBUtil
// import org.allbinary.game.canvas.GD1LayoutUtil
// import org.allbinary.game.canvas.GD1GDObjectsFactory
// import org.allbinary.game.canvas.GD1SpecialAnimationGDResources
// import org.allbinary.game.canvas.GD1SpecialAnimationGlobals
// import org.allbinary.game.canvas.GD1SpecialAnimationImageResources
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.canvas.GDGameGlobals
// import org.allbinary.game.canvas.GDGameSoftwareInfo
// import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
// import org.allbinary.game.canvas.GDGlobalsGDResources
// import org.allbinary.game.configuration.persistance.GDStructure
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
// import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayerFactory
// import org.allbinary.game.layer.behavior.GDBehaviorUtil
// import org.allbinary.game.layout.GDObjectFactory
// import org.allbinary.game.layer.behavior.PathFindingBehavior
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.SmallBasicColorCacheFactory
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.time.GameTickTimeDelayHelperFactory
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.media.audio.PlayerComposite
// import org.allbinary.media.audio.Sound
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.thread.PathFindingThreadPool
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// import org.allbinary.string.CommonPhoneStrings
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.game.layout.GDUtil

//LayoutExternalAction name=Title
@global export class GD1ExternalAction0GDNodes extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.action.GD1ExternalAction0GDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1ExternalAction0GDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1ExternalAction0GDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1ExternalAction0GDNodes.jclinitDone = true;
        GD1ExternalAction0GDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1ExternalAction0GDNodes.jclinit();
        return GD1ExternalAction0GDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1ExternalAction0GDNodes.jclinit();
        GD1ExternalAction0GDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1ExternalAction0GDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    stringUtil: StringUtil | null = null;
    EMPTY_STRING: string | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    basicColorUtil: BasicColorUtil | null = null;
    smallBasicColorCacheFactory: SmallBasicColorCacheFactory | null = null;
    pointFactory: PointFactory | null = null;
    gameTickTimeDelayHelper: GameTickTimeDelayHelper | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    gdBehaviorUtil: GDBehaviorUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD1GDObjectsFactory | null = null;
    imageResources: GD1SpecialAnimationImageResources | null = null;
    resources: GD1SpecialAnimationGDResources | null = null;
    abeClientInformation: AbeClientInformationInterface | null = null;
    scale: f32 = 0.0;
    halfScale: f32 = 0.0;
    scaleTouchButtons: f32 = 0.0;

    jfields_GD1ExternalAction0GDNodes(): void {
    this.stringUtil = StringUtil.getInstance();
    this.EMPTY_STRING = this.stringUtil!.EMPTY_STRING;
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.basicColorUtil = BasicColorUtil.getInstance();
    this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.gdBehaviorUtil = GDBehaviorUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.globals = GD1SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD1GDObjectsFactory.getInstance();
    this.imageResources = GD1SpecialAnimationImageResources.getInstance();
    this.resources = GD1SpecialAnimationGDResources.getInstance();
    this.abeClientInformation = changetype&lt;AbeClientInformationInterface | null&gt;(GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);
    this.scale = jnp&lt;GD1LayoutUtil | null&gt;(GD1LayoutUtil.getInstance()).scale;
    this.halfScale = (this.scale) / (&lt;f32&gt;2.0);
    this.scaleTouchButtons = jnp&lt;GDConfig | null&gt;(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0));
    }

    jinit_GD1ExternalAction0GDNodes_0(): GD1ExternalAction0GDNodes {
        super.jinit_JObject_0();
        this.jfields_GD1ExternalAction0GDNodes();
        return this;
    }
    

    static getInstance(): GD1ExternalAction0GDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD1ExternalAction0GDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1ExternalAction0GDNodes().jinit_GD1ExternalAction0GDNodes_0(); if (JThrowable.pending !== null) return null; GD1ExternalAction0GDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1ExternalAction0GDNodes | null&gt;(GD1ExternalAction0GDNodes.instance);
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>/*
 *objectsGroupsAsString=,,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.json.me.JSONTokener
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.canvas.GameGlobalsFactory
// import org.allbinary.game.canvas.ABToGBUtil
// import org.allbinary.game.canvas.GD1LayoutUtil
// import org.allbinary.game.canvas.GD1GDObjectsFactory
// import org.allbinary.game.canvas.GD1SpecialAnimationGDResources
// import org.allbinary.game.canvas.GD1SpecialAnimationGlobals
// import org.allbinary.game.canvas.GD1SpecialAnimationImageResources
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.canvas.GDGameGlobals
// import org.allbinary.game.canvas.GDGameSoftwareInfo
// import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
// import org.allbinary.game.canvas.GDGlobalsGDResources
// import org.allbinary.game.configuration.persistance.GDStructure
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
// import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayerFactory
// import org.allbinary.game.layer.behavior.GDBehaviorUtil
// import org.allbinary.game.layout.GDObjectFactory
// import org.allbinary.game.layer.behavior.PathFindingBehavior
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.SmallBasicColorCacheFactory
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.time.GameTickTimeDelayHelperFactory
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.media.audio.PlayerComposite
// import org.allbinary.media.audio.Sound
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.thread.PathFindingThreadPool
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// import org.allbinary.string.CommonPhoneStrings
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.game.layout.GDUtil

//LayoutExternalAction name=Title
@global export class GD1ExternalAction1GDNodes extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.node.action.GD1ExternalAction1GDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1ExternalAction1GDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1ExternalAction1GDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1ExternalAction1GDNodes.jclinitDone = true;
        GD1ExternalAction1GDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1ExternalAction1GDNodes.jclinit();
        return GD1ExternalAction1GDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1ExternalAction1GDNodes.jclinit();
        GD1ExternalAction1GDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1ExternalAction1GDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    stringUtil: StringUtil | null = null;
    EMPTY_STRING: string | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    basicColorUtil: BasicColorUtil | null = null;
    smallBasicColorCacheFactory: SmallBasicColorCacheFactory | null = null;
    pointFactory: PointFactory | null = null;
    gameTickTimeDelayHelper: GameTickTimeDelayHelper | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    gdBehaviorUtil: GDBehaviorUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD1GDObjectsFactory | null = null;
    imageResources: GD1SpecialAnimationImageResources | null = null;
    resources: GD1SpecialAnimationGDResources | null = null;
    abeClientInformation: AbeClientInformationInterface | null = null;
    scale: f32 = 0.0;
    halfScale: f32 = 0.0;
    scaleTouchButtons: f32 = 0.0;

    jfields_GD1ExternalAction1GDNodes(): void {
    this.stringUtil = StringUtil.getInstance();
    this.EMPTY_STRING = this.stringUtil!.EMPTY_STRING;
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.basicColorUtil = BasicColorUtil.getInstance();
    this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.gdBehaviorUtil = GDBehaviorUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.globals = GD1SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD1GDObjectsFactory.getInstance();
    this.imageResources = GD1SpecialAnimationImageResources.getInstance();
    this.resources = GD1SpecialAnimationGDResources.getInstance();
    this.abeClientInformation = changetype&lt;AbeClientInformationInterface | null&gt;(GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);
    this.scale = jnp&lt;GD1LayoutUtil | null&gt;(GD1LayoutUtil.getInstance()).scale;
    this.halfScale = (this.scale) / (&lt;f32&gt;2.0);
    this.scaleTouchButtons = jnp&lt;GDConfig | null&gt;(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0));
    }

    jinit_GD1ExternalAction1GDNodes_0(): GD1ExternalAction1GDNodes {
        super.jinit_JObject_0();
        this.jfields_GD1ExternalAction1GDNodes();
        return this;
    }
    

    static getInstance(): GD1ExternalAction1GDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD1ExternalAction1GDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1ExternalAction1GDNodes().jinit_GD1ExternalAction1GDNodes_0(); if (JThrowable.pending !== null) return null; GD1ExternalAction1GDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1ExternalAction1GDNodes | null&gt;(GD1ExternalAction1GDNodes.instance);
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
