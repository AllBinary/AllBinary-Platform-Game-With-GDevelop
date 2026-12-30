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
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
// import org.allbinary.game.input.GameInputProcessorUtil
// import org.allbinary.game.input.GameInputProcessor
// import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.graphics.displayable.event.DisplayChangeEvent
// import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
// import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDInitialVariables
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDObjectStrings
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.SmallBasicColorCacheFactory
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.graphics.displayable.MyCanvas
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
// import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.util.event.AllBinaryEventObject
// import org.allbinary.thread.NullRunnable
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.game.layout.GDUtil

//LayoutBuilder name=Phase1
@global export class GD0SpecialAnimationBuilder extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationBuilder";
    }
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    pointFactory: PointFactory | null = null;
    basicColorUtil: BasicColorUtil | null = null;
    smallBasicColorCacheFactory: SmallBasicColorCacheFactory | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    objectStrings: GDObjectStrings | null = null;
    gdNodeStatsFactory: BaseGDNodeStats | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    gdGlobalsObjectsFactory: GDGlobalsGDObjectsFactory | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;

    jfields_GD0SpecialAnimationBuilder(): void {
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.basicColorUtil = BasicColorUtil.getInstance();
    this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.objectStrings = GDObjectStrings.getInstance();
    this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();
    this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
    }
    

    createSpecialAnimationImageResources(): GD0SpecialAnimationImageResources | null {
        if (JThrowable.pending !== null) return null;
        do {
            { const jrv = GD0SpecialAnimationImageResources.getInstanceOrCreate(); if (JThrowable.pending !== null) break; return jrv; }
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr("GD0SpecialAnimationImageResources"), this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    createSpecialAnimationTouchImageResources(): GD0SpecialAnimationTouchImageResources | null {
        if (JThrowable.pending !== null) return null;
        do {
            { const jrv = GD0SpecialAnimationTouchImageResources.getInstanceOrCreate(); if (JThrowable.pending !== null) break; return jrv; }
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr("GD0SpecialAnimationTouchImageResources"), this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    createSpecialAnimationGDResources(): GD0SpecialAnimationGDResources | null {
        if (JThrowable.pending !== null) return null;
        do {
            { const jrv = GD0SpecialAnimationGDResources.getInstanceOrCreate(); if (JThrowable.pending !== null) break; return jrv; }
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    createGlobalSpecialAnimationImageResources(): GDGlobalSpecialAnimationImageResources | null {
        if (JThrowable.pending !== null) return null;
        do {
            { const jrv = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate(); if (JThrowable.pending !== null) break; return jrv; }
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr("GDGlobalSpecialAnimationImageResources"), this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    createGlobalsSpecialAnimationGDResources(): GDGlobalsGDResources | null {
        if (JThrowable.pending !== null) return null;
        do {
            { const jrv = GDGlobalsGDResources.getInstanceOrCreate(); if (JThrowable.pending !== null) break; return jrv; }
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    jinit_GD0SpecialAnimationBuilder_0(): GD0SpecialAnimationBuilder {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD0SpecialAnimationBuilder(); if (JThrowable.pending !== null) return this;
        let scale: f32 = jnp&lt;GD0LayoutUtil | null&gt;(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) return this;
        let scaleLayout: i32 = 1;
        let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
        this.logUtil!.putF(JObject.jtoString(jnp(jnp(new StringMaker().jinit_StringMaker_0()!.append(this.commonStrings!.START)).append(":GD0SpecialAnimationBuilder scale: ")).appendfloat(scale)), this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        /* Java local class MouseBaseMotionGestureEventListener: hoisted after its class */
        { const jo = this.globals; const jt = new MouseBaseMotionGestureEventListener().jwithOuter_MouseBaseMotionGestureEventListener(this).jinit_MouseBaseMotionGestureEventListener_0(); if (JThrowable.pending !== null) return this; jo!.eventListenerInterfaceLastPoint = jt; }; if (JThrowable.pending !== null) return this;
        { const jo = this.globals; const jt = new GD0SpecialAnimationBuilder_Anon_init_1().jinit_GD0SpecialAnimationBuilder_Anon_init_1_1(-14489); if (JThrowable.pending !== null) return this; jo!.lastPointGDNode = jt; }; if (JThrowable.pending !== null) return this;
        { const jo = this.globals; const jt = new GD0SpecialAnimationBuilder_Anon_init_2().jinit_GD0SpecialAnimationBuilder_Anon_init_2_1(-19564); if (JThrowable.pending !== null) return this; jo!.mouseButtonGDNode_19564 = jt; }; if (JThrowable.pending !== null) return this;
        let externalEventNodes: GD0SpecialAnimationExternalEventGDNodes | null = null;
        let externalLayoutNodes: GD0SpecialAnimationExternalLayoutGDNodes | null = null;
        let externalActionNodes: GD0SpecialAnimationExternalActionGDNodes | null = null;
        let externalConditionNodes: GD0SpecialAnimationExternalConditionGDNodes | null = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        let externalOtherEventNodes: GD0SpecialAnimationExternalOtherEventGDNodes | null = null;
        let externalObjectEventNodes: GD0SpecialAnimationExternalObjectEventGDNodes | null = null;
        let actionNodes: GD0SpecialAnimationActionGDNodes | null = null;
        let conditionNodes: GD0SpecialAnimationConditionGDNodes | null = null;
        let otherEventNodes: GD0SpecialAnimationOtherEventGDNodes | null = null;
        let objectEventNodes: GD0SpecialAnimationObjectEventGDNodes | null = null;
        let nodeArray: StaticArray&lt;GDNode | null&gt; | null = this.gameGlobals!.nodeArray;
        let size: i32 = nodeArray!.length;
        let globalImageResources: GDGlobalSpecialAnimationImageResources | null = this.createGlobalSpecialAnimationImageResources(); if (JThrowable.pending !== null) return this;
        let imageResources: GD0SpecialAnimationImageResources | null = this.createSpecialAnimationImageResources(); if (JThrowable.pending !== null) return this;
        let touchImageResources: GD0SpecialAnimationTouchImageResources | null = this.createSpecialAnimationTouchImageResources(); if (JThrowable.pending !== null) return this;
        let globalResources: GDGlobalsGDResources | null = this.createGlobalsSpecialAnimationGDResources(); if (JThrowable.pending !== null) return this;
        let resources: GD0SpecialAnimationGDResources | null = this.createSpecialAnimationGDResources(); if (JThrowable.pending !== null) return this;
        { const jt = GD0SpecialAnimationExternalEventGDNodes.getInstance(); if (JThrowable.pending !== null) return this; externalEventNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD0SpecialAnimationExternalLayoutGDNodes.getInstance(); if (JThrowable.pending !== null) return this; externalLayoutNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD0SpecialAnimationExternalActionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; externalActionNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD0SpecialAnimationExternalConditionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; externalConditionNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD0SpecialAnimationExternalOtherEventGDNodes.getInstance(); if (JThrowable.pending !== null) return this; externalOtherEventNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD0SpecialAnimationExternalObjectEventGDNodes.getInstance(); if (JThrowable.pending !== null) return this; externalObjectEventNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD0SpecialAnimationActionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; actionNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD0SpecialAnimationConditionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; conditionNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD0SpecialAnimationOtherEventGDNodes.getInstance(); if (JThrowable.pending !== null) return this; otherEventNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD0SpecialAnimationObjectEventGDNodes.getInstance(); if (JThrowable.pending !== null) return this; objectEventNodes = jt; }; if (JThrowable.pending !== null) return this;
        do {
            jnn(GD0Game0CreateInstance.getInstance()).init(imageResources, resources); if (JThrowable.pending !== null) break;
            jnn(GD0Game1CreateInstance.getInstance()).init(imageResources, resources); if (JThrowable.pending !== null) break;
            jnn(GD0Game2CreateInstance.getInstance()).init(imageResources, resources); if (JThrowable.pending !== null) break;
            jnn(GD0Game3CreateInstance.getInstance()).init(imageResources, resources); if (JThrowable.pending !== null) break;
            jnn(GD0Game4CreateInstance.getInstance()).init(imageResources, resources); if (JThrowable.pending !== null) break;
            jnn(GD0Game5CreateInstance.getInstance()).init(imageResources, resources); if (JThrowable.pending !== null) break;
            jnn(GD0Game6CreateInstance.getInstance()).init(imageResources, resources); if (JThrowable.pending !== null) break;
            jnn(GD0Game7CreateInstance.getInstance()).init(imageResources, resources); if (JThrowable.pending !== null) break;
            jnn(GD0Game8CreateInstance.getInstance()).init(imageResources, resources); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        this.build(); if (JThrowable.pending !== null) return this;
        this.logUtil!.putF(this.commonStrings!.END, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    build(): void {
        if (JThrowable.pending !== null) return;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).PROCESS); if (JThrowable.pending !== null) break;
            let scale: f32 = jnn(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
            let tempGameLayerUtil: TempGameLayerUtil | null = TempGameLayerUtil.getInstance(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>)).process(); if (JThrowable.pending !== null) break;
            let nodeList19171: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) break;
            let nodeList20149: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) break;
            let nodeList20263: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) break;
            let nodeList20359: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) break;
            let nodeList20608: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) break;
            let nodeList20882: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19911)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19973)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20035)).process(); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.globals).anyKeyProcessorArray, 0) == null) { if (JThrowable.pending !== null) break;
                JArrays.putn(jnn(this.globals).anyKeyProcessorArray, 0, GameInputProcessor.getInstance()); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            GameInputProcessorUtil.init(jnn(this.globals).inputProcessorArray); if (JThrowable.pending !== null) break;
            GameInputProcessorUtil.init(jnn(this.globals).unmappedInputProcessorArray); if (JThrowable.pending !== null) break;
            jnn(this.logUtil).putF("DepartScene - completed newCanvas is now false", this, jnn(this.commonStrings).PROCESS); if (JThrowable.pending !== null) break;
            jnn(this.gameGlobalsFactory).newCanvas = false; if (JThrowable.pending !== null) break;
            jnn(jnn(this.globals).eventListenerInterfaceLastPoint).initialized = true; if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.logUtil!.putF(this.commonStrings!.END, this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return;
    }
}

@global export class GD0SpecialAnimationBuilder_Anon_init_1 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationBuilder_Anon_init_1";
    }
    touchMotionGestureFactory: TouchMotionGestureFactory | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;

    jfields_GD0SpecialAnimationBuilder_Anon_init_1(): void {
        
        
        
    }
        

        jinit_GD0SpecialAnimationBuilder_Anon_init_1_1(jarg0: Object | null): GD0SpecialAnimationBuilder_Anon_init_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationBuilder_Anon_init_1();
            { const jt = TouchMotionGestureFactory.getInstance(); if (JThrowable.pending !== null) return this; this.touchMotionGestureFactory = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            return true;
        }
}

