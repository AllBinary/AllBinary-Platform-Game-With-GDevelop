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
 *objectsGroupsAsString=,
 *)

[&lt;AllowNullLiteral&gt;]
type GDGlobalsGDResources =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable basicColorUtil : BasicColorUtil
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable smallBasicColorCacheFactory : SmallBasicColorCacheFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable specialAnimationResources : GDGlobalSpecialAnimationResources
    [&lt;DefaultValue(false)&gt;] val mutable animationInterfaceFactoryInterfaceFactory : GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GDGlobalsGDResources.jclinit(); GDGlobalsGDResources.jcell_instance) and set (jvalue: obj) = (GDGlobalsGDResources.jclinit(); GDGlobalsGDResources.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGlobalsGDResources.jclinitDone then
            GDGlobalsGDResources.jclinitDone &lt;- true
            GDGlobalsGDResources.jclinitBody()
    static member private jclinitBody() : unit =
        GDGlobalsGDResources.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GDGlobalsGDResources() : unit =
        this.basicColorUtil &lt;- BasicColorUtil.getInstance()
        this.pointFactory &lt;- PointFactory.getInstance()
        this.smallBasicColorCacheFactory &lt;- SmallBasicColorCacheFactory.getInstance()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.specialAnimationResources &lt;- GDGlobalSpecialAnimationResources.getInstance()
        this.animationInterfaceFactoryInterfaceFactory &lt;- (new GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory())
        ()
    
    static member getInstanceOrCreate() : GDGlobalsGDResources =
        if (JR.same(GDGlobalsGDResources.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GDGlobalsGDResources.instance &lt;- (new GDGlobalsGDResources())
        (box (GDGlobalsGDResources.instance) :?&gt; GDGlobalsGDResources)
    
    static member getInstance() : GDGlobalsGDResources =
        (box (GDGlobalsGDResources.instance) :?&gt; GDGlobalsGDResources)
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GDGlobalsGDResources()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        let mutable features : Features = Features.getInstance()
        let mutable openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        let mutable isThreed : bool = false
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D) then
            isThreed &lt;- true
        this.animationInterfaceFactoryInterfaceFactory.init(-1)
        let mutable scale : float32 = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f)
        let mutable colorAsInt : int = 0
        let mutable basicColor : BasicColor = null
        let mutable size : int = 0
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        ()


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
