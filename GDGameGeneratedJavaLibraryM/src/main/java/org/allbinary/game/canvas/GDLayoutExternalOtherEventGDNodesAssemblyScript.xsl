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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDGameLayerFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layout.GDObjectStrings
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.thread.SecondaryThreadPool
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.game.layout.GDUtil

//LayoutExternalOtherEvent name=Phase1
@global export class GD0SpecialAnimationExternalOtherEventGDNodes extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationExternalOtherEventGDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0SpecialAnimationExternalOtherEventGDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0SpecialAnimationExternalOtherEventGDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0SpecialAnimationExternalOtherEventGDNodes.jclinitDone = true;
        GD0SpecialAnimationExternalOtherEventGDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0SpecialAnimationExternalOtherEventGDNodes.jclinit();
        return GD0SpecialAnimationExternalOtherEventGDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0SpecialAnimationExternalOtherEventGDNodes.jclinit();
        GD0SpecialAnimationExternalOtherEventGDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0SpecialAnimationExternalOtherEventGDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    objectStrings: GDObjectStrings | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;
    imageResources: GD0SpecialAnimationImageResources | null = null;
    resources: GD0SpecialAnimationGDResources | null = null;

    jfields_GD0SpecialAnimationExternalOtherEventGDNodes(): void {
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.objectStrings = GDObjectStrings.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
    this.imageResources = GD0SpecialAnimationImageResources.getInstance();
    this.resources = GD0SpecialAnimationGDResources.getInstance();
    }
    

    static getInstance(): GD0SpecialAnimationExternalOtherEventGDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD0SpecialAnimationExternalOtherEventGDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0SpecialAnimationExternalOtherEventGDNodes().jinit_GD0SpecialAnimationExternalOtherEventGDNodes_0(); if (JThrowable.pending !== null) return null; GD0SpecialAnimationExternalOtherEventGDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0SpecialAnimationExternalOtherEventGDNodes | null&gt;(GD0SpecialAnimationExternalOtherEventGDNodes.instance);
    }
    

    jinit_GD0SpecialAnimationExternalOtherEventGDNodes_0(): GD0SpecialAnimationExternalOtherEventGDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD0SpecialAnimationExternalOtherEventGDNodes(); if (JThrowable.pending !== null) return this;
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
// import javax.microedition.lcdui.Image
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDGameLayerFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layout.GDObjectStrings
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.thread.SecondaryThreadPool
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.game.layout.GDUtil

//LayoutExternalOtherEvent name=Title
@global export class GD1SpecialAnimationExternalOtherEventGDNodes extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationExternalOtherEventGDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1SpecialAnimationExternalOtherEventGDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1SpecialAnimationExternalOtherEventGDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1SpecialAnimationExternalOtherEventGDNodes.jclinitDone = true;
        GD1SpecialAnimationExternalOtherEventGDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1SpecialAnimationExternalOtherEventGDNodes.jclinit();
        return GD1SpecialAnimationExternalOtherEventGDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1SpecialAnimationExternalOtherEventGDNodes.jclinit();
        GD1SpecialAnimationExternalOtherEventGDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1SpecialAnimationExternalOtherEventGDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    objectStrings: GDObjectStrings | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD1GDObjectsFactory | null = null;
    imageResources: GD1SpecialAnimationImageResources | null = null;
    resources: GD1SpecialAnimationGDResources | null = null;

    jfields_GD1SpecialAnimationExternalOtherEventGDNodes(): void {
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.objectStrings = GDObjectStrings.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.globals = GD1SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD1GDObjectsFactory.getInstance();
    this.imageResources = GD1SpecialAnimationImageResources.getInstance();
    this.resources = GD1SpecialAnimationGDResources.getInstance();
    }
    

    static getInstance(): GD1SpecialAnimationExternalOtherEventGDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD1SpecialAnimationExternalOtherEventGDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1SpecialAnimationExternalOtherEventGDNodes().jinit_GD1SpecialAnimationExternalOtherEventGDNodes_0(); if (JThrowable.pending !== null) return null; GD1SpecialAnimationExternalOtherEventGDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1SpecialAnimationExternalOtherEventGDNodes | null&gt;(GD1SpecialAnimationExternalOtherEventGDNodes.instance);
    }
    

    jinit_GD1SpecialAnimationExternalOtherEventGDNodes_0(): GD1SpecialAnimationExternalOtherEventGDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD1SpecialAnimationExternalOtherEventGDNodes(); if (JThrowable.pending !== null) return this;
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
