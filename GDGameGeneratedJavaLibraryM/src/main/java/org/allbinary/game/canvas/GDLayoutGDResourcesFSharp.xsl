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
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable basicColorUtil : BasicColorUtil
    [&lt;DefaultValue(false)&gt;] val mutable smallBasicColorCacheFactory : SmallBasicColorCacheFactory
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable specialAnimationResources : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
    [&lt;DefaultValue(false)&gt;] val mutable animationInterfaceFactoryInterfaceFactory : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.jcell_instance) and set (jvalue: obj) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources() : unit =
        this.pointFactory &lt;- PointFactory.getInstance()
        this.basicColorUtil &lt;- BasicColorUtil.getInstance()
        this.smallBasicColorCacheFactory &lt;- SmallBasicColorCacheFactory.getInstance()
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.specialAnimationResources &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
        this.animationInterfaceFactoryInterfaceFactory &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory())
        this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        ()
    
    static member getInstanceOrCreate() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources =
        if (JR.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources())
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources)
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources =
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources)
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        let mutable scale : float32 = GDConfig.getInstance().getScaleThreed(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale)
        this.animationInterfaceFactoryInterfaceFactory.init(0)
        let mutable colorAsInt : int = 0
        let mutable basicColor : BasicColor = null
        let mutable size : int = 0
        let mutable animationInterfaceFactoryInterfaceComposite1 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INVADER1_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite1.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite1 : </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INVADER1_PROCEDURAL_ANIMATION_NAME)) :?&gt; </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite1.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.INVADER1_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.INVADER1_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory &lt;- (new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface; this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite2 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INVADER2_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite2.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite2 : </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INVADER2_PROCEDURAL_ANIMATION_NAME)) :?&gt; </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite2.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.INVADER2_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.INVADER2_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory &lt;- (new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface; this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite3 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INVADER3_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite3.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite3 : </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INVADER3_PROCEDURAL_ANIMATION_NAME)) :?&gt; </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite3.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.INVADER3_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.INVADER3_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory &lt;- (new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface; this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite4 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.SHIP_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite4.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite4 : </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.SHIP_PROCEDURAL_ANIMATION_NAME)) :?&gt; </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite4.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.SHIP_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.SHIP_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory &lt;- (new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite5 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite5.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite5 : </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME)) :?&gt; </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite5.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.BACKGROUND_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory &lt;- (new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite6 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BULLET_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite6.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite6 : </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BULLET_PROCEDURAL_ANIMATION_NAME)) :?&gt; </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite6.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.BULLET_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.BULLET_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory &lt;- (new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite7 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.LEFT_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite7.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite7 : </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.LEFT_PROCEDURAL_ANIMATION_NAME)) :?&gt; </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite7.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.LEFT_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.LEFT_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory &lt;- (new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite8 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.RIGHT_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite8.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite8 : </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.RIGHT_PROCEDURAL_ANIMATION_NAME)) :?&gt; </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite8.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.RIGHT_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.RIGHT_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory &lt;- (new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name8"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite9 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.FIRE_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite9.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite9 : </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.FIRE_PROCEDURAL_ANIMATION_NAME)) :?&gt; </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite9.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.FIRE_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.FIRE_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory &lt;- (new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name9"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite10 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.SCORETEXT_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite10.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite10 : </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.SCORETEXT_PROCEDURAL_ANIMATION_NAME)) :?&gt; </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite10.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.SCORETEXT_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.SCORETEXT_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        colorAsInt &lt;- this.basicColorUtil.getARGB(255, 255, 255, 255)
        basicColor &lt;- this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        let mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory : CustomTextAnimationFactory = (box (this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray.[0]) :?&gt; CustomTextAnimationFactory)
        </xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory.basicColor &lt;- basicColor
        this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo.setWidth(JR.d2i(float ((float32 (float32 (</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory.getWidth())) / scale))))
        this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo.setHeight((</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory.getHeight()))
        this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_jAnon1(this, </xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory, scale, NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name10"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite11 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.SCORENUM_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite11.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite11 : </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.SCORENUM_PROCEDURAL_ANIMATION_NAME)) :?&gt; </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite11.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.SCORENUM_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.SCORENUM_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        colorAsInt &lt;- this.basicColorUtil.getARGB(255, 255, 255, 255)
        basicColor &lt;- this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        let mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory : CustomTextAnimationFactory = (box (this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray.[0]) :?&gt; CustomTextAnimationFactory)
        </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory.basicColor &lt;- basicColor
        this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo.setWidth(JR.d2i(float ((float32 (float32 (</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory.getWidth())) / scale))))
        this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo.setHeight((</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory.getHeight()))
        this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_jAnon2(this, </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory, scale, NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name11"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite12 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite12.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite12 : </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_PROCEDURAL_ANIMATION_NAME)) :?&gt; </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite12.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory &lt;- (new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name12"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite13 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BOMB_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite13.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite13 : </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BOMB_PROCEDURAL_ANIMATION_NAME)) :?&gt; </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite13.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.BOMB_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.BOMB_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name13"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory &lt;- (new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name13"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite14 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.COUNT_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite14.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite14 : </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.COUNT_PROCEDURAL_ANIMATION_NAME)) :?&gt; </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite14.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.COUNT_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.COUNT_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        colorAsInt &lt;- this.basicColorUtil.getARGB(255, 255, 255, 255)
        basicColor &lt;- this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        let mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory : CustomTextAnimationFactory = (box (this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray.[0]) :?&gt; CustomTextAnimationFactory)
        </xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory.basicColor &lt;- basicColor
        this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo.setWidth(JR.d2i(float ((float32 (float32 (</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory.getWidth())) / scale))))
        this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo.setHeight((</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory.getHeight()))
        this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_jAnon3(this, </xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory, scale, NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name14"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite15 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite15.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite15 : </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME)) :?&gt; </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite15.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.BOMBTEXTNUM_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        colorAsInt &lt;- this.basicColorUtil.getARGB(255, 255, 255, 255)
        basicColor &lt;- this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        let mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory : CustomTextAnimationFactory = (box (this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray.[0]) :?&gt; CustomTextAnimationFactory)
        </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory.basicColor &lt;- basicColor
        this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo.setWidth(JR.d2i(float ((float32 (float32 (</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory.getWidth())) / scale))))
        this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo.setHeight((</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory.getHeight()))
        this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_jAnon4(this, </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory, scale, NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name15"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite16 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BASE_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite16.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite16 : </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BASE_PROCEDURAL_ANIMATION_NAME)) :?&gt; </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite16.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.BASE_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.BASE_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory &lt;- (new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name16"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()))
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList.add(this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory))
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList.add(this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory))
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList.add(this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory))
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        ()


