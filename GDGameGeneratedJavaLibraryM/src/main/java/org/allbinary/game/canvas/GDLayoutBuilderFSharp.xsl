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
 *objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable basicColorUtil : BasicColorUtil
    [&lt;DefaultValue(false)&gt;] val mutable smallBasicColorCacheFactory : SmallBasicColorCacheFactory
    [&lt;DefaultValue(false)&gt;] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
    [&lt;DefaultValue(false)&gt;] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobalsFactory : GameGlobalsFactory
    [&lt;DefaultValue(false)&gt;] val mutable objectStrings : GDObjectStrings
    [&lt;DefaultValue(false)&gt;] val mutable gdNodeStatsFactory : </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDNodeStats
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdGlobalsObjectsFactory : GDGlobalsGDObjectsFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdObjectsFactory : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder() : unit =
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.pointFactory &lt;- PointFactory.getInstance()
        this.basicColorUtil &lt;- BasicColorUtil.getInstance()
        this.smallBasicColorCacheFactory &lt;- SmallBasicColorCacheFactory.getInstance()
        this.gameTickDisplayInfoSingleton &lt;- GameTickDisplayInfoSingleton.getInstance()
        this.smallIntegerSingletonFactory &lt;- SmallIntegerSingletonFactory.getInstance()
        this.gameGlobalsFactory &lt;- GameGlobalsFactory.getInstance()
        this.objectStrings &lt;- GDObjectStrings.getInstance()
        this.gdNodeStatsFactory &lt;- GDNodeStatsFactory.getInstance()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.gdGlobalsObjectsFactory &lt;- GDGlobalsGDObjectsFactory.getInstance()
        this.gdObjectsFactory &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance()
        ()
    
    member this.createSpecialAnimationImageResources() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources =
        let mutable jflow = 0
        let mutable jret : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = Unchecked.defaultof&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources&gt;
        try
            jret &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources")), this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- null
            jflow &lt;- 1
        jret
    
    member this.createSpecialAnimationTouchImageResources() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources =
        let mutable jflow = 0
        let mutable jret : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = Unchecked.defaultof&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources&gt;
        try
            jret &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.getInstanceOrCreate()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources")), this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- null
            jflow &lt;- 1
        jret
    
    member this.createSpecialAnimationGDResources() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources =
        let mutable jflow = 0
        let mutable jret : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = Unchecked.defaultof&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources&gt;
        try
            jret &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- null
            jflow &lt;- 1
        jret
    
    abstract createGlobalSpecialAnimationImageResources : unit -&gt; GDGlobalSpecialAnimationImageResources
    default this.createGlobalSpecialAnimationImageResources() : GDGlobalSpecialAnimationImageResources =
        let mutable jflow = 0
        let mutable jret : GDGlobalSpecialAnimationImageResources = Unchecked.defaultof&lt;GDGlobalSpecialAnimationImageResources&gt;
        try
            jret &lt;- GDGlobalSpecialAnimationImageResources.getInstanceOrCreate()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn("GDGlobalSpecialAnimationImageResources")), this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- null
            jflow &lt;- 1
        jret
    
    abstract createGlobalsSpecialAnimationGDResources : unit -&gt; GDGlobalsGDResources
    default this.createGlobalsSpecialAnimationGDResources() : GDGlobalsGDResources =
        let mutable jflow = 0
        let mutable jret : GDGlobalsGDResources = Unchecked.defaultof&lt;GDGlobalsGDResources&gt;
        try
            jret &lt;- GDGlobalsGDResources.getInstanceOrCreate()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- null
            jflow &lt;- 1
        jret
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        let mutable scale : float32 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        let mutable scaleLayout : int = 1
        let mutable scaleTouchButtons : float32 = 1.0f
        this.logUtil.putF((new StringMaker()).append(this.commonStrings.START).append(":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: ").appendfloat(scale).ToString(), this, this.commonStrings.CONSTRUCTOR)
        () (* Java local class MouseBaseMotionGestureEventListener is not converted *)
        this.globals.eventListenerInterfaceLastPoint &lt;- (new MouseBaseMotionGestureEventListener())
        this.globals.lastPointGDNode &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_jAnon1(this, -14489))
        this.globals.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_jAnon2(this, -19564))
        let mutable externalEventNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes = null
        let mutable externalLayoutNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes = null
        let mutable externalActionNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes = null
        let mutable externalConditionNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes = null
        let mutable externalOtherEventNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes = null
        let mutable externalObjectEventNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes = null
        let mutable actionNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes = null
        let mutable conditionNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes = null
        let mutable otherEventNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes = null
        let mutable objectEventNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes = null
        let mutable nodeArray : GDNode[] = this.gameGlobals.nodeArray
        let mutable size : int = nodeArray.Length
        let mutable globalImageResources : GDGlobalSpecialAnimationImageResources = this.createGlobalSpecialAnimationImageResources()
        let mutable imageResources : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = this.createSpecialAnimationImageResources()
        let mutable touchImageResources : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = this.createSpecialAnimationTouchImageResources()
        let mutable globalResources : GDGlobalsGDResources = this.createGlobalsSpecialAnimationGDResources()
        let mutable resources : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = this.createSpecialAnimationGDResources()
        externalEventNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes.getInstance()
        externalLayoutNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.getInstance()
        externalActionNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes.getInstance()
        externalConditionNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes.getInstance()
        externalOtherEventNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes.getInstance()
        externalObjectEventNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes.getInstance()
        actionNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes.getInstance()
        conditionNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes.getInstance()
        otherEventNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes.getInstance()
        objectEventNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes.getInstance()
        try
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance.getInstance().init(imageResources, resources)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        this.build()
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        ()
    
    abstract build : unit -&gt; unit
    default this.build() : unit =
        try
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS)
            let mutable scale : float32 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
            let mutable scaleLayout : int = 1
            let mutable scaleTouchButtons : float32 = 1.0f
            let mutable tempGameLayerUtil : TempGameLayerUtil = TempGameLayerUtil.getInstance()
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2)) - 65536"/><xsl:text>].process_())
            let mutable nodeList19171 : BasicArrayList = (new BasicArrayListD())
            let mutable nodeList20149 : BasicArrayList = (new BasicArrayListD())
            let mutable nodeList20263 : BasicArrayList = (new BasicArrayListD())
            let mutable nodeList20359 : BasicArrayList = (new BasicArrayListD())
            let mutable nodeList20608 : BasicArrayList = (new BasicArrayListD())
            let mutable nodeList20882 : BasicArrayList = (new BasicArrayListD())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[465]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[473]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[481]),2)) - 65536"/><xsl:text>].process_())
            if (JR.same(this.globals.anyKeyProcessorArray.[0], null)) then
                this.globals.anyKeyProcessorArray.[0] &lt;- GameInputProcessor.getInstance()
            GameInputProcessorUtil.init(this.globals.inputProcessorArray)
            GameInputProcessorUtil.init(this.globals.unmappedInputProcessorArray)
            this.logUtil.putF("DepartScene - completed newCanvas is now false", this, this.commonStrings.PROCESS)
            this.gameGlobalsFactory.newCanvas &lt;- false
            this.globals.eventListenerInterfaceLastPoint.initialized &lt;- true
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.PROCESS)
        ()


