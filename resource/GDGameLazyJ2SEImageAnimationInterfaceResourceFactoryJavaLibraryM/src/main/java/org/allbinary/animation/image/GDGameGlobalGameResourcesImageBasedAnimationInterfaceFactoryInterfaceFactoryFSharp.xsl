<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="scene" select="/game/layouts[position()=number($GD_CURRENT_INDEX)+1]"/>
<xsl:template match="/game">
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *instancesAsString=,
 *)

[&lt;AllowNullLiteral&gt;]
type GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory =
    inherit BaseResourceAnimationInterfaceFactoryInterfaceFactory
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable specialAnimationResources : GDGlobalSpecialAnimationResources
    [&lt;DefaultValue(false)&gt;] val mutable scale : float32
    [&lt;DefaultValue(false)&gt;] val mutable NaN : int
    [&lt;DefaultValue(false)&gt;] val mutable angleIncrement : int16
    [&lt;DefaultValue(false)&gt;] val mutable sequenceArray : int[]
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitDone then
            GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitDone &lt;- true
            GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() : unit =
        this.pointFactory &lt;- PointFactory.getInstance()
        this.specialAnimationResources &lt;- GDGlobalSpecialAnimationResources.getInstance()
        this.scale &lt;- GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f)
        this.NaN &lt;- 0
        this.angleIncrement &lt;- (1s)
        this.sequenceArray &lt;- ([| -1 |] : int[])
        ()
    
    new () as this =
        { inherit BaseResourceAnimationInterfaceFactoryInterfaceFactory("Game Image Animations", StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable()) }
        then
            this.jfields_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    
    override this.init(level: int) : unit =
        this.init(ImageCacheFactory.getInstance(), level)
        ()
    
    abstract init : imageCache: ImageCache * level: int -&gt; unit
    default this.init(imageCache: ImageCache, level: int) : unit =
        let mutable jflow = 0
        if this.isInitialized() then
            jflow &lt;- 1
        if jflow = 0 then
            try
                ()
            with jex -&gt;
                match JR.throwable(jex) with
                | :? JException as e -&gt;
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
                | _ -&gt; reraise ()
            base.init(level)
        ()
    
    override this.isLoadingLevel(level: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        if level = ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel() then
            jret &lt;- true
            jflow &lt;- 1
        else
            jret &lt;- base.isLoadingLevel(level)
            jflow &lt;- 1
        jret
    
    override this.isFeature() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable features : Features = Features.getInstance()
        if (features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) &amp;&amp; features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS)) &amp;&amp; (not (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL))) then
            jret &lt;- true
            jflow &lt;- 1
        else
            jret &lt;- false
            jflow &lt;- 1
        jret
    
    member this.addRectangles() : unit =
        ()</xsl:text>
</xsl:template>
</xsl:stylesheet>