[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_jAnon1 =
    inherit GDCustomGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] val mutable jc_</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory : CustomTextAnimationFactory
    [&lt;DefaultValue(false)&gt;] val mutable jc_scale : float32
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, jc_</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory: CustomTextAnimationFactory, jc_scale: float32, ja1: AnimationInterfaceFactoryInterface, ja2: BasicArrayList, ja3: BasicArrayList, ja4: Group[], ja5: BasicArrayList, ja6: AnimationInterfaceFactoryInterface[], ja7: BasicAnimationInterfaceFactoryInterface[], ja8: Rectangle, ja9: Rectangle[][], ja10: GDAnimationBehaviorBaseFactory) as this =
        { inherit GDCustomGameLayerFactory(ja1, ja2, ja3, ja4, ja5, ja6, ja7, ja8, ja9, ja10) }
        then
            this.jouter &lt;- jouter
            this.jc_</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory &lt;- jc_</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory
            this.jc_scale &lt;- jc_scale
            this.pointFactory &lt;- PointFactory.getInstance()
            ()
    override this.init(gdObject: GDObject, scaleX: float32, scaleY: float32) : Rectangle =
        let mutable customTextAnimationFactory : CustomTextAnimationFactory = (box (this.animationInterfaceFactoryInterfaceArray.[0]) :?&gt; CustomTextAnimationFactory)
        gdObject.width &lt;- JR.d2i(float ((float32 (float32 (this.jc_</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory.getWidth())) / this.jc_scale)))
        gdObject.height &lt;- (customTextAnimationFactory.getHeight())
        let mutable rectangle : Rectangle = (new Rectangle(this.pointFactory.ZERO_ZERO, (this.layerInfo.getWidth()), (this.layerInfo.getHeight())))
        rectangle