@global export class GD0SpecialAnimationBuilder_Anon_init_2 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationBuilder_Anon_init_2";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;

    jfields_GD0SpecialAnimationBuilder_Anon_init_2(): void {
        
        
    }
        

        jinit_GD0SpecialAnimationBuilder_Anon_init_2_1(jarg0: Object | null): GD0SpecialAnimationBuilder_Anon_init_2 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0SpecialAnimationBuilder_Anon_init_2();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            return jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19564)).processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            return jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_19564)).processReleased_0();
        }
}

@global export class MouseBaseMotionGestureEventListener extends GDMotionGestureEventListener {

    jclassName(): string {
        return "org.allbinary.game.canvas.MouseBaseMotionGestureEventListener";
    }
    jouter_MouseBaseMotionGestureEventListener: GD0SpecialAnimationBuilder | null = null;
    jwithOuter_MouseBaseMotionGestureEventListener(outer: GD0SpecialAnimationBuilder | null): MouseBaseMotionGestureEventListener {
        this.jouter_MouseBaseMotionGestureEventListener = outer;
        return this;
    }
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;

    jfields_MouseBaseMotionGestureEventListener(): void {
            this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
            this.globals = GD0SpecialAnimationGlobals.getInstance();
    }

    jinit_MouseBaseMotionGestureEventListener_0(): MouseBaseMotionGestureEventListener {
        super.jinit_GDMotionGestureEventListener_0();
        this.jfields_MouseBaseMotionGestureEventListener();
        return this;
    }
            

