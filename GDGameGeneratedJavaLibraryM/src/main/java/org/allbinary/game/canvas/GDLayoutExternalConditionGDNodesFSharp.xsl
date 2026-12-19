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
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *objectsGroupsAsString=,Enemy,
 *)

[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationExternalConditionGDNodes =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable rectangleCollisionUtil : RectangleCollisionUtil
    [&lt;DefaultValue(false)&gt;] val mutable basicColorUtil : BasicColorUtil
    [&lt;DefaultValue(false)&gt;] val mutable smallBasicColorCacheFactory : SmallBasicColorCacheFactory
    [&lt;DefaultValue(false)&gt;] val mutable touchScreenFactory : TouchScreenFactory
    [&lt;DefaultValue(false)&gt;] val mutable touchMotionGestureFactory : TouchMotionGestureFactory
    [&lt;DefaultValue(false)&gt;] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
    [&lt;DefaultValue(false)&gt;] val mutable gameTickTimeDelayHelper : GameTickTimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [&lt;DefaultValue(false)&gt;] val mutable groupLayerManagerListener : GroupLayerManagerListener
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobalsFactory : GameGlobalsFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdNodes : GDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdNodeStatsFactory : BaseGDNodeStats
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdObjectsFactory : GD0GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] val mutable imageResources : GD0SpecialAnimationImageResources
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD0SpecialAnimationExternalConditionGDNodes.jclinit(); GD0SpecialAnimationExternalConditionGDNodes.jcell_instance) and set (jvalue: obj) = (GD0SpecialAnimationExternalConditionGDNodes.jclinit(); GD0SpecialAnimationExternalConditionGDNodes.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD0SpecialAnimationExternalConditionGDNodes.jclinitDone then
            GD0SpecialAnimationExternalConditionGDNodes.jclinitDone &lt;- true
            GD0SpecialAnimationExternalConditionGDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        GD0SpecialAnimationExternalConditionGDNodes.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD0SpecialAnimationExternalConditionGDNodes() : unit =
        this.stringUtil &lt;- StringUtil.getInstance()
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.rectangleCollisionUtil &lt;- RectangleCollisionUtil.getInstance()
        this.basicColorUtil &lt;- BasicColorUtil.getInstance()
        this.smallBasicColorCacheFactory &lt;- SmallBasicColorCacheFactory.getInstance()
        this.touchScreenFactory &lt;- TouchScreenFactory.getInstance()
        this.touchMotionGestureFactory &lt;- TouchMotionGestureFactory.getInstance()
        this.gameTickDisplayInfoSingleton &lt;- GameTickDisplayInfoSingleton.getInstance()
        this.gameTickTimeDelayHelper &lt;- GameTickTimeDelayHelperFactory.getInstance()
        this.smallIntegerSingletonFactory &lt;- SmallIntegerSingletonFactory.getInstance()
        this.groupLayerManagerListener &lt;- GroupLayerManagerListener.getInstance()
        this.gameGlobalsFactory &lt;- GameGlobalsFactory.getInstance()
        this.gdNodes &lt;- GDNodeUtil.getInstance().getOrCreateInstance(0)
        this.gdNodeStatsFactory &lt;- GDNodeStatsFactory.getInstance()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
        this.gdObjectsFactory &lt;- GD0GDObjectsFactory.getInstance()
        this.imageResources &lt;- GD0SpecialAnimationImageResources.getInstance()
        ()
    
    static member getInstance() : GD0SpecialAnimationExternalConditionGDNodes =
        if (JR.same(GD0SpecialAnimationExternalConditionGDNodes.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD0SpecialAnimationExternalConditionGDNodes.instance &lt;- (new GD0SpecialAnimationExternalConditionGDNodes())
        (box (GD0SpecialAnimationExternalConditionGDNodes.instance) :?&gt; GD0SpecialAnimationExternalConditionGDNodes)
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD0SpecialAnimationExternalConditionGDNodes()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        try
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            let mutable scale : float32 = GD0LayoutUtil.getInstance().scale
            let mutable scaleLayout : int = 1
            let mutable scaleTouchButtons : float32 = 1.0f
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        ()


</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *objectsGroupsAsString=,
 *)

[&lt;AllowNullLiteral&gt;]
type GD1SpecialAnimationExternalConditionGDNodes =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable rectangleCollisionUtil : RectangleCollisionUtil
    [&lt;DefaultValue(false)&gt;] val mutable basicColorUtil : BasicColorUtil
    [&lt;DefaultValue(false)&gt;] val mutable smallBasicColorCacheFactory : SmallBasicColorCacheFactory
    [&lt;DefaultValue(false)&gt;] val mutable touchScreenFactory : TouchScreenFactory
    [&lt;DefaultValue(false)&gt;] val mutable touchMotionGestureFactory : TouchMotionGestureFactory
    [&lt;DefaultValue(false)&gt;] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
    [&lt;DefaultValue(false)&gt;] val mutable gameTickTimeDelayHelper : GameTickTimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [&lt;DefaultValue(false)&gt;] val mutable groupLayerManagerListener : GroupLayerManagerListener
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobalsFactory : GameGlobalsFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdNodes : GDNodes
    [&lt;DefaultValue(false)&gt;] val mutable gdNodeStatsFactory : BaseGDNodeStats
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD1SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdObjectsFactory : GD1GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] val mutable imageResources : GD1SpecialAnimationImageResources
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD1SpecialAnimationExternalConditionGDNodes.jclinit(); GD1SpecialAnimationExternalConditionGDNodes.jcell_instance) and set (jvalue: obj) = (GD1SpecialAnimationExternalConditionGDNodes.jclinit(); GD1SpecialAnimationExternalConditionGDNodes.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD1SpecialAnimationExternalConditionGDNodes.jclinitDone then
            GD1SpecialAnimationExternalConditionGDNodes.jclinitDone &lt;- true
            GD1SpecialAnimationExternalConditionGDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        GD1SpecialAnimationExternalConditionGDNodes.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD1SpecialAnimationExternalConditionGDNodes() : unit =
        this.stringUtil &lt;- StringUtil.getInstance()
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.rectangleCollisionUtil &lt;- RectangleCollisionUtil.getInstance()
        this.basicColorUtil &lt;- BasicColorUtil.getInstance()
        this.smallBasicColorCacheFactory &lt;- SmallBasicColorCacheFactory.getInstance()
        this.touchScreenFactory &lt;- TouchScreenFactory.getInstance()
        this.touchMotionGestureFactory &lt;- TouchMotionGestureFactory.getInstance()
        this.gameTickDisplayInfoSingleton &lt;- GameTickDisplayInfoSingleton.getInstance()
        this.gameTickTimeDelayHelper &lt;- GameTickTimeDelayHelperFactory.getInstance()
        this.smallIntegerSingletonFactory &lt;- SmallIntegerSingletonFactory.getInstance()
        this.groupLayerManagerListener &lt;- GroupLayerManagerListener.getInstance()
        this.gameGlobalsFactory &lt;- GameGlobalsFactory.getInstance()
        this.gdNodes &lt;- GDNodeUtil.getInstance().getOrCreateInstance(1)
        this.gdNodeStatsFactory &lt;- GDNodeStatsFactory.getInstance()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.globals &lt;- GD1SpecialAnimationGlobals.getInstance()
        this.gdObjectsFactory &lt;- GD1GDObjectsFactory.getInstance()
        this.imageResources &lt;- GD1SpecialAnimationImageResources.getInstance()
        ()
    
    static member getInstance() : GD1SpecialAnimationExternalConditionGDNodes =
        if (JR.same(GD1SpecialAnimationExternalConditionGDNodes.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD1SpecialAnimationExternalConditionGDNodes.instance &lt;- (new GD1SpecialAnimationExternalConditionGDNodes())
        (box (GD1SpecialAnimationExternalConditionGDNodes.instance) :?&gt; GD1SpecialAnimationExternalConditionGDNodes)
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD1SpecialAnimationExternalConditionGDNodes()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        try
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            let mutable scale : float32 = GD1LayoutUtil.getInstance().scale
            let mutable scaleLayout : int = 1
            let mutable scaleTouchButtons : float32 = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f)
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        ()


</xsl:text>
</xsl:template>
</xsl:stylesheet>