[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_jAnon2 =
    inherit GDCustomGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] val mutable jc_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory : CustomTextAnimationFactory
    [&lt;DefaultValue(false)&gt;] val mutable jc_scale : float32
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, jc_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory: CustomTextAnimationFactory, jc_scale: float32, ja1: AnimationInterfaceFactoryInterface, ja2: BasicArrayList, ja3: BasicArrayList, ja4: Group[], ja5: BasicArrayList, ja6: AnimationInterfaceFactoryInterface[], ja7: BasicAnimationInterfaceFactoryInterface[], ja8: Rectangle, ja9: Rectangle[][], ja10: GDAnimationBehaviorBaseFactory) as this =
        { inherit GDCustomGameLayerFactory(ja1, ja2, ja3, ja4, ja5, ja6, ja7, ja8, ja9, ja10) }
        then
            this.jouter &lt;- jouter
            this.jc_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory &lt;- jc_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory
            this.jc_scale &lt;- jc_scale
            this.pointFactory &lt;- PointFactory.getInstance()
            ()
    override this.init(gdObject: GDObject, scaleX: float32, scaleY: float32) : Rectangle =
        let mutable customTextAnimationFactory : CustomTextAnimationFactory = (box (this.animationInterfaceFactoryInterfaceArray.[0]) :?&gt; CustomTextAnimationFactory)
        gdObject.width &lt;- JR.d2i(float ((float32 (float32 (this.jc_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory.getWidth())) / this.jc_scale)))
        gdObject.height &lt;- (customTextAnimationFactory.getHeight())
        let mutable rectangle : Rectangle = (new Rectangle(this.pointFactory.ZERO_ZERO, (this.layerInfo.getWidth()), (this.layerInfo.getHeight())))
        rectangle


[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_jAnon3 =
    inherit GDCustomGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] val mutable jc_</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory : CustomTextAnimationFactory
    [&lt;DefaultValue(false)&gt;] val mutable jc_scale : float32
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, jc_</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory: CustomTextAnimationFactory, jc_scale: float32, ja1: AnimationInterfaceFactoryInterface, ja2: BasicArrayList, ja3: BasicArrayList, ja4: Group[], ja5: BasicArrayList, ja6: AnimationInterfaceFactoryInterface[], ja7: BasicAnimationInterfaceFactoryInterface[], ja8: Rectangle, ja9: Rectangle[][], ja10: GDAnimationBehaviorBaseFactory) as this =
        { inherit GDCustomGameLayerFactory(ja1, ja2, ja3, ja4, ja5, ja6, ja7, ja8, ja9, ja10) }
        then
            this.jouter &lt;- jouter
            this.jc_</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory &lt;- jc_</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory
            this.jc_scale &lt;- jc_scale
            this.pointFactory &lt;- PointFactory.getInstance()
            ()
    override this.init(gdObject: GDObject, scaleX: float32, scaleY: float32) : Rectangle =
        let mutable customTextAnimationFactory : CustomTextAnimationFactory = (box (this.animationInterfaceFactoryInterfaceArray.[0]) :?&gt; CustomTextAnimationFactory)
        gdObject.width &lt;- JR.d2i(float ((float32 (float32 (this.jc_</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory.getWidth())) / this.jc_scale)))
        gdObject.height &lt;- (customTextAnimationFactory.getHeight())
        let mutable rectangle : Rectangle = (new Rectangle(this.pointFactory.ZERO_ZERO, (this.layerInfo.getWidth()), (this.layerInfo.getHeight())))
        rectangle