            onMotionGestureEvent(motionGestureEvent: MotionGestureEvent | null): void {
                if (JThrowable.pending !== null) return;
                do {
                    if (!this.initialized) {
                        return;
                    }
                    { const jo = this.gameGlobalsFactory; const jt = jnn(motionGestureEvent).getCurrentPoint(); if (JThrowable.pending !== null) break; jnn(jo).point = jt; }; if (JThrowable.pending !== null) break;
                    jnn(JArrays.getn(jnn(this.globals).motionEventListOfList, jnn(this.globals).inUseMotionEventListIndex)).add(motionGestureEvent); if (JThrowable.pending !== null) break;
                } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                    let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                    let logUtil: LogUtil | null = LogUtil.getInstance(); if (JThrowable.pending !== null) return;
                    let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return;
                    logUtil!.put(commonStrings!.EXCEPTION, this, commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            }
            

            onScrolledMotionGestureEvent(motionGestureEvent: MotionGestureEvent | null): void {
                if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.globals!.scrollingMotionEventListOfList, this.globals!.inUseScrollingMotionEventListIndex)).add(motionGestureEvent); if (JThrowable.pending !== null) return;
            }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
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
// import org.allbinary.game.input.GameInputProcessorUtil
// import org.allbinary.game.input.GameInputProcessor
// import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.graphics.displayable.event.DisplayChangeEvent
// import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
// import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDInitialVariables
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDObjectStrings
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.SmallBasicColorCacheFactory
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.graphics.displayable.MyCanvas
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
// import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.util.event.AllBinaryEventObject
// import org.allbinary.thread.NullRunnable
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.game.layout.GDUtil