[&lt;AllowNullLiteral&gt;]
type MouseBaseMotionGestureEventListener =
    inherit GDMotionGestureEventListener
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobalsFactory : GameGlobalsFactory
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not MouseBaseMotionGestureEventListener.jclinitDone then
            MouseBaseMotionGestureEventListener.jclinitDone &lt;- true
            MouseBaseMotionGestureEventListener.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        { inherit GDMotionGestureEventListener() }
        then
            this.jfields_MouseBaseMotionGestureEventListener()
    member this.jfields_MouseBaseMotionGestureEventListener() : unit =
        this.gameGlobalsFactory &lt;- GameGlobalsFactory.getInstance()
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        ()
    
    override this.onMotionGestureEvent(motionGestureEvent: MotionGestureEvent) : unit =
        let mutable jflow = 0
        try
            if not (this.initialized) then
                jflow &lt;- 1
            if jflow = 0 then
                this.gameGlobalsFactory.point &lt;- motionGestureEvent.getCurrentPoint()
                ignore (this.globals.motionEventListOfList.[this.globals.inUseMotionEventListIndex].add(motionGestureEvent))
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                let mutable logUtil : LogUtil = LogUtil.getInstance()
                let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
    
    override this.onScrolledMotionGestureEvent(motionGestureEvent: MotionGestureEvent) : unit =
        ignore (this.globals.scrollingMotionEventListOfList.[this.globals.inUseScrollingMotionEventListIndex].add(motionGestureEvent))
        ()