[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_jAnon4 =
    inherit GDCustomGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] val mutable jc_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory : CustomTextAnimationFactory
    [&lt;DefaultValue(false)&gt;] val mutable jc_scale : float32
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, jc_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory: CustomTextAnimationFactory, jc_scale: float32, ja1: AnimationInterfaceFactoryInterface, ja2: BasicArrayList, ja3: BasicArrayList, ja4: Group[], ja5: BasicArrayList, ja6: AnimationInterfaceFactoryInterface[], ja7: BasicAnimationInterfaceFactoryInterface[], ja8: Rectangle, ja9: Rectangle[][], ja10: GDAnimationBehaviorBaseFactory) as this =
        { inherit GDCustomGameLayerFactory(ja1, ja2, ja3, ja4, ja5, ja6, ja7, ja8, ja9, ja10) }
        then
            this.jouter &lt;- jouter
            this.jc_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory &lt;- jc_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory
            this.jc_scale &lt;- jc_scale
            this.pointFactory &lt;- PointFactory.getInstance()
            ()
    override this.init(gdObject: GDObject, scaleX: float32, scaleY: float32) : Rectangle =
        let mutable customTextAnimationFactory : CustomTextAnimationFactory = (box (this.animationInterfaceFactoryInterfaceArray.[0]) :?&gt; CustomTextAnimationFactory)
        gdObject.width &lt;- JR.d2i(float ((float32 (float32 (this.jc_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory.getWidth())) / this.jc_scale)))
        gdObject.height &lt;- (customTextAnimationFactory.getHeight())
        let mutable rectangle : Rectangle = (new Rectangle(this.pointFactory.ZERO_ZERO, (this.layerInfo.getWidth()), (this.layerInfo.getHeight())))
        rectangle


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *objectsGroupsAsString=,
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable basicColorUtil : BasicColorUtil
    [&lt;DefaultValue(false)&gt;] val mutable smallBasicColorCacheFactory : SmallBasicColorCacheFactory
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable specialAnimationResources : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
    [&lt;DefaultValue(false)&gt;] val mutable animationInterfaceFactoryInterfaceFactory : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays : Rectangle[][]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory : GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.jcell_instance) and set (jvalue: obj) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources() : unit =
        this.pointFactory &lt;- PointFactory.getInstance()
        this.basicColorUtil &lt;- BasicColorUtil.getInstance()
        this.smallBasicColorCacheFactory &lt;- SmallBasicColorCacheFactory.getInstance()
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.specialAnimationResources &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
        this.animationInterfaceFactoryInterfaceFactory &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory())
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory &lt;- NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        ()
    
    static member getInstanceOrCreate() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources =
        if (JR.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources())
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources)
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources =
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources)
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        let mutable scale : float32 = GDConfig.getInstance().getScaleThreed(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale)
        this.animationInterfaceFactoryInterfaceFactory.init(1)
        let mutable colorAsInt : int = 0
        let mutable basicColor : BasicColor = null
        let mutable size : int = 0
        let mutable animationInterfaceFactoryInterfaceComposite1 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite1.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite1 : BaseAnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME)) :?&gt; BaseAnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite1.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.BACKGROUND_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory &lt;- (new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite2 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.TITLE_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite2.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite2 : BaseAnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.TITLE_PROCEDURAL_ANIMATION_NAME)) :?&gt; BaseAnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite2.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.TITLE_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.TITLE_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        colorAsInt &lt;- this.basicColorUtil.getARGB(255, 178, 0, 0)
        basicColor &lt;- this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        let mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory : CustomTextAnimationFactory = (box (this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray.[0]) :?&gt; CustomTextAnimationFactory)
        </xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory.basicColor &lt;- basicColor
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo.setWidth(JR.d2i(float ((float32 (float32 (</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory.getWidth())) / scale))))
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo.setHeight((</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory.getHeight()))
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_jAnon1(this, </xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory, scale, NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite3 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INSTRUCTION1_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite3.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite3 : BaseAnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME)) :?&gt; BaseAnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite3.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.INSTRUCTION1_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.INSTRUCTION1_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        colorAsInt &lt;- this.basicColorUtil.getARGB(255, 250, 251, 133)
        basicColor &lt;- this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        let mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory : CustomTextAnimationFactory = (box (this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray.[0]) :?&gt; CustomTextAnimationFactory)
        </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory.basicColor &lt;- basicColor
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo.setWidth(JR.d2i(float ((float32 (float32 (</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory.getWidth())) / scale))))
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo.setHeight((</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory.getHeight()))
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_jAnon2(this, </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory, scale, NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite4 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INSTRUCTION2_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite4.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite4 : BaseAnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME)) :?&gt; BaseAnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite4.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.INSTRUCTION2_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.INSTRUCTION2_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        colorAsInt &lt;- this.basicColorUtil.getARGB(255, 145, 218, 76)
        basicColor &lt;- this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        let mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory : CustomTextAnimationFactory = (box (this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray.[0]) :?&gt; CustomTextAnimationFactory)
        </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory.basicColor &lt;- basicColor
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo.setWidth(JR.d2i(float ((float32 (float32 (</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory.getWidth())) / scale))))
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo.setHeight((</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory.getHeight()))
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_jAnon3(this, </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory, scale, NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance()))
        let mutable animationInterfaceFactoryInterfaceComposite5 : AnimationInterfaceFactoryInterfaceComposite = (box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INSTRUCTION1B_ANIMATION_NAME)) :?&gt; AnimationInterfaceFactoryInterfaceComposite)
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- (box (animationInterfaceFactoryInterfaceComposite5.getAnimationInterfaceFactoryInterfaceArray()) :?&gt; AnimationInterfaceFactoryInterface[])
        let mutable baseAnimationInterfaceFactoryInterfaceComposite5 : BaseAnimationInterfaceFactoryInterfaceComposite = ((box (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME)) :?&gt; BaseAnimationInterfaceFactoryInterfaceComposite))
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- (box (baseAnimationInterfaceFactoryInterfaceComposite5.getBasicAnimationInterfaceFactoryInterfaceArray()) :?&gt; BasicAnimationInterfaceFactoryInterface[])
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.INSTRUCTION1B_RECTANGLE_NAME)
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays &lt;- this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.INSTRUCTION1B_ANIMATION_NAME)
        let mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList : BasicArrayList = (new BasicArrayListD())
        colorAsInt &lt;- this.basicColorUtil.getARGB(255, 250, 251, 133)
        basicColor &lt;- this.smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        let mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory : CustomTextAnimationFactory = (box (this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray.[0]) :?&gt; CustomTextAnimationFactory)
        </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory.basicColor &lt;- basicColor
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo.setWidth(JR.d2i(float ((float32 (float32 (</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory.getWidth())) / scale))))
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo.setHeight((</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory.getHeight()))
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_jAnon4(this, </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory, scale, NullAnimationFactory.getFactoryInstance(), this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList, this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList, ([| this.globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface |] : Group[]), </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance()))
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        ()


