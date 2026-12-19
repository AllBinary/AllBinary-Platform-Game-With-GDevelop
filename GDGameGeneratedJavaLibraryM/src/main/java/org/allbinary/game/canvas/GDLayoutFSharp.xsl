<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *layoutName=Phase1
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation =
    inherit GDSpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable rectangleCollisionUtil : RectangleCollisionUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameTickTimeDelayHelper : GameTickTimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable gdNodeStatsFactory : </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDNodeStats
    [&lt;DefaultValue(false)&gt;] val mutable stringBuilder : StringMaker
    [&lt;DefaultValue(false)&gt;] val mutable gdNodes : GDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdGlobalsSpecialAnimation : GDGlobalsSpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable builder : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
    [&lt;DefaultValue(false)&gt;] val mutable touchMotionGestureFactory : TouchMotionGestureFactory
    [&lt;DefaultValue(false)&gt;] val mutable clear : bool
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.jcell_instance) and set (jvalue: obj) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation() : unit =
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.pointFactory &lt;- PointFactory.getInstance()
        this.rectangleCollisionUtil &lt;- RectangleCollisionUtil.getInstance()
        this.gameTickTimeDelayHelper &lt;- GameTickTimeDelayHelperFactory.getInstance()
        this.gdNodeStatsFactory &lt;- GDNodeStatsFactory.getInstance()
        this.stringBuilder &lt;- (new StringMaker())
        this.gdNodes &lt;- GDNodeUtil.getInstance().getOrCreateInstance(0)
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.gdGlobalsSpecialAnimation &lt;- GDGlobalsSpecialAnimation.getInstance()
        this.touchMotionGestureFactory &lt;- TouchMotionGestureFactory.getInstance()
        this.clear &lt;- false
        ()
    
    static member getInstance(abCanvas: MyCanvas, allBinaryGameLayerManager: AllBinaryGameLayerManager) : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation =
        let mutable abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance()
        abToGBUtil.abCanvas &lt;- abCanvas
        abToGBUtil.allBinaryGameLayerManager &lt;- allBinaryGameLayerManager
        if (JR.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation())
        else
            let mutable myInstance : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)
            myInstance.reinitInstances()
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation =
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)
    
    new () as this =
        { inherit GDSpecialAnimation() }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
            this.jctor1()
    member this.jctor1() : unit =
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        let mutable scale : float32 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        let mutable scaleLayout : int = 1
        let mutable scaleTouchButtons : float32 = 1.0f
        this.gdNodeStatsFactory.reset()
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstanceOrCreate()
        ignore (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstanceOrCreate())
        this.builder &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder())
        this.gdNodeStatsFactory.log(this.stringBuilder, this)
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        ()
    
    member this.processMotionEvents() : unit =
        let mutable jflow = 0
        let mutable motionEventList : BasicArrayList = (box (this.globals.motionEventListOfList.[this.globals.processingMotionEventListIndex]) :?&gt; BasicArrayList)
        let mutable motionEventSize : int = motionEventList.size()
        let mutable motionGestureEvent : MotionGestureEvent = null
        let mutable motionGestureInput : MotionGestureInput = null
        let mutable pressedAlready : bool = false
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; motionEventSize) do
            motionGestureEvent &lt;- (box (motionEventList.get(index)) :?&gt; MotionGestureEvent)
            motionGestureInput &lt;- motionGestureEvent.getMotionGesture()
            if (JR.same(motionGestureInput, this.touchMotionGestureFactory.PRESSED)) then
                this.globals.lastMotionGestureInput &lt;- motionGestureInput
                pressedAlready &lt;- true
            elif (JR.same(motionGestureInput, this.touchMotionGestureFactory.RELEASED)) then
                if pressedAlready then
                    motionEventSize &lt;- index
                    jflow &lt;- 100001
                if jflow = 0 then
                    this.globals.lastMotionGestureInput &lt;- motionGestureInput
            if jflow = 0 then
                ignore (this.globals.lastPointGDNode.processMotion(motionGestureEvent, this.globals.lastMotionGestureInput))
                ignore (this.globals.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>.processMotion(motionGestureEvent, this.globals.lastMotionGestureInput))
                if (JR.same(motionGestureInput, this.touchMotionGestureFactory.RELEASED)) then
                    ignore (this.globals.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>.processReleased())
            if jflow = 200001 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100001 then jflow &lt;- 0
        if jflow = 0 then
            let mutable index : int = 0
            while index &lt; motionEventSize do
                ignore (motionEventList.removeAt(0))
                index &lt;- index + 1
            let mutable scrollingMotionEventList : BasicArrayList = (box (this.globals.scrollingMotionEventListOfList.[this.globals.processingMotionEventListIndex]) :?&gt; BasicArrayList)
            motionEventSize &lt;- scrollingMotionEventList.size()
            pressedAlready &lt;- false
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; motionEventSize) do
                motionGestureEvent &lt;- (box (scrollingMotionEventList.get(index)) :?&gt; MotionGestureEvent)
                motionGestureInput &lt;- motionGestureEvent.getMotionGesture()
                if (JR.same(motionGestureInput, this.touchMotionGestureFactory.PRESSED)) then
                    this.globals.lastMotionGestureInput &lt;- motionGestureInput
                    pressedAlready &lt;- true
                elif (JR.same(motionGestureInput, this.touchMotionGestureFactory.RELEASED)) then
                    if pressedAlready then
                        motionEventSize &lt;- index
                        jflow &lt;- 100003
                    if jflow = 0 then
                        this.globals.lastScrollingMotionGestureInput &lt;- motionGestureInput
                if jflow = 200003 then jflow &lt;- 0
                if jflow = 0 then index &lt;- index + 1
            if jflow = 100003 then jflow &lt;- 0
            if jflow = 0 then
                let mutable index : int = 0
                while index &lt; motionEventSize do
                    ignore (scrollingMotionEventList.removeAt(0))
                    index &lt;- index + 1
    
    override this.process_() : unit =
        try
            this.gdUtil.globalsGameTickTimeDelayHelper.loop()
            if this.globals.processingMotionEventListIndex = 0 then
                this.globals.processingMotionEventListIndex &lt;- 1
                this.globals.inUseMotionEventListIndex &lt;- 0
            else
                this.globals.processingMotionEventListIndex &lt;- 0
                this.globals.inUseMotionEventListIndex &lt;- 1
            if this.globals.processingScrollingMotionEventListIndex = 0 then
                this.globals.processingScrollingMotionEventListIndex &lt;- 1
                this.globals.inUseScrollingMotionEventListIndex &lt;- 0
            else
                this.globals.processingScrollingMotionEventListIndex &lt;- 0
                this.globals.inUseScrollingMotionEventListIndex &lt;- 1
            this.processMotionEvents()
            ignore (this.gdNodes.process_())
            this.gdGlobalsSpecialAnimation.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[3]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[201]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[203]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[213]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[224]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[361]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[371]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[381]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[391]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[401]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[411]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[412]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[463]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[464]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[472]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[480]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[497]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[498]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[521]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[540]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[555]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[565]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[566]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[580]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[599]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[600]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[613]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[627]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[650]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[651]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[661]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[662]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[667]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[669]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[677]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[678]),2)) - 65536"/><xsl:text>].process_())
            let mutable size : int = 0
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                let mutable removeList : BasicArrayList = (new BasicArrayListD())
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList.size()
                let mutable index : int = 0
                while index &lt; size do
                    if this.globals.destroyOutsideBehavior.process_(this.globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList, index, this.globals.graphics) then
                        ignore (removeList.add(this.globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList.get(index)))
                    index &lt;- index + 1
                let mutable gdGameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; removeList.size() do
                    gdGameLayer &lt;- (box (removeList.get(index)) :?&gt; GDGameLayer)
                    gdGameLayer.setDestroyed(true)
                    index &lt;- index + 1
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                let mutable removeList : BasicArrayList = (new BasicArrayListD())
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList.size()
                let mutable index : int = 0
                while index &lt; size do
                    if this.globals.destroyOutsideBehavior.process_(this.globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList, index, this.globals.graphics) then
                        ignore (removeList.add(this.globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList.get(index)))
                    index &lt;- index + 1
                let mutable gdGameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; removeList.size() do
                    gdGameLayer &lt;- (box (removeList.get(index)) :?&gt; GDGameLayer)
                    gdGameLayer.setDestroyed(true)
                    index &lt;- index + 1
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            this.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime &lt;- this.gameTickTimeDelayHelper.startTime
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
    
    abstract paint : graphics: Graphics * x: int * y: int -&gt; unit
    default this.paint(graphics: Graphics, x: int, y: int) : unit =
        let mutable basicColorUtil : BasicColorSetUtil = BasicColorSetUtil.getInstance()
        basicColorUtil.setBasicColorP3(graphics, BasicColorFactory.getInstance().RED, BasicColorFactory.getInstance().RED.intValue())
        this.textObjectText5(x, y)
        this.textObjectText6(x, y)
        this.textObjectText7(x, y)
        this.textObjectText8(x, y)
        ()
    
    member this.textObjectText5(x: int, y: int) : unit =
        let mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>Size : int = this.globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList.size()
        if </xsl:text><xsl:value-of select="$name14"/><xsl:text>Size &lt;&gt; 0 then
            let mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayer : GDGameLayer = (box (this.globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.get(0)) :?&gt; GDGameLayer)
            let mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject : </xsl:text><xsl:value-of select="$name14"/><xsl:text> = (box (</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayer.gdObject) :?&gt; </xsl:text><xsl:value-of select="$name14"/><xsl:text>)
            let mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>X : int = x + </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject.xP
            let mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>Y : int = y + </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject.yP
            let mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle : Rectangle = (new Rectangle(this.pointFactory.createXY(</xsl:text><xsl:value-of select="$name14"/><xsl:text>X, </xsl:text><xsl:value-of select="$name14"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject.Width(this.globals.graphics), </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject.Height(this.globals.graphics)))
            ignore (this.globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle))
    
    member this.textObjectText6(x: int, y: int) : unit =
        let mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>Size : int = this.globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList.size()
        if </xsl:text><xsl:value-of select="$name11"/><xsl:text>Size &lt;&gt; 0 then
            let mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayer : GDGameLayer = (box (this.globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.get(0)) :?&gt; GDGameLayer)
            let mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject : </xsl:text><xsl:value-of select="$name11"/><xsl:text> = (box (</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayer.gdObject) :?&gt; </xsl:text><xsl:value-of select="$name11"/><xsl:text>)
            let mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>X : int = x + </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject.xP
            let mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>Y : int = y + </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject.yP
            let mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle : Rectangle = (new Rectangle(this.pointFactory.createXY(</xsl:text><xsl:value-of select="$name11"/><xsl:text>X, </xsl:text><xsl:value-of select="$name11"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject.Width(this.globals.graphics), </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject.Height(this.globals.graphics)))
            ignore (this.globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle))
    
    member this.textObjectText7(x: int, y: int) : unit =
        let mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>Size : int = this.globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList.size()
        if </xsl:text><xsl:value-of select="$name10"/><xsl:text>Size &lt;&gt; 0 then
            let mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayer : GDGameLayer = (box (this.globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.get(0)) :?&gt; GDGameLayer)
            let mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject : </xsl:text><xsl:value-of select="$name10"/><xsl:text> = (box (</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayer.gdObject) :?&gt; </xsl:text><xsl:value-of select="$name10"/><xsl:text>)
            let mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>X : int = x + </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject.xP
            let mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>Y : int = y + </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject.yP
            let mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle : Rectangle = (new Rectangle(this.pointFactory.createXY(</xsl:text><xsl:value-of select="$name10"/><xsl:text>X, </xsl:text><xsl:value-of select="$name10"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject.Width(this.globals.graphics), </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject.Height(this.globals.graphics)))
            ignore (this.globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle))
    
    member this.textObjectText8(x: int, y: int) : unit =
        let mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>Size : int = this.globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList.size()
        if </xsl:text><xsl:value-of select="$name15"/><xsl:text>Size &lt;&gt; 0 then
            let mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayer : GDGameLayer = (box (this.globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList.get(0)) :?&gt; GDGameLayer)
            let mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject : </xsl:text><xsl:value-of select="$name15"/><xsl:text> = (box (</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayer.gdObject) :?&gt; </xsl:text><xsl:value-of select="$name15"/><xsl:text>)
            let mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>X : int = x + </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject.xP
            let mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>Y : int = y + </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject.yP
            let mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle : Rectangle = (new Rectangle(this.pointFactory.createXY(</xsl:text><xsl:value-of select="$name15"/><xsl:text>X, </xsl:text><xsl:value-of select="$name15"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject.Width(this.globals.graphics), </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject.Height(this.globals.graphics)))
            ignore (this.globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle))
    
    override this.open_() : unit =
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint)
        MovedMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint)
        GDFormInputProcessor.getInstance().open_()
        ()
    
    override this.close() : unit =
        GDFormInputProcessor.getInstance().close()
        MovedMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint)
        BasicMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint)
        let mutable motionEventListOfList : BasicArrayList[] = this.globals.motionEventListOfList
        let mutable size : int = motionEventListOfList.Length
        let mutable index : int = 0
        while index &lt; size do
            let mutable motionEventList : BasicArrayList = motionEventListOfList.[index]
            motionEventList.clear()
            index &lt;- index + 1
        this.globals.lastMotionGestureInput &lt;- this.touchMotionGestureFactory.NO_MOTION
    
    abstract reinitInstances : unit -&gt; unit
    default this.reinitInstances() : unit =
        let mutable jflow = 0
        if not (this.clear) then
            jflow &lt;- 1
        if jflow = 0 then
            this.globals.reset()
            let mutable abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance()
            let mutable allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            let mutable size : int = 0
            let mutable gameLayer : GDGameLayer = null
            size &lt;- this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList.size()
            let mutable index : int = 0
            while index &lt; size do
                gameLayer &lt;- (box (this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList.get(index)) :?&gt; GDGameLayer)
                ignore (gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer))
                gameLayer.gdObject.reset()
                gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                allBinaryGameLayerManager.insert(gameLayer)
                index &lt;- index + 1
            ignore (this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.addAllList(this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList))
            size &lt;- this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList.size()
            let mutable index : int = 0
            while index &lt; size do
                gameLayer &lt;- (box (this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList.get(index)) :?&gt; GDGameLayer)
                ignore (gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer))
                gameLayer.gdObject.reset()
                gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                allBinaryGameLayerManager.insert(gameLayer)
                index &lt;- index + 1
            ignore (this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.addAllList(this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList))
            size &lt;- this.globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList.size()
            let mutable index : int = 0
            while index &lt; size do
                gameLayer &lt;- (box (this.globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList.get(index)) :?&gt; GDGameLayer)
                ignore (gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer))
                gameLayer.gdObject.reset()
                gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                allBinaryGameLayerManager.insert(gameLayer)
                index &lt;- index + 1
            ignore (this.globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList.addAllList(this.globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList))
            size &lt;- this.globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList.size()
            let mutable index : int = 0
            while index &lt; size do
                gameLayer &lt;- (box (this.globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList.get(index)) :?&gt; GDGameLayer)
                ignore (gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer))
                gameLayer.gdObject.reset()
                gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                allBinaryGameLayerManager.insert(gameLayer)
                index &lt;- index + 1
            ignore (this.globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList.addAllList(this.globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList))
            size &lt;- this.globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList.size()
            let mutable index : int = 0
            while index &lt; size do
                gameLayer &lt;- (box (this.globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList.get(index)) :?&gt; GDGameLayer)
                ignore (gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer))
                gameLayer.gdObject.reset()
                gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                allBinaryGameLayerManager.insert(gameLayer)
                index &lt;- index + 1
            ignore (this.globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.addAllList(this.globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList))
            size &lt;- this.globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList.size()
            let mutable index : int = 0
            while index &lt; size do
                gameLayer &lt;- (box (this.globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList.get(index)) :?&gt; GDGameLayer)
                ignore (gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer))
                gameLayer.gdObject.reset()
                gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                allBinaryGameLayerManager.insert(gameLayer)
                index &lt;- index + 1
            ignore (this.globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.addAllList(this.globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList))
            size &lt;- this.globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList.size()
            let mutable index : int = 0
            while index &lt; size do
                gameLayer &lt;- (box (this.globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList.get(index)) :?&gt; GDGameLayer)
                ignore (gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer))
                gameLayer.gdObject.reset()
                gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                allBinaryGameLayerManager.insert(gameLayer)
                index &lt;- index + 1
            ignore (this.globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.addAllList(this.globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList))
            size &lt;- this.globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList.size()
            let mutable index : int = 0
            while index &lt; size do
                gameLayer &lt;- (box (this.globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList.get(index)) :?&gt; GDGameLayer)
                ignore (gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer))
                gameLayer.gdObject.reset()
                gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                allBinaryGameLayerManager.insert(gameLayer)
                index &lt;- index + 1
            ignore (this.globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.addAllList(this.globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList))
            size &lt;- this.globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList.size()
            let mutable index : int = 0
            while index &lt; size do
                gameLayer &lt;- (box (this.globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList.get(index)) :?&gt; GDGameLayer)
                ignore (gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer))
                gameLayer.gdObject.reset()
                gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                allBinaryGameLayerManager.insert(gameLayer)
                index &lt;- index + 1
            ignore (this.globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList.addAllList(this.globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList))
            this.builder.build()
            this.logUtil.putF("This layout should not be the highscore layout", this, this.commonStrings.PROCESS)
            this.globals.highscoreSubmissionComplete &lt;- false
            this.clear &lt;- false
    
    override this.reset() : unit =
        this.clear &lt;- true
        GDFormInputProcessor.getInstance().reset()
        this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList.clear()
        this.gdNodes.clear()
        ()
    
    override this.getGlobals() : GDSceneGlobals =
        this.globals


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *layoutName=</xsl:text><xsl:value-of select="$name2"/><xsl:text>
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation =
    inherit GDSpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable rectangleCollisionUtil : RectangleCollisionUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameTickTimeDelayHelper : GameTickTimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable gdNodeStatsFactory : BaseGDNodeStats
    [&lt;DefaultValue(false)&gt;] val mutable stringBuilder : StringMaker
    [&lt;DefaultValue(false)&gt;] val mutable gdNodes : GDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdGlobalsSpecialAnimation : GDGlobalsSpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable builder : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
    [&lt;DefaultValue(false)&gt;] val mutable touchMotionGestureFactory : TouchMotionGestureFactory
    [&lt;DefaultValue(false)&gt;] val mutable clear : bool
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.jcell_instance) and set (jvalue: obj) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation() : unit =
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.pointFactory &lt;- PointFactory.getInstance()
        this.rectangleCollisionUtil &lt;- RectangleCollisionUtil.getInstance()
        this.gameTickTimeDelayHelper &lt;- GameTickTimeDelayHelperFactory.getInstance()
        this.gdNodeStatsFactory &lt;- GDNodeStatsFactory.getInstance()
        this.stringBuilder &lt;- (new StringMaker())
        this.gdNodes &lt;- GDNodeUtil.getInstance().getOrCreateInstance(1)
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.gdGlobalsSpecialAnimation &lt;- GDGlobalsSpecialAnimation.getInstance()
        this.touchMotionGestureFactory &lt;- TouchMotionGestureFactory.getInstance()
        this.clear &lt;- false
        ()
    
    static member getInstance(abCanvas: MyCanvas, allBinaryGameLayerManager: AllBinaryGameLayerManager) : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation =
        let mutable abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance()
        abToGBUtil.abCanvas &lt;- abCanvas
        abToGBUtil.allBinaryGameLayerManager &lt;- allBinaryGameLayerManager
        if (JR.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation())
        else
            let mutable myInstance : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)
            myInstance.reinitInstances()
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation =
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)
    
    new () as this =
        { inherit GDSpecialAnimation() }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
            this.jctor1()
    member this.jctor1() : unit =
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        let mutable scale : float32 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        let mutable scaleLayout : int = 1
        let mutable scaleTouchButtons : float32 = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f)
        this.gdNodeStatsFactory.reset()
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstanceOrCreate()
        ignore (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstanceOrCreate())
        this.builder &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder())
        this.gdNodeStatsFactory.log(this.stringBuilder, this)
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        ()
    
    member this.processMotionEvents() : unit =
        let mutable jflow = 0
        let mutable motionEventList : BasicArrayList = (box (this.globals.motionEventListOfList.[this.globals.processingMotionEventListIndex]) :?&gt; BasicArrayList)
        let mutable motionEventSize : int = motionEventList.size()
        let mutable motionGestureEvent : MotionGestureEvent = null
        let mutable motionGestureInput : MotionGestureInput = null
        let mutable pressedAlready : bool = false
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; motionEventSize) do
            motionGestureEvent &lt;- (box (motionEventList.get(index)) :?&gt; MotionGestureEvent)
            motionGestureInput &lt;- motionGestureEvent.getMotionGesture()
            if (JR.same(motionGestureInput, this.touchMotionGestureFactory.PRESSED)) then
                this.globals.lastMotionGestureInput &lt;- motionGestureInput
                pressedAlready &lt;- true
            elif (JR.same(motionGestureInput, this.touchMotionGestureFactory.RELEASED)) then
                if pressedAlready then
                    motionEventSize &lt;- index
                    jflow &lt;- 100001
                if jflow = 0 then
                    this.globals.lastMotionGestureInput &lt;- motionGestureInput
            if jflow = 0 then
                ignore (this.globals.lastPointGDNode.processMotion(motionGestureEvent, this.globals.lastMotionGestureInput))
                ignore (this.globals.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>.processMotion(motionGestureEvent, this.globals.lastMotionGestureInput))
                if (JR.same(motionGestureInput, this.touchMotionGestureFactory.RELEASED)) then
                    ignore (this.globals.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>.processReleased())
            if jflow = 200001 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100001 then jflow &lt;- 0
        if jflow = 0 then
            let mutable index : int = 0
            while index &lt; motionEventSize do
                ignore (motionEventList.removeAt(0))
                index &lt;- index + 1
            let mutable scrollingMotionEventList : BasicArrayList = (box (this.globals.scrollingMotionEventListOfList.[this.globals.processingMotionEventListIndex]) :?&gt; BasicArrayList)
            motionEventSize &lt;- scrollingMotionEventList.size()
            pressedAlready &lt;- false
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; motionEventSize) do
                motionGestureEvent &lt;- (box (scrollingMotionEventList.get(index)) :?&gt; MotionGestureEvent)
                motionGestureInput &lt;- motionGestureEvent.getMotionGesture()
                if (JR.same(motionGestureInput, this.touchMotionGestureFactory.PRESSED)) then
                    this.globals.lastMotionGestureInput &lt;- motionGestureInput
                    pressedAlready &lt;- true
                elif (JR.same(motionGestureInput, this.touchMotionGestureFactory.RELEASED)) then
                    if pressedAlready then
                        motionEventSize &lt;- index
                        jflow &lt;- 100003
                    if jflow = 0 then
                        this.globals.lastScrollingMotionGestureInput &lt;- motionGestureInput
                if jflow = 200003 then jflow &lt;- 0
                if jflow = 0 then index &lt;- index + 1
            if jflow = 100003 then jflow &lt;- 0
            if jflow = 0 then
                let mutable index : int = 0
                while index &lt; motionEventSize do
                    ignore (scrollingMotionEventList.removeAt(0))
                    index &lt;- index + 1
    
    override this.process_() : unit =
        try
            this.gdUtil.globalsGameTickTimeDelayHelper.loop()
            if this.globals.processingMotionEventListIndex = 0 then
                this.globals.processingMotionEventListIndex &lt;- 1
                this.globals.inUseMotionEventListIndex &lt;- 0
            else
                this.globals.processingMotionEventListIndex &lt;- 0
                this.globals.inUseMotionEventListIndex &lt;- 1
            if this.globals.processingScrollingMotionEventListIndex = 0 then
                this.globals.processingScrollingMotionEventListIndex &lt;- 1
                this.globals.inUseScrollingMotionEventListIndex &lt;- 0
            else
                this.globals.processingScrollingMotionEventListIndex &lt;- 0
                this.globals.inUseScrollingMotionEventListIndex &lt;- 1
            this.processMotionEvents()
            ignore (this.gdNodes.process_())
            this.gdGlobalsSpecialAnimation.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[710]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[716]),2)) - 65536"/><xsl:text>].process_())
            let mutable size : int = 0
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            if not (JR.same(this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                size &lt;- this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.size()
                let mutable gameLayer : GDGameLayer = null
                let mutable index : int = 0
                while index &lt; size do
                    gameLayer &lt;- ((box (this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.get(index)) :?&gt; GDGameLayer))
                    gameLayer.process_(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index &lt;- index + 1
            this.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime &lt;- this.gameTickTimeDelayHelper.startTime
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
    
    abstract paint : graphics: Graphics * x: int * y: int -&gt; unit
    default this.paint(graphics: Graphics, x: int, y: int) : unit =
        let mutable basicColorUtil : BasicColorSetUtil = BasicColorSetUtil.getInstance()
        basicColorUtil.setBasicColorP3(graphics, BasicColorFactory.getInstance().RED, BasicColorFactory.getInstance().RED.intValue())
        this.textObjectText1(x, y)
        this.textObjectText2(x, y)
        this.textObjectText4(x, y)
        this.textObjectText5(x, y)
        ()
    
    member this.textObjectText1(x: int, y: int) : unit =
        let mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>Size : int = this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList.size()
        if </xsl:text><xsl:value-of select="$name2"/><xsl:text>Size &lt;&gt; 0 then
            let mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayer : GDGameLayer = (box (this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.get(0)) :?&gt; GDGameLayer)
            let mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject : </xsl:text><xsl:value-of select="$name2"/><xsl:text> = (box (</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayer.gdObject) :?&gt; </xsl:text><xsl:value-of select="$name2"/><xsl:text>)
            let mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>X : int = x + </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject.xP
            let mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>Y : int = y + </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject.yP
            let mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle : Rectangle = (new Rectangle(this.pointFactory.createXY(</xsl:text><xsl:value-of select="$name2"/><xsl:text>X, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject.Width(this.globals.graphics), </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject.Height(this.globals.graphics)))
            ignore (this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle))
    
    member this.textObjectText2(x: int, y: int) : unit =
        let mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>Size : int = this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList.size()
        if </xsl:text><xsl:value-of select="$name4"/><xsl:text>Size &lt;&gt; 0 then
            let mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayer : GDGameLayer = (box (this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.get(0)) :?&gt; GDGameLayer)
            let mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject : </xsl:text><xsl:value-of select="$name4"/><xsl:text> = (box (</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayer.gdObject) :?&gt; </xsl:text><xsl:value-of select="$name4"/><xsl:text>)
            let mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>X : int = x + </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject.xP
            let mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>Y : int = y + </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject.yP
            let mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle : Rectangle = (new Rectangle(this.pointFactory.createXY(</xsl:text><xsl:value-of select="$name4"/><xsl:text>X, </xsl:text><xsl:value-of select="$name4"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject.Width(this.globals.graphics), </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject.Height(this.globals.graphics)))
            ignore (this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle))
    
    member this.textObjectText4(x: int, y: int) : unit =
        let mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>Size : int = this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList.size()
        if </xsl:text><xsl:value-of select="$name3"/><xsl:text>Size &lt;&gt; 0 then
            let mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayer : GDGameLayer = (box (this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.get(0)) :?&gt; GDGameLayer)
            let mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject : </xsl:text><xsl:value-of select="$name3"/><xsl:text> = (box (</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayer.gdObject) :?&gt; </xsl:text><xsl:value-of select="$name3"/><xsl:text>)
            let mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>X : int = x + </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject.xP
            let mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>Y : int = y + </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject.yP
            let mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle : Rectangle = (new Rectangle(this.pointFactory.createXY(</xsl:text><xsl:value-of select="$name3"/><xsl:text>X, </xsl:text><xsl:value-of select="$name3"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject.Width(this.globals.graphics), </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject.Height(this.globals.graphics)))
            ignore (this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle))
    
    member this.textObjectText5(x: int, y: int) : unit =
        let mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>Size : int = this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList.size()
        if </xsl:text><xsl:value-of select="$name5"/><xsl:text>Size &lt;&gt; 0 then
            let mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayer : GDGameLayer = (box (this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.get(0)) :?&gt; GDGameLayer)
            let mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject : </xsl:text><xsl:value-of select="$name5"/><xsl:text> = (box (</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayer.gdObject) :?&gt; </xsl:text><xsl:value-of select="$name5"/><xsl:text>)
            let mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>X : int = x + </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject.xP
            let mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>Y : int = y + </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject.yP
            let mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle : Rectangle = (new Rectangle(this.pointFactory.createXY(</xsl:text><xsl:value-of select="$name5"/><xsl:text>X, </xsl:text><xsl:value-of select="$name5"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject.Width(this.globals.graphics), </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject.Height(this.globals.graphics)))
            ignore (this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle))
    
    override this.open_() : unit =
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint)
        MovedMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint)
        GDFormInputProcessor.getInstance().open_()
        ()
    
    override this.close() : unit =
        GDFormInputProcessor.getInstance().close()
        MovedMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint)
        BasicMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint)
        let mutable motionEventListOfList : BasicArrayList[] = this.globals.motionEventListOfList
        let mutable size : int = motionEventListOfList.Length
        let mutable index : int = 0
        while index &lt; size do
            let mutable motionEventList : BasicArrayList = motionEventListOfList.[index]
            motionEventList.clear()
            index &lt;- index + 1
        this.globals.lastMotionGestureInput &lt;- this.touchMotionGestureFactory.NO_MOTION
    
    abstract reinitInstances : unit -&gt; unit
    default this.reinitInstances() : unit =
        let mutable jflow = 0
        if not (this.clear) then
            jflow &lt;- 1
        if jflow = 0 then
            this.globals.reset()
            let mutable abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance()
            let mutable allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            let mutable size : int = 0
            let mutable gameLayer : GDGameLayer = null
            size &lt;- this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList.size()
            let mutable index : int = 0
            while index &lt; size do
                gameLayer &lt;- (box (this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList.get(index)) :?&gt; GDGameLayer)
                ignore (gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer))
                gameLayer.gdObject.reset()
                gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                allBinaryGameLayerManager.insert(gameLayer)
                index &lt;- index + 1
            ignore (this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.addAllList(this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList))
            size &lt;- this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList.size()
            let mutable index : int = 0
            while index &lt; size do
                gameLayer &lt;- (box (this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList.get(index)) :?&gt; GDGameLayer)
                ignore (gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer))
                gameLayer.gdObject.reset()
                gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                allBinaryGameLayerManager.insert(gameLayer)
                index &lt;- index + 1
            ignore (this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.addAllList(this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList))
            size &lt;- this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList.size()
            let mutable index : int = 0
            while index &lt; size do
                gameLayer &lt;- (box (this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList.get(index)) :?&gt; GDGameLayer)
                ignore (gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer))
                gameLayer.gdObject.reset()
                gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                allBinaryGameLayerManager.insert(gameLayer)
                index &lt;- index + 1
            ignore (this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.addAllList(this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList))
            size &lt;- this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList.size()
            let mutable index : int = 0
            while index &lt; size do
                gameLayer &lt;- (box (this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList.get(index)) :?&gt; GDGameLayer)
                ignore (gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer))
                gameLayer.gdObject.reset()
                gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                allBinaryGameLayerManager.insert(gameLayer)
                index &lt;- index + 1
            ignore (this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.addAllList(this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList))
            size &lt;- this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList.size()
            let mutable index : int = 0
            while index &lt; size do
                gameLayer &lt;- (box (this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList.get(index)) :?&gt; GDGameLayer)
                ignore (gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer))
                gameLayer.gdObject.reset()
                gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                allBinaryGameLayerManager.insert(gameLayer)
                index &lt;- index + 1
            ignore (this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.addAllList(this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList))
            this.builder.build()
            this.logUtil.putF("This layout should not be the highscore layout", this, this.commonStrings.PROCESS)
            this.globals.highscoreSubmissionComplete &lt;- false
            this.clear &lt;- false
    
    override this.reset() : unit =
        this.clear &lt;- true
        GDFormInputProcessor.getInstance().reset()
        this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList.clear()
        this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList.clear()
        this.gdNodes.clear()
        ()
    
    override this.getGlobals() : GDSceneGlobals =
        this.globals


</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[16]/name"/>
<xsl:variable name="name1" select="$scene/objects[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:variable name="name3" select="$scene/objects[3]/name"/>
<xsl:variable name="name4" select="$scene/objects[4]/name"/>
<xsl:variable name="name5" select="$scene/objects[5]/name"/>
<xsl:variable name="name6" select="$scene/objects[6]/name"/>
<xsl:variable name="name7" select="$scene/objects[7]/name"/>
<xsl:variable name="name8" select="$scene/objects[8]/name"/>
<xsl:variable name="name9" select="$scene/objects[9]/name"/>
<xsl:variable name="name10" select="$scene/objects[10]/name"/>
<xsl:variable name="name11" select="$scene/objects[11]/name"/>
<xsl:variable name="name12" select="$scene/objects[12]/name"/>
<xsl:variable name="name13" select="$scene/objects[13]/name"/>
<xsl:variable name="name14" select="$scene/objects[14]/name"/>
<xsl:variable name="name15" select="$scene/objects[15]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