//LayoutBuilder name=Title
@global export class GD1SpecialAnimationBuilder extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationBuilder";
    }
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    pointFactory: PointFactory | null = null;
    basicColorUtil: BasicColorUtil | null = null;
    smallBasicColorCacheFactory: SmallBasicColorCacheFactory | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    objectStrings: GDObjectStrings | null = null;
    gdNodeStatsFactory: BaseGDNodeStats | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    gdGlobalsObjectsFactory: GDGlobalsGDObjectsFactory | null = null;
    gdObjectsFactory: GD1GDObjectsFactory | null = null;

    jfields_GD1SpecialAnimationBuilder(): void {
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.basicColorUtil = BasicColorUtil.getInstance();
    this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    this.objectStrings = GDObjectStrings.getInstance();
    this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.globals = GD1SpecialAnimationGlobals.getInstance();
    this.gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();
    this.gdObjectsFactory = GD1GDObjectsFactory.getInstance();
    }
    

    createSpecialAnimationImageResources(): GD1SpecialAnimationImageResources | null {
        if (JThrowable.pending !== null) return null;
        do {
            { const jrv = GD1SpecialAnimationImageResources.getInstanceOrCreate(); if (JThrowable.pending !== null) break; return jrv; }
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr("GD1SpecialAnimationImageResources"), this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    createSpecialAnimationTouchImageResources(): GD1SpecialAnimationTouchImageResources | null {
        if (JThrowable.pending !== null) return null;
        do {
            { const jrv = GD1SpecialAnimationTouchImageResources.getInstanceOrCreate(); if (JThrowable.pending !== null) break; return jrv; }
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr("GD1SpecialAnimationTouchImageResources"), this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    createSpecialAnimationGDResources(): GD1SpecialAnimationGDResources | null {
        if (JThrowable.pending !== null) return null;
        do {
            { const jrv = GD1SpecialAnimationGDResources.getInstanceOrCreate(); if (JThrowable.pending !== null) break; return jrv; }
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    createGlobalSpecialAnimationImageResources(): GDGlobalSpecialAnimationImageResources | null {
        if (JThrowable.pending !== null) return null;
        do {
            { const jrv = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate(); if (JThrowable.pending !== null) break; return jrv; }
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr("GDGlobalSpecialAnimationImageResources"), this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    createGlobalsSpecialAnimationGDResources(): GDGlobalsGDResources | null {
        if (JThrowable.pending !== null) return null;
        do {
            { const jrv = GDGlobalsGDResources.getInstanceOrCreate(); if (JThrowable.pending !== null) break; return jrv; }
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    jinit_GD1SpecialAnimationBuilder_0(): GD1SpecialAnimationBuilder {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD1SpecialAnimationBuilder(); if (JThrowable.pending !== null) return this;
        let scale: f32 = jnp&lt;GD1LayoutUtil | null&gt;(GD1LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) return this;
        let scaleLayout: i32 = 1;
        let scaleTouchButtons: f32 = jnp&lt;GDConfig | null&gt;(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) return this;
        this.logUtil!.putF(JObject.jtoString(jnp(jnp(new StringMaker().jinit_StringMaker_0()!.append(this.commonStrings!.START)).append(":GD1SpecialAnimationBuilder scale: ")).appendfloat(scale)), this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        /* Java local class MouseBaseMotionGestureEventListener: hoisted after its class */
        { const jo = this.globals; const jt = new MouseBaseMotionGestureEventListener().jwithOuter_MouseBaseMotionGestureEventListener(this).jinit_MouseBaseMotionGestureEventListener_0(); if (JThrowable.pending !== null) return this; jo!.eventListenerInterfaceLastPoint = jt; }; if (JThrowable.pending !== null) return this;
        { const jo = this.globals; const jt = new GD1SpecialAnimationBuilder_Anon_init_1().jinit_GD1SpecialAnimationBuilder_Anon_init_1_1(-21310); if (JThrowable.pending !== null) return this; jo!.lastPointGDNode = jt; }; if (JThrowable.pending !== null) return this;
        { const jo = this.globals; const jt = new GD1SpecialAnimationBuilder_Anon_init_2().jinit_GD1SpecialAnimationBuilder_Anon_init_2_1(-22392); if (JThrowable.pending !== null) return this; jo!.mouseButtonGDNode_22392 = jt; }; if (JThrowable.pending !== null) return this;
        let externalEventNodes: GD1SpecialAnimationExternalEventGDNodes | null = null;
        let externalLayoutNodes: GD1SpecialAnimationExternalLayoutGDNodes | null = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        let externalActionNodes: GD1SpecialAnimationExternalActionGDNodes | null = null;
        let externalConditionNodes: GD1SpecialAnimationExternalConditionGDNodes | null = null;
        let externalOtherEventNodes: GD1SpecialAnimationExternalOtherEventGDNodes | null = null;
        let externalObjectEventNodes: GD1SpecialAnimationExternalObjectEventGDNodes | null = null;
        let actionNodes: GD1SpecialAnimationActionGDNodes | null = null;
        let conditionNodes: GD1SpecialAnimationConditionGDNodes | null = null;
        let otherEventNodes: GD1SpecialAnimationOtherEventGDNodes | null = null;
        let objectEventNodes: GD1SpecialAnimationObjectEventGDNodes | null = null;
        let nodeArray: StaticArray&lt;GDNode | null&gt; | null = this.gameGlobals!.nodeArray;
        let size: i32 = nodeArray!.length;
        let globalImageResources: GDGlobalSpecialAnimationImageResources | null = this.createGlobalSpecialAnimationImageResources(); if (JThrowable.pending !== null) return this;
        let imageResources: GD1SpecialAnimationImageResources | null = this.createSpecialAnimationImageResources(); if (JThrowable.pending !== null) return this;
        let touchImageResources: GD1SpecialAnimationTouchImageResources | null = this.createSpecialAnimationTouchImageResources(); if (JThrowable.pending !== null) return this;
        let globalResources: GDGlobalsGDResources | null = this.createGlobalsSpecialAnimationGDResources(); if (JThrowable.pending !== null) return this;
        let resources: GD1SpecialAnimationGDResources | null = this.createSpecialAnimationGDResources(); if (JThrowable.pending !== null) return this;
        { const jt = GD1SpecialAnimationExternalEventGDNodes.getInstance(); if (JThrowable.pending !== null) return this; externalEventNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD1SpecialAnimationExternalLayoutGDNodes.getInstance(); if (JThrowable.pending !== null) return this; externalLayoutNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD1SpecialAnimationExternalActionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; externalActionNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD1SpecialAnimationExternalConditionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; externalConditionNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD1SpecialAnimationExternalOtherEventGDNodes.getInstance(); if (JThrowable.pending !== null) return this; externalOtherEventNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD1SpecialAnimationExternalObjectEventGDNodes.getInstance(); if (JThrowable.pending !== null) return this; externalObjectEventNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD1SpecialAnimationActionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; actionNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD1SpecialAnimationConditionGDNodes.getInstance(); if (JThrowable.pending !== null) return this; conditionNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD1SpecialAnimationOtherEventGDNodes.getInstance(); if (JThrowable.pending !== null) return this; otherEventNodes = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GD1SpecialAnimationObjectEventGDNodes.getInstance(); if (JThrowable.pending !== null) return this; objectEventNodes = jt; }; if (JThrowable.pending !== null) return this;
        do {
            jnn(GD1Game0CreateInstance.getInstance()).init(imageResources, resources); if (JThrowable.pending !== null) break;
            jnn(GD1Game1CreateInstance.getInstance()).init(imageResources, resources); if (JThrowable.pending !== null) break;
            jnn(GD1Game2CreateInstance.getInstance()).init(imageResources, resources); if (JThrowable.pending !== null) break;
            jnn(GD1Game3CreateInstance.getInstance()).init(imageResources, resources); if (JThrowable.pending !== null) break;
            jnn(GD1Game4CreateInstance.getInstance()).init(imageResources, resources); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        this.build(); if (JThrowable.pending !== null) return this;
        this.logUtil!.putF(this.commonStrings!.END, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    build(): void {
        if (JThrowable.pending !== null) return;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).PROCESS); if (JThrowable.pending !== null) break;
            let scale: f32 = jnn(GD1LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = jnn(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) break;
            let tempGameLayerUtil: TempGameLayerUtil | null = TempGameLayerUtil.getInstance(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22250)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22429)).process(); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.globals).anyKeyProcessorArray, 0) == null) { if (JThrowable.pending !== null) break;
                JArrays.putn(jnn(this.globals).anyKeyProcessorArray, 0, GameInputProcessor.getInstance()); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            GameInputProcessorUtil.init(jnn(this.globals).inputProcessorArray); if (JThrowable.pending !== null) break;
            GameInputProcessorUtil.init(jnn(this.globals).unmappedInputProcessorArray); if (JThrowable.pending !== null) break;
            jnn(this.logUtil).putF("DepartScene - completed newCanvas is now false", this, jnn(this.commonStrings).PROCESS); if (JThrowable.pending !== null) break;
            jnn(this.gameGlobalsFactory).newCanvas = false; if (JThrowable.pending !== null) break;
            jnn(jnn(this.globals).eventListenerInterfaceLastPoint).initialized = true; if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.logUtil!.putF(this.commonStrings!.END, this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return;
    }
}

@global export class GD1SpecialAnimationBuilder_Anon_init_1 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationBuilder_Anon_init_1";
    }
    touchMotionGestureFactory: TouchMotionGestureFactory | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;

    jfields_GD1SpecialAnimationBuilder_Anon_init_1(): void {
        
        
        
    }
        

        jinit_GD1SpecialAnimationBuilder_Anon_init_1_1(jarg0: Object | null): GD1SpecialAnimationBuilder_Anon_init_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD1SpecialAnimationBuilder_Anon_init_1();
            { const jt = TouchMotionGestureFactory.getInstance(); if (JThrowable.pending !== null) return this; this.touchMotionGestureFactory = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            return true;
        }
}

@global export class GD1SpecialAnimationBuilder_Anon_init_2 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationBuilder_Anon_init_2";
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;

    jfields_GD1SpecialAnimationBuilder_Anon_init_2(): void {
        
        
    }
        

        jinit_GD1SpecialAnimationBuilder_Anon_init_2_1(jarg0: Object | null): GD1SpecialAnimationBuilder_Anon_init_2 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD1SpecialAnimationBuilder_Anon_init_2();
            { const jt = GDUtil.getInstance(); if (JThrowable.pending !== null) return this; this.gdUtil = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GDGameGlobals.getInstance(); if (JThrowable.pending !== null) return this; this.gameGlobals = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        processMotion(motionGestureEvent: MotionGestureEvent | null, lastMotionGestureInput: MotionGestureInput | null): bool {
            if (JThrowable.pending !== null) return false;
            return jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22392)).processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        

        processReleased_0(): bool {
            if (JThrowable.pending !== null) return false;
            return jnp(JArrays.get(this.gameGlobals!.nodeArray, this.gameGlobals!.NODE_22392)).processReleased_0();
        }
}

@global export class MouseBaseMotionGestureEventListener extends GDMotionGestureEventListener {

    jclassName(): string {
        return "org.allbinary.game.canvas.MouseBaseMotionGestureEventListener";
    }
    jouter_MouseBaseMotionGestureEventListener: GD1SpecialAnimationBuilder | null = null;
    jwithOuter_MouseBaseMotionGestureEventListener(outer: GD1SpecialAnimationBuilder | null): MouseBaseMotionGestureEventListener {
        this.jouter_MouseBaseMotionGestureEventListener = outer;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        return this;
    }
    gameGlobalsFactory: GameGlobalsFactory | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;

    jfields_MouseBaseMotionGestureEventListener(): void {
            this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
            this.globals = GD1SpecialAnimationGlobals.getInstance();
    }

    jinit_MouseBaseMotionGestureEventListener_0(): MouseBaseMotionGestureEventListener {
        super.jinit_GDMotionGestureEventListener_0();
        this.jfields_MouseBaseMotionGestureEventListener();
        return this;
    }
            

            onMotionGestureEvent(motionGestureEvent: MotionGestureEvent | null): void {
                if (JThrowable.pending !== null) return;
                do {
                    if (!this.initialized) {
                        return;
                    }
                    { const jo = this.gameGlobalsFactory; const jt = jnn(motionGestureEvent).getCurrentPoint(); if (JThrowable.pending !== null) break; jnn(jo).point = jt; }; if (JThrowable.pending !== null) break;
                    jnn(JArrays.getn(jnn(this.globals).motionEventListOfList, jnn(this.globals).inUseMotionEventListIndex)).add(motionGestureEvent); if (JThrowable.pending !== null) break;
                } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                    let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
                    let logUtil: LogUtil | null = LogUtil.getInstance(); if (JThrowable.pending !== null) return;
                    let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return;
                    logUtil!.put(commonStrings!.EXCEPTION, this, commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            }
            

            onScrolledMotionGestureEvent(motionGestureEvent: MotionGestureEvent | null): void {
                if (JThrowable.pending !== null) return;
                jnp(JArrays.get(this.globals!.scrollingMotionEventListOfList, this.globals!.inUseScrollingMotionEventListIndex)).add(motionGestureEvent); if (JThrowable.pending !== null) return;
            }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