[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_jAnon1 =
    inherit GDCustomGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] val mutable jc_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory : CustomTextAnimationFactory
    [&lt;DefaultValue(false)&gt;] val mutable jc_scale : float32
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, jc_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory: CustomTextAnimationFactory, jc_scale: float32, ja1: AnimationInterfaceFactoryInterface, ja2: BasicArrayList, ja3: BasicArrayList, ja4: Group[], ja5: BasicArrayList, ja6: AnimationInterfaceFactoryInterface[], ja7: BasicAnimationInterfaceFactoryInterface[], ja8: Rectangle, ja9: Rectangle[][], ja10: GDAnimationBehaviorBaseFactory) as this =
        { inherit GDCustomGameLayerFactory(ja1, ja2, ja3, ja4, ja5, ja6, ja7, ja8, ja9, ja10) }
        then
            this.jouter &lt;- jouter
            this.jc_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory &lt;- jc_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory
            this.jc_scale &lt;- jc_scale
            this.pointFactory &lt;- PointFactory.getInstance()
            ()
    override this.init(gdObject: GDObject, scaleX: float32, scaleY: float32) : Rectangle =
        let mutable customTextAnimationFactory : CustomTextAnimationFactory = (box (this.animationInterfaceFactoryInterfaceArray.[0]) :?&gt; CustomTextAnimationFactory)
        gdObject.width &lt;- JR.d2i(float ((float32 (float32 (this.jc_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory.getWidth())) / this.jc_scale)))
        gdObject.height &lt;- (customTextAnimationFactory.getHeight())
        let mutable rectangle : Rectangle = (new Rectangle(this.pointFactory.ZERO_ZERO, (this.layerInfo.getWidth()), (this.layerInfo.getHeight())))
        rectangle


[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_jAnon2 =
    inherit GDCustomGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] val mutable jc_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory : CustomTextAnimationFactory
    [&lt;DefaultValue(false)&gt;] val mutable jc_scale : float32
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, jc_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory: CustomTextAnimationFactory, jc_scale: float32, ja1: AnimationInterfaceFactoryInterface, ja2: BasicArrayList, ja3: BasicArrayList, ja4: Group[], ja5: BasicArrayList, ja6: AnimationInterfaceFactoryInterface[], ja7: BasicAnimationInterfaceFactoryInterface[], ja8: Rectangle, ja9: Rectangle[][], ja10: GDAnimationBehaviorBaseFactory) as this =
        { inherit GDCustomGameLayerFactory(ja1, ja2, ja3, ja4, ja5, ja6, ja7, ja8, ja9, ja10) }
        then
            this.jouter &lt;- jouter
            this.jc_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory &lt;- jc_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory
            this.jc_scale &lt;- jc_scale
            this.pointFactory &lt;- PointFactory.getInstance()
            ()
    override this.init(gdObject: GDObject, scaleX: float32, scaleY: float32) : Rectangle =
        let mutable customTextAnimationFactory : CustomTextAnimationFactory = (box (this.animationInterfaceFactoryInterfaceArray.[0]) :?&gt; CustomTextAnimationFactory)
        gdObject.width &lt;- JR.d2i(float ((float32 (float32 (this.jc_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory.getWidth())) / this.jc_scale)))
        gdObject.height &lt;- (customTextAnimationFactory.getHeight())
        let mutable rectangle : Rectangle = (new Rectangle(this.pointFactory.ZERO_ZERO, (this.layerInfo.getWidth()), (this.layerInfo.getHeight())))
        rectangle


