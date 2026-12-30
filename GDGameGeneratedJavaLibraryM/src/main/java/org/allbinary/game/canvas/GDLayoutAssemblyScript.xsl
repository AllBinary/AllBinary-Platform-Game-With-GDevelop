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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayout</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *layoutName=Phase1
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.input.event.RawKeyEventHandler
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.form.GDFormInputProcessor
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layout.GDNodes
// import org.allbinary.game.layout.GDNodeUtil
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDObject
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.graphics.color.BasicColorSetUtil
// import org.allbinary.graphics.displayable.MyCanvas
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler
// import org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.math.RectangleCollisionUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.time.GameTickTimeDelayHelperFactory
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig

//Layout name=Phase1
@global export class GD0SpecialAnimation extends GDSpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimation";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0SpecialAnimation.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0SpecialAnimation.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0SpecialAnimation.jclinitDone = true;
        GD0SpecialAnimation.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0SpecialAnimation.jclinit();
        return GD0SpecialAnimation.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0SpecialAnimation.jclinit();
        GD0SpecialAnimation.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0SpecialAnimation.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    pointFactory: PointFactory | null = null;
    rectangleCollisionUtil: RectangleCollisionUtil | null = null;
    gameTickTimeDelayHelper: GameTickTimeDelayHelper | null = null;
    gdNodeStatsFactory: BaseGDNodeStats | null = null;
    stringBuilder: StringMaker | null = null;
    gdNodes: GDNodes | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    gdGlobalsSpecialAnimation: GDGlobalsSpecialAnimation | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    builder: GD0SpecialAnimationBuilder | null = null;
    touchMotionGestureFactory: TouchMotionGestureFactory | null = null;
    clear: bool = false;

    jfields_GD0SpecialAnimation(): void {
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
    this.stringBuilder = new StringMaker().jinit_StringMaker_0();
    this.gdNodes = jnp&lt;GDNodeUtil | null&gt;(GDNodeUtil.getInstance()).getOrCreateInstance(0);
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.gdGlobalsSpecialAnimation = GDGlobalsSpecialAnimation.getInstance();
    
    
    this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
    this.clear = false;
    }
    

    static getInstance2(abCanvas: MyCanvas | null, allBinaryGameLayerManager: AllBinaryGameLayerManager | null): GD0SpecialAnimation | null {
        if (JThrowable.pending !== null) return null;
        let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) return null;
        abToGBUtil!.abCanvas = abCanvas;
        abToGBUtil!.allBinaryGameLayerManager = allBinaryGameLayerManager;
        if (GD0SpecialAnimation.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0SpecialAnimation().jinit_GD0SpecialAnimation_0(); if (JThrowable.pending !== null) return null; GD0SpecialAnimation.instance = jt; }; if (JThrowable.pending !== null) return null;
        } else { if (JThrowable.pending !== null) return null;
            let myInstance: GD0SpecialAnimation | null = changetype&lt;GD0SpecialAnimation | null&gt;(GD0SpecialAnimation.instance);
            myInstance!.reinitInstances(); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0SpecialAnimation | null&gt;(GD0SpecialAnimation.instance);
    }
    

    static getInstance(): GD0SpecialAnimation | null {
        return changetype&lt;GD0SpecialAnimation | null&gt;(GD0SpecialAnimation.instance);
    }
    

    jinit_GD0SpecialAnimation_0(): GD0SpecialAnimation {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDSpecialAnimation_0();
        this.jfields_GD0SpecialAnimation();
        this.logUtil!.putF(this.commonStrings!.START, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        let scale: f32 = jnp&lt;GD0LayoutUtil | null&gt;(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) return this;
        let scaleLayout: i32 = 1;
        let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
        this.gdNodeStatsFactory!.reset(); if (JThrowable.pending !== null) return this;
        { const jt = GD0SpecialAnimationGlobals.getInstanceOrCreate(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
        GD0GDObjectsFactory.getInstanceOrCreate(); if (JThrowable.pending !== null) return this;
        { const jt = new GD0SpecialAnimationBuilder().jinit_GD0SpecialAnimationBuilder_0(); if (JThrowable.pending !== null) return this; this.builder = jt; }; if (JThrowable.pending !== null) return this;
        this.gdNodeStatsFactory!.log(this.stringBuilder, this); if (JThrowable.pending !== null) return this;
        this.logUtil!.putF(this.commonStrings!.END, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    processMotionEvents(): void {
        if (JThrowable.pending !== null) return;
        let motionEventList: BasicArrayList | null = changetype&lt;BasicArrayList | null&gt;(JArrays.get(this.globals!.motionEventListOfList, this.globals!.processingMotionEventListIndex)); if (JThrowable.pending !== null) return;
        let motionEventSize: i32 = motionEventList!.size(); if (JThrowable.pending !== null) return;
        let motionGestureEvent: MotionGestureEvent | null = null;
        let motionGestureInput: MotionGestureInput | null = null;
        let pressedAlready: bool = false;
        for (let index: i32 = 0; index &lt; motionEventSize; index++) {
            { const jt = changetype&lt;MotionGestureEvent | null&gt;(motionEventList!.get(index)); if (JThrowable.pending !== null) return; motionGestureEvent = jt; }; if (JThrowable.pending !== null) return;
            { const jt = motionGestureEvent!.getMotionGesture(); if (JThrowable.pending !== null) return; motionGestureInput = jt; }; if (JThrowable.pending !== null) return;
            if (motionGestureInput == this.touchMotionGestureFactory!.PRESSED) {
                this.globals!.lastMotionGestureInput = motionGestureInput;
                pressedAlready = true;
            } else if (motionGestureInput == this.touchMotionGestureFactory!.RELEASED) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                this.globals!.lastMotionGestureInput = motionGestureInput;
            }
            this.globals!.lastPointGDNode!.processMotion(motionGestureEvent, this.globals!.lastMotionGestureInput); if (JThrowable.pending !== null) return;
            this.globals!.mouseButtonGDNode_19564!.processMotion(motionGestureEvent, this.globals!.lastMotionGestureInput); if (JThrowable.pending !== null) return;
            if (motionGestureInput == this.touchMotionGestureFactory!.RELEASED) {
                this.globals!.mouseButtonGDNode_19564!.processReleased_0(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; motionEventSize; index++) {
            motionEventList!.removeAt(0); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let scrollingMotionEventList: BasicArrayList | null = changetype&lt;BasicArrayList | null&gt;(JArrays.get(this.globals!.scrollingMotionEventListOfList, this.globals!.processingMotionEventListIndex)); if (JThrowable.pending !== null) return;
        { const jt = scrollingMotionEventList!.size(); if (JThrowable.pending !== null) return; motionEventSize = jt; }; if (JThrowable.pending !== null) return;
        pressedAlready = false;
        for (let index: i32 = 0; index &lt; motionEventSize; index++) {
            { const jt = changetype&lt;MotionGestureEvent | null&gt;(scrollingMotionEventList!.get(index)); if (JThrowable.pending !== null) return; motionGestureEvent = jt; }; if (JThrowable.pending !== null) return;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            { const jt = motionGestureEvent!.getMotionGesture(); if (JThrowable.pending !== null) return; motionGestureInput = jt; }; if (JThrowable.pending !== null) return;
            if (motionGestureInput == this.touchMotionGestureFactory!.PRESSED) {
                this.globals!.lastMotionGestureInput = motionGestureInput;
                pressedAlready = true;
            } else if (motionGestureInput == this.touchMotionGestureFactory!.RELEASED) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                this.globals!.lastScrollingMotionGestureInput = motionGestureInput;
            }
        } if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; motionEventSize; index++) {
            scrollingMotionEventList!.removeAt(0); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    process(): void {
        if (JThrowable.pending !== null) return;
        do {
            jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).loop(); if (JThrowable.pending !== null) break;
            if (jnn(this.globals).processingMotionEventListIndex == 0) { if (JThrowable.pending !== null) break;
                jnn(this.globals).processingMotionEventListIndex = 1; if (JThrowable.pending !== null) break;
                jnn(this.globals).inUseMotionEventListIndex = 0; if (JThrowable.pending !== null) break;
            } else { if (JThrowable.pending !== null) break;
                jnn(this.globals).processingMotionEventListIndex = 0; if (JThrowable.pending !== null) break;
                jnn(this.globals).inUseMotionEventListIndex = 1; if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(this.globals).processingScrollingMotionEventListIndex == 0) { if (JThrowable.pending !== null) break;
                jnn(this.globals).processingScrollingMotionEventListIndex = 1; if (JThrowable.pending !== null) break;
                jnn(this.globals).inUseScrollingMotionEventListIndex = 0; if (JThrowable.pending !== null) break;
            } else { if (JThrowable.pending !== null) break;
                jnn(this.globals).processingScrollingMotionEventListIndex = 0; if (JThrowable.pending !== null) break;
                jnn(this.globals).inUseScrollingMotionEventListIndex = 1; if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            this.processMotionEvents(); if (JThrowable.pending !== null) break;
            jnn(this.gdNodes).process(); if (JThrowable.pending !== null) break;
            jnn(this.gdGlobalsSpecialAnimation).process_1_long(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18188)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18241)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18301)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18375)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19236)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19296)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19356)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19416)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19476)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19559)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19883)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19906)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19968)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20030)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20121)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20144)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20258)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20354)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20432)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20497)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20520)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20603)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20699)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20722)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20805)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20877)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20991)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21014)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21072)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21095)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21172)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21241)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21267)).process(); if (JThrowable.pending !== null) break;
            let size: i32 = 0;
            if (jnn(jnn(this.globals).Invader1GDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).Invader1GDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).Invader1GDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).Invader2GDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).Invader2GDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).Invader2GDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).Invader3GDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).Invader3GDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).Invader3GDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).ShipGDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).ShipGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).ShipGDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).BackgroundGDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).BackgroundGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).BackgroundGDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).BulletGDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                let removeList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).BulletGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                for (let index: i32 = 0; index &lt; size; index++) {
                    if (jnn(jnn(this.globals).destroyOutsideBehavior).process(jnn(this.globals).BulletGDGameLayerList, index, jnn(this.globals).graphics)) { if (JThrowable.pending !== null) break;
                        { const jarg1 = jbox(jnn(jnn(this.globals).BulletGDGameLayerList).get(index)); if (JThrowable.pending !== null) break; jnn(removeList).add(jarg1); } if (JThrowable.pending !== null) break;
                    } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                let gdGameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; (index &lt; jnn(removeList).size()) &amp;&amp; JThrowable.pending === null; index++) {
                    { const jt = changetype&lt;GDGameLayer | null&gt;(jnn(removeList).get(index)); if (JThrowable.pending !== null) break; gdGameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gdGameLayer).setDestroyed(true); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).BulletGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).BulletGDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).LeftGDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).LeftGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).LeftGDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).RightGDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).RightGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).RightGDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).FireGDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).FireGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).FireGDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).ScoreTEXTGDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).ScoreTEXTGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).ScoreTEXTGDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).ScoreNUMGDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).ScoreNUMGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).ScoreNUMGDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            if (jnn(jnn(this.globals).UFOGDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                let removeList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).UFOGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                for (let index: i32 = 0; index &lt; size; index++) {
                    if (jnn(jnn(this.globals).destroyOutsideBehavior).process(jnn(this.globals).UFOGDGameLayerList, index, jnn(this.globals).graphics)) { if (JThrowable.pending !== null) break;
                        { const jarg1 = jbox(jnn(jnn(this.globals).UFOGDGameLayerList).get(index)); if (JThrowable.pending !== null) break; jnn(removeList).add(jarg1); } if (JThrowable.pending !== null) break;
                    } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                let gdGameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; (index &lt; jnn(removeList).size()) &amp;&amp; JThrowable.pending === null; index++) {
                    { const jt = changetype&lt;GDGameLayer | null&gt;(jnn(removeList).get(index)); if (JThrowable.pending !== null) break; gdGameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gdGameLayer).setDestroyed(true); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).UFOGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).UFOGDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).BombGDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).BombGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).BombGDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).CountGDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).CountGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).CountGDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).BombTextNUMGDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).BombTextNUMGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).BombTextNUMGDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).BaseGDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).BaseGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).BaseGDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            { const jo = jnn(this.gdUtil).globalsGameTickTimeDelayHelper; const jt = jnn(this.gameTickTimeDelayHelper).startTime; if (JThrowable.pending !== null) break; jnn(jo).lastStartTime = jt; }; if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let basicColorUtil: BasicColorSetUtil | null = BasicColorSetUtil.getInstance(); if (JThrowable.pending !== null) return;
        basicColorUtil!.setBasicColorP3(graphics, jnp(BasicColorFactory.getInstance()).RED, jnp(BasicColorFactory.getInstance()).RED!.intValue()); if (JThrowable.pending !== null) return;
        this.textObjectText5(x, y); if (JThrowable.pending !== null) return;
        this.textObjectText6(x, y); if (JThrowable.pending !== null) return;
        this.textObjectText7(x, y); if (JThrowable.pending !== null) return;
        this.textObjectText8(x, y); if (JThrowable.pending !== null) return;
    }
    

    textObjectText5(x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let CountSize: i32 = this.globals!.CountRectangleList!.size(); if (JThrowable.pending !== null) return;
        if (CountSize != 0) {
            let CountGDGameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(this.globals!.CountGDGameLayerList!.get(0)); if (JThrowable.pending !== null) return;
            let CountGDobject: Count | null = changetype&lt;Count | null&gt;(CountGDGameLayer!.gdObject);
            let CountX: i32 = x + CountGDobject!.xP;
            let CountY: i32 = y + CountGDobject!.yP;
            let CountRectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(CountX, CountY), CountGDobject!.Width(this.globals!.graphics), CountGDobject!.Height(this.globals!.graphics)); if (JThrowable.pending !== null) return;
            this.globals!.CountRectangleList!.add(CountRectangle); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    textObjectText6(x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let ScoreNUMSize: i32 = this.globals!.ScoreNUMRectangleList!.size(); if (JThrowable.pending !== null) return;
        if (ScoreNUMSize != 0) {
            let ScoreNUMGDGameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(this.globals!.ScoreNUMGDGameLayerList!.get(0)); if (JThrowable.pending !== null) return;
            let ScoreNUMGDobject: ScoreNUM | null = changetype&lt;ScoreNUM | null&gt;(ScoreNUMGDGameLayer!.gdObject);
            let ScoreNUMX: i32 = x + ScoreNUMGDobject!.xP;
            let ScoreNUMY: i32 = y + ScoreNUMGDobject!.yP;
            let ScoreNUMRectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(ScoreNUMX, ScoreNUMY), ScoreNUMGDobject!.Width(this.globals!.graphics), ScoreNUMGDobject!.Height(this.globals!.graphics)); if (JThrowable.pending !== null) return;
            this.globals!.ScoreNUMRectangleList!.add(ScoreNUMRectangle); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    textObjectText7(x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let ScoreTEXTSize: i32 = this.globals!.ScoreTEXTRectangleList!.size(); if (JThrowable.pending !== null) return;
        if (ScoreTEXTSize != 0) {
            let ScoreTEXTGDGameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(this.globals!.ScoreTEXTGDGameLayerList!.get(0)); if (JThrowable.pending !== null) return;
            let ScoreTEXTGDobject: ScoreTEXT | null = changetype&lt;ScoreTEXT | null&gt;(ScoreTEXTGDGameLayer!.gdObject);
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            let ScoreTEXTX: i32 = x + ScoreTEXTGDobject!.xP;
            let ScoreTEXTY: i32 = y + ScoreTEXTGDobject!.yP;
            let ScoreTEXTRectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(ScoreTEXTX, ScoreTEXTY), ScoreTEXTGDobject!.Width(this.globals!.graphics), ScoreTEXTGDobject!.Height(this.globals!.graphics)); if (JThrowable.pending !== null) return;
            this.globals!.ScoreTEXTRectangleList!.add(ScoreTEXTRectangle); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    textObjectText8(x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let BombTextNUMSize: i32 = this.globals!.BombTextNUMRectangleList!.size(); if (JThrowable.pending !== null) return;
        if (BombTextNUMSize != 0) {
            let BombTextNUMGDGameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(this.globals!.BombTextNUMGDGameLayerList!.get(0)); if (JThrowable.pending !== null) return;
            let BombTextNUMGDobject: BombTextNUM | null = changetype&lt;BombTextNUM | null&gt;(BombTextNUMGDGameLayer!.gdObject);
            let BombTextNUMX: i32 = x + BombTextNUMGDobject!.xP;
            let BombTextNUMY: i32 = y + BombTextNUMGDobject!.yP;
            let BombTextNUMRectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(BombTextNUMX, BombTextNUMY), BombTextNUMGDobject!.Width(this.globals!.graphics), BombTextNUMGDobject!.Height(this.globals!.graphics)); if (JThrowable.pending !== null) return;
            this.globals!.BombTextNUMRectangleList!.add(BombTextNUMRectangle); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    open(): void {
        if (JThrowable.pending !== null) return;
        jnp(BasicMotionGesturesHandler.getInstance()).addListenerInterface(this.globals!.eventListenerInterfaceLastPoint); if (JThrowable.pending !== null) return;
        jnp(MovedMotionGesturesHandler.getInstance()).addListenerInterface(this.globals!.eventListenerInterfaceLastPoint); if (JThrowable.pending !== null) return;
        jnp(ScrolledMotionGesturesHandler.getInstance()).addListenerInterface(this.globals!.eventListenerInterfaceLastPoint); if (JThrowable.pending !== null) return;
        jnp&lt;GDFormInputProcessor | null&gt;(GDFormInputProcessor.getInstance()).open(); if (JThrowable.pending !== null) return;
    }
    

    close(): void {
        if (JThrowable.pending !== null) return;
        jnp&lt;GDFormInputProcessor | null&gt;(GDFormInputProcessor.getInstance()).close(); if (JThrowable.pending !== null) return;
        jnp(MovedMotionGesturesHandler.getInstance()).removeListener(this.globals!.eventListenerInterfaceLastPoint); if (JThrowable.pending !== null) return;
        jnp(BasicMotionGesturesHandler.getInstance()).removeListener(this.globals!.eventListenerInterfaceLastPoint); if (JThrowable.pending !== null) return;
        jnp(ScrolledMotionGesturesHandler.getInstance()).removeListener(this.globals!.eventListenerInterfaceLastPoint); if (JThrowable.pending !== null) return;
        let motionEventListOfList: StaticArray&lt;BasicArrayList | null&gt; | null = this.globals!.motionEventListOfList;
        let size: i32 = motionEventListOfList!.length;
        for (let index: i32 = 0; index &lt; size; index++) {
            let motionEventList: BasicArrayList | null = JArrays.get(motionEventListOfList, index); if (JThrowable.pending !== null) return;
            motionEventList!.clear(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.globals!.lastMotionGestureInput = this.touchMotionGestureFactory!.NO_MOTION;
    }
    

    reinitInstances(): void {
        if (JThrowable.pending !== null) return;
        if (!this.clear) {
            return;
        }
        this.globals!.reset(); if (JThrowable.pending !== null) return;
        let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) return;
        let allBinaryGameLayerManager: AllBinaryGameLayerManager | null = abToGBUtil!.allBinaryGameLayerManager;
        let size: i32 = 0;
        let gameLayer: GDGameLayer | null = null;
        { const jt = this.globals!.ShipGDInstanceGDGameLayerList!.size(); if (JThrowable.pending !== null) return; size = jt; }; if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; size; index++) {
            { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.ShipGDInstanceGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return; gameLayer = jt; }; if (JThrowable.pending !== null) return;
            jnp&lt;GDAnimationBehaviorBase | null&gt;(jnp&lt;GDTwodBehavior | null&gt;(gameLayer!.getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer); if (JThrowable.pending !== null) return;
            gameLayer!.gdObject!.reset(); if (JThrowable.pending !== null) return;
            gameLayer!.setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) return;
            allBinaryGameLayerManager!.insert(gameLayer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.globals!.ShipGDGameLayerList!.addAllList(this.globals!.ShipGDInstanceGDGameLayerList); if (JThrowable.pending !== null) return;
        { const jt = this.globals!.BackgroundGDInstanceGDGameLayerList!.size(); if (JThrowable.pending !== null) return; size = jt; }; if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; size; index++) {
            { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.BackgroundGDInstanceGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return; gameLayer = jt; }; if (JThrowable.pending !== null) return;
            jnp&lt;GDAnimationBehaviorBase | null&gt;(jnp&lt;GDTwodBehavior | null&gt;(gameLayer!.getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer); if (JThrowable.pending !== null) return;
            gameLayer!.gdObject!.reset(); if (JThrowable.pending !== null) return;
            gameLayer!.setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) return;
            allBinaryGameLayerManager!.insert(gameLayer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.globals!.BackgroundGDGameLayerList!.addAllList(this.globals!.BackgroundGDInstanceGDGameLayerList); if (JThrowable.pending !== null) return;
        { const jt = this.globals!.LeftGDInstanceGDGameLayerList!.size(); if (JThrowable.pending !== null) return; size = jt; }; if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; size; index++) {
            { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.LeftGDInstanceGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return; gameLayer = jt; }; if (JThrowable.pending !== null) return;
            jnp&lt;GDAnimationBehaviorBase | null&gt;(jnp&lt;GDTwodBehavior | null&gt;(gameLayer!.getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer); if (JThrowable.pending !== null) return;
            gameLayer!.gdObject!.reset(); if (JThrowable.pending !== null) return;
            gameLayer!.setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) return;
            allBinaryGameLayerManager!.insert(gameLayer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.globals!.LeftGDGameLayerList!.addAllList(this.globals!.LeftGDInstanceGDGameLayerList); if (JThrowable.pending !== null) return;
        { const jt = this.globals!.RightGDInstanceGDGameLayerList!.size(); if (JThrowable.pending !== null) return; size = jt; }; if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; size; index++) {
            { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.RightGDInstanceGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return; gameLayer = jt; }; if (JThrowable.pending !== null) return;
            jnp&lt;GDAnimationBehaviorBase | null&gt;(jnp&lt;GDTwodBehavior | null&gt;(gameLayer!.getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer); if (JThrowable.pending !== null) return;
            gameLayer!.gdObject!.reset(); if (JThrowable.pending !== null) return;
            gameLayer!.setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) return;
            allBinaryGameLayerManager!.insert(gameLayer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.globals!.RightGDGameLayerList!.addAllList(this.globals!.RightGDInstanceGDGameLayerList); if (JThrowable.pending !== null) return;
        { const jt = this.globals!.FireGDInstanceGDGameLayerList!.size(); if (JThrowable.pending !== null) return; size = jt; }; if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; size; index++) {
            { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.FireGDInstanceGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return; gameLayer = jt; }; if (JThrowable.pending !== null) return;
            jnp&lt;GDAnimationBehaviorBase | null&gt;(jnp&lt;GDTwodBehavior | null&gt;(gameLayer!.getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer); if (JThrowable.pending !== null) return;
            gameLayer!.gdObject!.reset(); if (JThrowable.pending !== null) return;
            gameLayer!.setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) return;
            allBinaryGameLayerManager!.insert(gameLayer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.globals!.FireGDGameLayerList!.addAllList(this.globals!.FireGDInstanceGDGameLayerList); if (JThrowable.pending !== null) return;
        { const jt = this.globals!.ScoreTEXTGDInstanceGDGameLayerList!.size(); if (JThrowable.pending !== null) return; size = jt; }; if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; size; index++) {
            { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.ScoreTEXTGDInstanceGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return; gameLayer = jt; }; if (JThrowable.pending !== null) return;
            jnp&lt;GDAnimationBehaviorBase | null&gt;(jnp&lt;GDTwodBehavior | null&gt;(gameLayer!.getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer); if (JThrowable.pending !== null) return;
            gameLayer!.gdObject!.reset(); if (JThrowable.pending !== null) return;
            gameLayer!.setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) return;
            allBinaryGameLayerManager!.insert(gameLayer); if (JThrowable.pending !== null) return;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        } if (JThrowable.pending !== null) return;
        this.globals!.ScoreTEXTGDGameLayerList!.addAllList(this.globals!.ScoreTEXTGDInstanceGDGameLayerList); if (JThrowable.pending !== null) return;
        { const jt = this.globals!.ScoreNUMGDInstanceGDGameLayerList!.size(); if (JThrowable.pending !== null) return; size = jt; }; if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; size; index++) {
            { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.ScoreNUMGDInstanceGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return; gameLayer = jt; }; if (JThrowable.pending !== null) return;
            jnp&lt;GDAnimationBehaviorBase | null&gt;(jnp&lt;GDTwodBehavior | null&gt;(gameLayer!.getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer); if (JThrowable.pending !== null) return;
            gameLayer!.gdObject!.reset(); if (JThrowable.pending !== null) return;
            gameLayer!.setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) return;
            allBinaryGameLayerManager!.insert(gameLayer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.globals!.ScoreNUMGDGameLayerList!.addAllList(this.globals!.ScoreNUMGDInstanceGDGameLayerList); if (JThrowable.pending !== null) return;
        { const jt = this.globals!.CountGDInstanceGDGameLayerList!.size(); if (JThrowable.pending !== null) return; size = jt; }; if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; size; index++) {
            { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.CountGDInstanceGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return; gameLayer = jt; }; if (JThrowable.pending !== null) return;
            jnp&lt;GDAnimationBehaviorBase | null&gt;(jnp&lt;GDTwodBehavior | null&gt;(gameLayer!.getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer); if (JThrowable.pending !== null) return;
            gameLayer!.gdObject!.reset(); if (JThrowable.pending !== null) return;
            gameLayer!.setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) return;
            allBinaryGameLayerManager!.insert(gameLayer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.globals!.CountGDGameLayerList!.addAllList(this.globals!.CountGDInstanceGDGameLayerList); if (JThrowable.pending !== null) return;
        { const jt = this.globals!.BombTextNUMGDInstanceGDGameLayerList!.size(); if (JThrowable.pending !== null) return; size = jt; }; if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; size; index++) {
            { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.BombTextNUMGDInstanceGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return; gameLayer = jt; }; if (JThrowable.pending !== null) return;
            jnp&lt;GDAnimationBehaviorBase | null&gt;(jnp&lt;GDTwodBehavior | null&gt;(gameLayer!.getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer); if (JThrowable.pending !== null) return;
            gameLayer!.gdObject!.reset(); if (JThrowable.pending !== null) return;
            gameLayer!.setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) return;
            allBinaryGameLayerManager!.insert(gameLayer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.globals!.BombTextNUMGDGameLayerList!.addAllList(this.globals!.BombTextNUMGDInstanceGDGameLayerList); if (JThrowable.pending !== null) return;
        this.builder!.build(); if (JThrowable.pending !== null) return;
        this.logUtil!.putF("This layout should not be the highscore layout", this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return;
        this.globals!.highscoreSubmissionComplete = false;
        this.clear = false;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.clear = true;
        jnp&lt;GDFormInputProcessor | null&gt;(GDFormInputProcessor.getInstance()).reset(); if (JThrowable.pending !== null) return;
        this.globals!.Invader1GDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.Invader1CacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.Invader2GDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.Invader2CacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.Invader3GDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.Invader3CacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.ShipGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.ShipCacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.BackgroundGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.BackgroundCacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.BulletGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.BulletCacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.LeftGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.LeftCacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.RightGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.RightCacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.FireGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.FireCacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.ScoreTEXTGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.ScoreTEXTRectangleList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.ScoreTEXTCacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.ScoreNUMGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.ScoreNUMRectangleList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.ScoreNUMCacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.UFOGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.UFOCacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.BombGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.BombCacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.CountGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.CountRectangleList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.CountCacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.BombTextNUMGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.BombTextNUMRectangleList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.BombTextNUMCacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.BaseGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.BaseCacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.gdNodes!.clear(); if (JThrowable.pending !== null) return;
    }
    

    getGlobals(): GDSceneGlobals | null {
        return this.globals;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>/*
 *layoutName=Title
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.input.event.RawKeyEventHandler
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.form.GDFormInputProcessor
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layout.GDNodes
// import org.allbinary.game.layout.GDNodeUtil
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDObject
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.graphics.color.BasicColorSetUtil
// import org.allbinary.graphics.displayable.MyCanvas
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler
// import org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.math.RectangleCollisionUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.time.GameTickTimeDelayHelperFactory
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig

//Layout name=Title
@global export class GD1SpecialAnimation extends GDSpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimation";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1SpecialAnimation.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1SpecialAnimation.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1SpecialAnimation.jclinitDone = true;
        GD1SpecialAnimation.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1SpecialAnimation.jclinit();
        return GD1SpecialAnimation.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1SpecialAnimation.jclinit();
        GD1SpecialAnimation.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1SpecialAnimation.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    pointFactory: PointFactory | null = null;
    rectangleCollisionUtil: RectangleCollisionUtil | null = null;
    gameTickTimeDelayHelper: GameTickTimeDelayHelper | null = null;
    gdNodeStatsFactory: BaseGDNodeStats | null = null;
    stringBuilder: StringMaker | null = null;
    gdNodes: GDNodes | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    gdGlobalsSpecialAnimation: GDGlobalsSpecialAnimation | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    builder: GD1SpecialAnimationBuilder | null = null;
    touchMotionGestureFactory: TouchMotionGestureFactory | null = null;
    clear: bool = false;

    jfields_GD1SpecialAnimation(): void {
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
    this.stringBuilder = new StringMaker().jinit_StringMaker_0();
    this.gdNodes = jnp&lt;GDNodeUtil | null&gt;(GDNodeUtil.getInstance()).getOrCreateInstance(1);
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.gdGlobalsSpecialAnimation = GDGlobalsSpecialAnimation.getInstance();
    
    
    this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
    this.clear = false;
    }
    

    static getInstance2(abCanvas: MyCanvas | null, allBinaryGameLayerManager: AllBinaryGameLayerManager | null): GD1SpecialAnimation | null {
        if (JThrowable.pending !== null) return null;
        let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) return null;
        abToGBUtil!.abCanvas = abCanvas;
        abToGBUtil!.allBinaryGameLayerManager = allBinaryGameLayerManager;
        if (GD1SpecialAnimation.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1SpecialAnimation().jinit_GD1SpecialAnimation_0(); if (JThrowable.pending !== null) return null; GD1SpecialAnimation.instance = jt; }; if (JThrowable.pending !== null) return null;
        } else { if (JThrowable.pending !== null) return null;
            let myInstance: GD1SpecialAnimation | null = changetype&lt;GD1SpecialAnimation | null&gt;(GD1SpecialAnimation.instance);
            myInstance!.reinitInstances(); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1SpecialAnimation | null&gt;(GD1SpecialAnimation.instance);
    }
    

    static getInstance(): GD1SpecialAnimation | null {
        return changetype&lt;GD1SpecialAnimation | null&gt;(GD1SpecialAnimation.instance);
    }
    

    jinit_GD1SpecialAnimation_0(): GD1SpecialAnimation {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDSpecialAnimation_0();
        this.jfields_GD1SpecialAnimation();
        this.logUtil!.putF(this.commonStrings!.START, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        let scale: f32 = jnp&lt;GD1LayoutUtil | null&gt;(GD1LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) return this;
        let scaleLayout: i32 = 1;
        let scaleTouchButtons: f32 = jnp&lt;GDConfig | null&gt;(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) return this;
        this.gdNodeStatsFactory!.reset(); if (JThrowable.pending !== null) return this;
        { const jt = GD1SpecialAnimationGlobals.getInstanceOrCreate(); if (JThrowable.pending !== null) return this; this.globals = jt; }; if (JThrowable.pending !== null) return this;
        GD1GDObjectsFactory.getInstanceOrCreate(); if (JThrowable.pending !== null) return this;
        { const jt = new GD1SpecialAnimationBuilder().jinit_GD1SpecialAnimationBuilder_0(); if (JThrowable.pending !== null) return this; this.builder = jt; }; if (JThrowable.pending !== null) return this;
        this.gdNodeStatsFactory!.log(this.stringBuilder, this); if (JThrowable.pending !== null) return this;
        this.logUtil!.putF(this.commonStrings!.END, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    processMotionEvents(): void {
        if (JThrowable.pending !== null) return;
        let motionEventList: BasicArrayList | null = changetype&lt;BasicArrayList | null&gt;(JArrays.get(this.globals!.motionEventListOfList, this.globals!.processingMotionEventListIndex)); if (JThrowable.pending !== null) return;
        let motionEventSize: i32 = motionEventList!.size(); if (JThrowable.pending !== null) return;
        let motionGestureEvent: MotionGestureEvent | null = null;
        let motionGestureInput: MotionGestureInput | null = null;
        let pressedAlready: bool = false;
        for (let index: i32 = 0; index &lt; motionEventSize; index++) {
            { const jt = changetype&lt;MotionGestureEvent | null&gt;(motionEventList!.get(index)); if (JThrowable.pending !== null) return; motionGestureEvent = jt; }; if (JThrowable.pending !== null) return;
            { const jt = motionGestureEvent!.getMotionGesture(); if (JThrowable.pending !== null) return; motionGestureInput = jt; }; if (JThrowable.pending !== null) return;
            if (motionGestureInput == this.touchMotionGestureFactory!.PRESSED) {
                this.globals!.lastMotionGestureInput = motionGestureInput;
                pressedAlready = true;
            } else if (motionGestureInput == this.touchMotionGestureFactory!.RELEASED) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                this.globals!.lastMotionGestureInput = motionGestureInput;
            }
            this.globals!.lastPointGDNode!.processMotion(motionGestureEvent, this.globals!.lastMotionGestureInput); if (JThrowable.pending !== null) return;
            this.globals!.mouseButtonGDNode_22392!.processMotion(motionGestureEvent, this.globals!.lastMotionGestureInput); if (JThrowable.pending !== null) return;
            if (motionGestureInput == this.touchMotionGestureFactory!.RELEASED) {
                this.globals!.mouseButtonGDNode_22392!.processReleased_0(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; motionEventSize; index++) {
            motionEventList!.removeAt(0); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let scrollingMotionEventList: BasicArrayList | null = changetype&lt;BasicArrayList | null&gt;(JArrays.get(this.globals!.scrollingMotionEventListOfList, this.globals!.processingMotionEventListIndex)); if (JThrowable.pending !== null) return;
        { const jt = scrollingMotionEventList!.size(); if (JThrowable.pending !== null) return; motionEventSize = jt; }; if (JThrowable.pending !== null) return;
        pressedAlready = false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        for (let index: i32 = 0; index &lt; motionEventSize; index++) {
            { const jt = changetype&lt;MotionGestureEvent | null&gt;(scrollingMotionEventList!.get(index)); if (JThrowable.pending !== null) return; motionGestureEvent = jt; }; if (JThrowable.pending !== null) return;
            { const jt = motionGestureEvent!.getMotionGesture(); if (JThrowable.pending !== null) return; motionGestureInput = jt; }; if (JThrowable.pending !== null) return;
            if (motionGestureInput == this.touchMotionGestureFactory!.PRESSED) {
                this.globals!.lastMotionGestureInput = motionGestureInput;
                pressedAlready = true;
            } else if (motionGestureInput == this.touchMotionGestureFactory!.RELEASED) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                this.globals!.lastScrollingMotionGestureInput = motionGestureInput;
            }
        } if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; motionEventSize; index++) {
            scrollingMotionEventList!.removeAt(0); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    process(): void {
        if (JThrowable.pending !== null) return;
        do {
            jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).loop(); if (JThrowable.pending !== null) break;
            if (jnn(this.globals).processingMotionEventListIndex == 0) { if (JThrowable.pending !== null) break;
                jnn(this.globals).processingMotionEventListIndex = 1; if (JThrowable.pending !== null) break;
                jnn(this.globals).inUseMotionEventListIndex = 0; if (JThrowable.pending !== null) break;
            } else { if (JThrowable.pending !== null) break;
                jnn(this.globals).processingMotionEventListIndex = 0; if (JThrowable.pending !== null) break;
                jnn(this.globals).inUseMotionEventListIndex = 1; if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(this.globals).processingScrollingMotionEventListIndex == 0) { if (JThrowable.pending !== null) break;
                jnn(this.globals).processingScrollingMotionEventListIndex = 1; if (JThrowable.pending !== null) break;
                jnn(this.globals).inUseScrollingMotionEventListIndex = 0; if (JThrowable.pending !== null) break;
            } else { if (JThrowable.pending !== null) break;
                jnn(this.globals).processingScrollingMotionEventListIndex = 0; if (JThrowable.pending !== null) break;
                jnn(this.globals).inUseScrollingMotionEventListIndex = 1; if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            this.processMotionEvents(); if (JThrowable.pending !== null) break;
            jnn(this.gdNodes).process(); if (JThrowable.pending !== null) break;
            jnn(this.gdGlobalsSpecialAnimation).process_1_long(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22250)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22387)).process(); if (JThrowable.pending !== null) break;
            jnn(JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22424)).process(); if (JThrowable.pending !== null) break;
            let size: i32 = 0;
            if (jnn(jnn(this.globals).BackgroundGDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).BackgroundGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).BackgroundGDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).TitleGDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).TitleGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).TitleGDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).Instruction1GDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).Instruction1GDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).Instruction1GDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).Instruction2GDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).Instruction2GDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).Instruction2GDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (jnn(jnn(this.globals).Instruction1bGDGameLayerList).objectArray != jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                { const jt = jnn(jnn(this.globals).Instruction1bGDGameLayerList).size(); if (JThrowable.pending !== null) break; size = jt; }; if (JThrowable.pending !== null) break;
                let gameLayer: GDGameLayer | null = null;
                for (let index: i32 = 0; index &lt; size; index++) {
                    { const jt = (changetype&lt;GDGameLayer | null&gt;(jnn(jnn(this.globals).Instruction1bGDGameLayerList).get(index))); if (JThrowable.pending !== null) break; gameLayer = jt; }; if (JThrowable.pending !== null) break;
                    jnn(gameLayer).process(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                    jnn(gameLayer).animate(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            { const jo = jnn(this.gdUtil).globalsGameTickTimeDelayHelper; const jt = jnn(this.gameTickTimeDelayHelper).startTime; if (JThrowable.pending !== null) break; jnn(jo).lastStartTime = jt; }; if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let basicColorUtil: BasicColorSetUtil | null = BasicColorSetUtil.getInstance(); if (JThrowable.pending !== null) return;
        basicColorUtil!.setBasicColorP3(graphics, jnp(BasicColorFactory.getInstance()).RED, jnp(BasicColorFactory.getInstance()).RED!.intValue()); if (JThrowable.pending !== null) return;
        this.textObjectText1(x, y); if (JThrowable.pending !== null) return;
        this.textObjectText2(x, y); if (JThrowable.pending !== null) return;
        this.textObjectText4(x, y); if (JThrowable.pending !== null) return;
        this.textObjectText5(x, y); if (JThrowable.pending !== null) return;
    }
    

    textObjectText1(x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let TitleSize: i32 = this.globals!.TitleRectangleList!.size(); if (JThrowable.pending !== null) return;
        if (TitleSize != 0) {
            let TitleGDGameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(this.globals!.TitleGDGameLayerList!.get(0)); if (JThrowable.pending !== null) return;
            let TitleGDobject: Title | null = changetype&lt;Title | null&gt;(TitleGDGameLayer!.gdObject);
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            let TitleX: i32 = x + TitleGDobject!.xP;
            let TitleY: i32 = y + TitleGDobject!.yP;
            let TitleRectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(TitleX, TitleY), TitleGDobject!.Width(this.globals!.graphics), TitleGDobject!.Height(this.globals!.graphics)); if (JThrowable.pending !== null) return;
            this.globals!.TitleRectangleList!.add(TitleRectangle); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    textObjectText2(x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let Instruction2Size: i32 = this.globals!.Instruction2RectangleList!.size(); if (JThrowable.pending !== null) return;
        if (Instruction2Size != 0) {
            let Instruction2GDGameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(this.globals!.Instruction2GDGameLayerList!.get(0)); if (JThrowable.pending !== null) return;
            let Instruction2GDobject: Instruction2 | null = changetype&lt;Instruction2 | null&gt;(Instruction2GDGameLayer!.gdObject);
            let Instruction2X: i32 = x + Instruction2GDobject!.xP;
            let Instruction2Y: i32 = y + Instruction2GDobject!.yP;
            let Instruction2Rectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(Instruction2X, Instruction2Y), Instruction2GDobject!.Width(this.globals!.graphics), Instruction2GDobject!.Height(this.globals!.graphics)); if (JThrowable.pending !== null) return;
            this.globals!.Instruction2RectangleList!.add(Instruction2Rectangle); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    textObjectText4(x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let Instruction1Size: i32 = this.globals!.Instruction1RectangleList!.size(); if (JThrowable.pending !== null) return;
        if (Instruction1Size != 0) {
            let Instruction1GDGameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(this.globals!.Instruction1GDGameLayerList!.get(0)); if (JThrowable.pending !== null) return;
            let Instruction1GDobject: Instruction1 | null = changetype&lt;Instruction1 | null&gt;(Instruction1GDGameLayer!.gdObject);
            let Instruction1X: i32 = x + Instruction1GDobject!.xP;
            let Instruction1Y: i32 = y + Instruction1GDobject!.yP;
            let Instruction1Rectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(Instruction1X, Instruction1Y), Instruction1GDobject!.Width(this.globals!.graphics), Instruction1GDobject!.Height(this.globals!.graphics)); if (JThrowable.pending !== null) return;
            this.globals!.Instruction1RectangleList!.add(Instruction1Rectangle); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    textObjectText5(x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let Instruction1bSize: i32 = this.globals!.Instruction1bRectangleList!.size(); if (JThrowable.pending !== null) return;
        if (Instruction1bSize != 0) {
            let Instruction1bGDGameLayer: GDGameLayer | null = changetype&lt;GDGameLayer | null&gt;(this.globals!.Instruction1bGDGameLayerList!.get(0)); if (JThrowable.pending !== null) return;
            let Instruction1bGDobject: Instruction1b | null = changetype&lt;Instruction1b | null&gt;(Instruction1bGDGameLayer!.gdObject);
            let Instruction1bX: i32 = x + Instruction1bGDobject!.xP;
            let Instruction1bY: i32 = y + Instruction1bGDobject!.yP;
            let Instruction1bRectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.createXY(Instruction1bX, Instruction1bY), Instruction1bGDobject!.Width(this.globals!.graphics), Instruction1bGDobject!.Height(this.globals!.graphics)); if (JThrowable.pending !== null) return;
            this.globals!.Instruction1bRectangleList!.add(Instruction1bRectangle); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    open(): void {
        if (JThrowable.pending !== null) return;
        jnp(BasicMotionGesturesHandler.getInstance()).addListenerInterface(this.globals!.eventListenerInterfaceLastPoint); if (JThrowable.pending !== null) return;
        jnp(MovedMotionGesturesHandler.getInstance()).addListenerInterface(this.globals!.eventListenerInterfaceLastPoint); if (JThrowable.pending !== null) return;
        jnp(ScrolledMotionGesturesHandler.getInstance()).addListenerInterface(this.globals!.eventListenerInterfaceLastPoint); if (JThrowable.pending !== null) return;
        jnp&lt;GDFormInputProcessor | null&gt;(GDFormInputProcessor.getInstance()).open(); if (JThrowable.pending !== null) return;
    }
    

    close(): void {
        if (JThrowable.pending !== null) return;
        jnp&lt;GDFormInputProcessor | null&gt;(GDFormInputProcessor.getInstance()).close(); if (JThrowable.pending !== null) return;
        jnp(MovedMotionGesturesHandler.getInstance()).removeListener(this.globals!.eventListenerInterfaceLastPoint); if (JThrowable.pending !== null) return;
        jnp(BasicMotionGesturesHandler.getInstance()).removeListener(this.globals!.eventListenerInterfaceLastPoint); if (JThrowable.pending !== null) return;
        jnp(ScrolledMotionGesturesHandler.getInstance()).removeListener(this.globals!.eventListenerInterfaceLastPoint); if (JThrowable.pending !== null) return;
        let motionEventListOfList: StaticArray&lt;BasicArrayList | null&gt; | null = this.globals!.motionEventListOfList;
        let size: i32 = motionEventListOfList!.length;
        for (let index: i32 = 0; index &lt; size; index++) {
            let motionEventList: BasicArrayList | null = JArrays.get(motionEventListOfList, index); if (JThrowable.pending !== null) return;
            motionEventList!.clear(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.globals!.lastMotionGestureInput = this.touchMotionGestureFactory!.NO_MOTION;
    }
    

    reinitInstances(): void {
        if (JThrowable.pending !== null) return;
        if (!this.clear) {
            return;
        }
        this.globals!.reset(); if (JThrowable.pending !== null) return;
        let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) return;
        let allBinaryGameLayerManager: AllBinaryGameLayerManager | null = abToGBUtil!.allBinaryGameLayerManager;
        let size: i32 = 0;
        let gameLayer: GDGameLayer | null = null;
        { const jt = this.globals!.BackgroundGDInstanceGDGameLayerList!.size(); if (JThrowable.pending !== null) return; size = jt; }; if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; size; index++) {
            { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.BackgroundGDInstanceGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return; gameLayer = jt; }; if (JThrowable.pending !== null) return;
            jnp&lt;GDAnimationBehaviorBase | null&gt;(jnp&lt;GDTwodBehavior | null&gt;(gameLayer!.getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer); if (JThrowable.pending !== null) return;
            gameLayer!.gdObject!.reset(); if (JThrowable.pending !== null) return;
            gameLayer!.setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) return;
            allBinaryGameLayerManager!.insert(gameLayer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.globals!.BackgroundGDGameLayerList!.addAllList(this.globals!.BackgroundGDInstanceGDGameLayerList); if (JThrowable.pending !== null) return;
        { const jt = this.globals!.TitleGDInstanceGDGameLayerList!.size(); if (JThrowable.pending !== null) return; size = jt; }; if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; size; index++) {
            { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.TitleGDInstanceGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return; gameLayer = jt; }; if (JThrowable.pending !== null) return;
            jnp&lt;GDAnimationBehaviorBase | null&gt;(jnp&lt;GDTwodBehavior | null&gt;(gameLayer!.getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer); if (JThrowable.pending !== null) return;
            gameLayer!.gdObject!.reset(); if (JThrowable.pending !== null) return;
            gameLayer!.setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) return;
            allBinaryGameLayerManager!.insert(gameLayer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.globals!.TitleGDGameLayerList!.addAllList(this.globals!.TitleGDInstanceGDGameLayerList); if (JThrowable.pending !== null) return;
        { const jt = this.globals!.Instruction1GDInstanceGDGameLayerList!.size(); if (JThrowable.pending !== null) return; size = jt; }; if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; size; index++) {
            { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.Instruction1GDInstanceGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return; gameLayer = jt; }; if (JThrowable.pending !== null) return;
            jnp&lt;GDAnimationBehaviorBase | null&gt;(jnp&lt;GDTwodBehavior | null&gt;(gameLayer!.getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer); if (JThrowable.pending !== null) return;
            gameLayer!.gdObject!.reset(); if (JThrowable.pending !== null) return;
            gameLayer!.setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) return;
            allBinaryGameLayerManager!.insert(gameLayer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.globals!.Instruction1GDGameLayerList!.addAllList(this.globals!.Instruction1GDInstanceGDGameLayerList); if (JThrowable.pending !== null) return;
        { const jt = this.globals!.Instruction2GDInstanceGDGameLayerList!.size(); if (JThrowable.pending !== null) return; size = jt; }; if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; size; index++) {
            { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.Instruction2GDInstanceGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return; gameLayer = jt; }; if (JThrowable.pending !== null) return;
            jnp&lt;GDAnimationBehaviorBase | null&gt;(jnp&lt;GDTwodBehavior | null&gt;(gameLayer!.getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer); if (JThrowable.pending !== null) return;
            gameLayer!.gdObject!.reset(); if (JThrowable.pending !== null) return;
            gameLayer!.setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) return;
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>            allBinaryGameLayerManager!.insert(gameLayer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.globals!.Instruction2GDGameLayerList!.addAllList(this.globals!.Instruction2GDInstanceGDGameLayerList); if (JThrowable.pending !== null) return;
        { const jt = this.globals!.Instruction1bGDInstanceGDGameLayerList!.size(); if (JThrowable.pending !== null) return; size = jt; }; if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index &lt; size; index++) {
            { const jt = changetype&lt;GDGameLayer | null&gt;(this.globals!.Instruction1bGDInstanceGDGameLayerList!.get(index)); if (JThrowable.pending !== null) return; gameLayer = jt; }; if (JThrowable.pending !== null) return;
            jnp&lt;GDAnimationBehaviorBase | null&gt;(jnp&lt;GDTwodBehavior | null&gt;(gameLayer!.getDimensionalBehavior()).getAnimationBehavior()).add(gameLayer); if (JThrowable.pending !== null) return;
            gameLayer!.gdObject!.reset(); if (JThrowable.pending !== null) return;
            gameLayer!.setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) return;
            allBinaryGameLayerManager!.insert(gameLayer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.globals!.Instruction1bGDGameLayerList!.addAllList(this.globals!.Instruction1bGDInstanceGDGameLayerList); if (JThrowable.pending !== null) return;
        this.builder!.build(); if (JThrowable.pending !== null) return;
        this.logUtil!.putF("This layout should not be the highscore layout", this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return;
        this.globals!.highscoreSubmissionComplete = false;
        this.clear = false;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.clear = true;
        jnp&lt;GDFormInputProcessor | null&gt;(GDFormInputProcessor.getInstance()).reset(); if (JThrowable.pending !== null) return;
        this.globals!.BackgroundGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.BackgroundCacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.TitleGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.TitleRectangleList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.TitleCacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.Instruction1GDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.Instruction1RectangleList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.Instruction1CacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.Instruction2GDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.Instruction2RectangleList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.Instruction2CacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.Instruction1bGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.Instruction1bRectangleList!.clear(); if (JThrowable.pending !== null) return;
        this.globals!.Instruction1bCacheGDGameLayerList!.clear(); if (JThrowable.pending !== null) return;
        this.gdNodes!.clear(); if (JThrowable.pending !== null) return;
    }
    

    getGlobals(): GDSceneGlobals | null {
        return this.globals;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