[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_jAnon1 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
    [&lt;DefaultValue(false)&gt;] val mutable touchMotionGestureFactory : TouchMotionGestureFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.touchMotionGestureFactory &lt;- TouchMotionGestureFactory.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            ()
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        true


[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_jAnon2 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            ()
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
    override this.processReleased() : bool =
        this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>].processReleased()


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *objectsGroupsAsString=,
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable basicColorUtil : BasicColorUtil
    [&lt;DefaultValue(false)&gt;] val mutable smallBasicColorCacheFactory : SmallBasicColorCacheFactory
    [&lt;DefaultValue(false)&gt;] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
    [&lt;DefaultValue(false)&gt;] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobalsFactory : GameGlobalsFactory
    [&lt;DefaultValue(false)&gt;] val mutable objectStrings : GDObjectStrings
    [&lt;DefaultValue(false)&gt;] val mutable gdNodeStatsFactory : BaseGDNodeStats
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdGlobalsObjectsFactory : GDGlobalsGDObjectsFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdObjectsFactory : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder() : unit =
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.pointFactory &lt;- PointFactory.getInstance()
        this.basicColorUtil &lt;- BasicColorUtil.getInstance()
        this.smallBasicColorCacheFactory &lt;- SmallBasicColorCacheFactory.getInstance()
        this.gameTickDisplayInfoSingleton &lt;- GameTickDisplayInfoSingleton.getInstance()
        this.smallIntegerSingletonFactory &lt;- SmallIntegerSingletonFactory.getInstance()
        this.gameGlobalsFactory &lt;- GameGlobalsFactory.getInstance()
        this.objectStrings &lt;- GDObjectStrings.getInstance()
        this.gdNodeStatsFactory &lt;- GDNodeStatsFactory.getInstance()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.gdGlobalsObjectsFactory &lt;- GDGlobalsGDObjectsFactory.getInstance()
        this.gdObjectsFactory &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance()
        ()
    
    member this.createSpecialAnimationImageResources() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources =
        let mutable jflow = 0
        let mutable jret : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = Unchecked.defaultof&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources&gt;
        try
            jret &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources")), this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- null
            jflow &lt;- 1
        jret
    
    member this.createSpecialAnimationTouchImageResources() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources =
        let mutable jflow = 0
        let mutable jret : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = Unchecked.defaultof&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources&gt;
        try
            jret &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.getInstanceOrCreate()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources")), this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- null
            jflow &lt;- 1
        jret
    
    member this.createSpecialAnimationGDResources() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources =
        let mutable jflow = 0
        let mutable jret : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = Unchecked.defaultof&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources&gt;
        try
            jret &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- null
            jflow &lt;- 1
        jret
    
    abstract createGlobalSpecialAnimationImageResources : unit -&gt; GDGlobalSpecialAnimationImageResources
    default this.createGlobalSpecialAnimationImageResources() : GDGlobalSpecialAnimationImageResources =
        let mutable jflow = 0
        let mutable jret : GDGlobalSpecialAnimationImageResources = Unchecked.defaultof&lt;GDGlobalSpecialAnimationImageResources&gt;
        try
            jret &lt;- GDGlobalSpecialAnimationImageResources.getInstanceOrCreate()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn("GDGlobalSpecialAnimationImageResources")), this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- null
            jflow &lt;- 1
        jret
    
    abstract createGlobalsSpecialAnimationGDResources : unit -&gt; GDGlobalsGDResources
    default this.createGlobalsSpecialAnimationGDResources() : GDGlobalsGDResources =
        let mutable jflow = 0
        let mutable jret : GDGlobalsGDResources = Unchecked.defaultof&lt;GDGlobalsGDResources&gt;
        try
            jret &lt;- GDGlobalsGDResources.getInstanceOrCreate()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- null
            jflow &lt;- 1
        jret
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        let mutable scale : float32 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        let mutable scaleLayout : int = 1
        let mutable scaleTouchButtons : float32 = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f)
        this.logUtil.putF((new StringMaker()).append(this.commonStrings.START).append(":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: ").appendfloat(scale).ToString(), this, this.commonStrings.CONSTRUCTOR)
        () (* Java local class MouseBaseMotionGestureEventListener is not converted *)
        this.globals.eventListenerInterfaceLastPoint &lt;- (new MouseBaseMotionGestureEventListener())
        this.globals.lastPointGDNode &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_jAnon1(this, -21310))
        this.globals.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_jAnon2(this, -22392))
        let mutable externalEventNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes = null
        let mutable externalLayoutNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes = null
        let mutable externalActionNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes = null
        let mutable externalConditionNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes = null
        let mutable externalOtherEventNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes = null
        let mutable externalObjectEventNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes = null
        let mutable actionNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes = null
        let mutable conditionNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes = null
        let mutable otherEventNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes = null
        let mutable objectEventNodes : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes = null
        let mutable nodeArray : GDNode[] = this.gameGlobals.nodeArray
        let mutable size : int = nodeArray.Length
        let mutable globalImageResources : GDGlobalSpecialAnimationImageResources = this.createGlobalSpecialAnimationImageResources()
        let mutable imageResources : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = this.createSpecialAnimationImageResources()
        let mutable touchImageResources : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = this.createSpecialAnimationTouchImageResources()
        let mutable globalResources : GDGlobalsGDResources = this.createGlobalsSpecialAnimationGDResources()
        let mutable resources : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = this.createSpecialAnimationGDResources()
        externalEventNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes.getInstance()
        externalLayoutNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.getInstance()
        externalActionNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes.getInstance()
        externalConditionNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes.getInstance()
        externalOtherEventNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes.getInstance()
        externalObjectEventNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes.getInstance()
        actionNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes.getInstance()
        conditionNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes.getInstance()
        otherEventNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes.getInstance()
        objectEventNodes &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes.getInstance()
        try
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance.getInstance().init(imageResources, resources)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        this.build()
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        ()
    
    abstract build : unit -&gt; unit
    default this.build() : unit =
        try
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS)
            let mutable scale : float32 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
            let mutable scaleLayout : int = 1
            let mutable scaleTouchButtons : float32 = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f)
            let mutable tempGameLayerUtil : TempGameLayerUtil = TempGameLayerUtil.getInstance()
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2)) - 65536"/><xsl:text>].process_())
            ignore (this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[717]),2)) - 65536"/><xsl:text>].process_())
            if (JR.same(this.globals.anyKeyProcessorArray.[0], null)) then
                this.globals.anyKeyProcessorArray.[0] &lt;- GameInputProcessor.getInstance()
            GameInputProcessorUtil.init(this.globals.inputProcessorArray)
            GameInputProcessorUtil.init(this.globals.unmappedInputProcessorArray)
            this.logUtil.putF("DepartScene - completed newCanvas is now false", this, this.commonStrings.PROCESS)
            this.gameGlobalsFactory.newCanvas &lt;- false
            this.globals.eventListenerInterfaceLastPoint.initialized &lt;- true
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.PROCESS)
        ()