[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_jAnon3 =
    inherit GDCustomGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] val mutable jc_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory : CustomTextAnimationFactory
    [&lt;DefaultValue(false)&gt;] val mutable jc_scale : float32
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, jc_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory: CustomTextAnimationFactory, jc_scale: float32, ja1: AnimationInterfaceFactoryInterface, ja2: BasicArrayList, ja3: BasicArrayList, ja4: Group[], ja5: BasicArrayList, ja6: AnimationInterfaceFactoryInterface[], ja7: BasicAnimationInterfaceFactoryInterface[], ja8: Rectangle, ja9: Rectangle[][], ja10: GDAnimationBehaviorBaseFactory) as this =
        { inherit GDCustomGameLayerFactory(ja1, ja2, ja3, ja4, ja5, ja6, ja7, ja8, ja9, ja10) }
        then
            this.jouter &lt;- jouter
            this.jc_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory &lt;- jc_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory
            this.jc_scale &lt;- jc_scale
            this.pointFactory &lt;- PointFactory.getInstance()
            ()
    override this.init(gdObject: GDObject, scaleX: float32, scaleY: float32) : Rectangle =
        let mutable customTextAnimationFactory : CustomTextAnimationFactory = (box (this.animationInterfaceFactoryInterfaceArray.[0]) :?&gt; CustomTextAnimationFactory)
        gdObject.width &lt;- JR.d2i(float ((float32 (float32 (this.jc_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory.getWidth())) / this.jc_scale)))
        gdObject.height &lt;- (customTextAnimationFactory.getHeight())
        let mutable rectangle : Rectangle = (new Rectangle(this.pointFactory.ZERO_ZERO, (this.layerInfo.getWidth()), (this.layerInfo.getHeight())))
        rectangle


[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_jAnon4 =
    inherit GDCustomGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] val mutable jc_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory : CustomTextAnimationFactory
    [&lt;DefaultValue(false)&gt;] val mutable jc_scale : float32
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, jc_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory: CustomTextAnimationFactory, jc_scale: float32, ja1: AnimationInterfaceFactoryInterface, ja2: BasicArrayList, ja3: BasicArrayList, ja4: Group[], ja5: BasicArrayList, ja6: AnimationInterfaceFactoryInterface[], ja7: BasicAnimationInterfaceFactoryInterface[], ja8: Rectangle, ja9: Rectangle[][], ja10: GDAnimationBehaviorBaseFactory) as this =
        { inherit GDCustomGameLayerFactory(ja1, ja2, ja3, ja4, ja5, ja6, ja7, ja8, ja9, ja10) }
        then
            this.jouter &lt;- jouter
            this.jc_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory &lt;- jc_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory
            this.jc_scale &lt;- jc_scale
            this.pointFactory &lt;- PointFactory.getInstance()
            ()
    override this.init(gdObject: GDObject, scaleX: float32, scaleY: float32) : Rectangle =
        let mutable customTextAnimationFactory : CustomTextAnimationFactory = (box (this.animationInterfaceFactoryInterfaceArray.[0]) :?&gt; CustomTextAnimationFactory)
        gdObject.width &lt;- JR.d2i(float ((float32 (float32 (this.jc_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory.getWidth())) / this.jc_scale)))
        gdObject.height &lt;- (customTextAnimationFactory.getHeight())
        let mutable rectangle : Rectangle = (new Rectangle(this.pointFactory.ZERO_ZERO, (this.layerInfo.getWidth()), (this.layerInfo.getHeight())))
        rectangle


</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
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
<xsl:variable name="name16" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