[&lt;AllowNullLiteral&gt;]
type MouseBaseMotionGestureEventListener =
    inherit GDMotionGestureEventListener
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobalsFactory : GameGlobalsFactory
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not MouseBaseMotionGestureEventListener.jclinitDone then
            MouseBaseMotionGestureEventListener.jclinitDone &lt;- true
            MouseBaseMotionGestureEventListener.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        { inherit GDMotionGestureEventListener() }
        then
            this.jfields_MouseBaseMotionGestureEventListener()
    member this.jfields_MouseBaseMotionGestureEventListener() : unit =
        this.gameGlobalsFactory &lt;- GameGlobalsFactory.getInstance()
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        ()
    
    override this.onMotionGestureEvent(motionGestureEvent: MotionGestureEvent) : unit =
        let mutable jflow = 0
        try
            if not (this.initialized) then
                jflow &lt;- 1
            if jflow = 0 then
                this.gameGlobalsFactory.point &lt;- motionGestureEvent.getCurrentPoint()
                ignore (this.globals.motionEventListOfList.[this.globals.inUseMotionEventListIndex].add(motionGestureEvent))
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                let mutable logUtil : LogUtil = LogUtil.getInstance()
                let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
    
    override this.onScrolledMotionGestureEvent(motionGestureEvent: MotionGestureEvent) : unit =
        ignore (this.globals.scrollingMotionEventListOfList.[this.globals.inUseScrollingMotionEventListIndex].add(motionGestureEvent))
        ()


[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_jAnon1 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
    [&lt;DefaultValue(false)&gt;] val mutable touchMotionGestureFactory : TouchMotionGestureFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.touchMotionGestureFactory &lt;- TouchMotionGestureFactory.getInstance()
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            ()
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        true


[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_jAnon2 =
    inherit GDNode
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, ja1: int) as this =
        { inherit GDNode(ja1) }
        then
            this.jouter &lt;- jouter
            this.gdUtil &lt;- GDUtil.getInstance()
            this.gameGlobals &lt;- GDGameGlobals.getInstance()
            ()
    override this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
    override this.processReleased() : bool =
        this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>].processReleased()


</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
