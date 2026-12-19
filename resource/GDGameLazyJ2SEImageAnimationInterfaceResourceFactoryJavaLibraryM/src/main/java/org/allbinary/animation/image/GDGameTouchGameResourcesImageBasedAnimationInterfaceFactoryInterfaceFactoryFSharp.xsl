<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="scene" select="/game/layouts[position()=number($GD_CURRENT_INDEX)+1]"/>
<xsl:template match="/game">
<xsl:if test="number($GD_CURRENT_INDEX)=0">
<xsl:variable name="o1" select="$scene/objects[1]/name"/>
<xsl:variable name="o2" select="$scene/objects[2]/name"/>
<xsl:variable name="o3" select="$scene/objects[3]/name"/>
<xsl:variable name="o4" select="$scene/objects[4]/name"/>
<xsl:variable name="o5" select="$scene/objects[5]/name"/>
<xsl:variable name="o6" select="$scene/objects[6]/name"/>
<xsl:variable name="o7" select="$scene/objects[7]/name"/>
<xsl:variable name="o8" select="$scene/objects[8]/name"/>
<xsl:variable name="o9" select="$scene/objects[9]/name"/>
<xsl:variable name="o10" select="$scene/objects[10]/name"/>
<xsl:variable name="o11" select="$scene/objects[11]/name"/>
<xsl:variable name="o12" select="$scene/objects[12]/name"/>
<xsl:variable name="o13" select="$scene/objects[13]/name"/>
<xsl:variable name="o14" select="$scene/objects[14]/name"/>
<xsl:variable name="o15" select="$scene/objects[15]/name"/>
<xsl:variable name="o16" select="$scene/objects[16]/name"/>
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory =
    inherit BaseResourceAnimationInterfaceFactoryInterfaceFactory
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable specialAnimationResources : GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources
    [&lt;DefaultValue(false)&gt;] val mutable scale : float32
    [&lt;DefaultValue(false)&gt;] val mutable halfScale : float32
    [&lt;DefaultValue(false)&gt;] val mutable scaleTouchButtons : float32
    [&lt;DefaultValue(false)&gt;] val mutable animationScale : int
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitDone then
            GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() : unit =
        this.pointFactory &lt;- PointFactory.getInstance()
        this.specialAnimationResources &lt;- GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.getInstance()
        this.scale &lt;- GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.getInstance().scale
        this.halfScale &lt;- (this.scale) / float32 (2.0f)
        this.scaleTouchButtons &lt;- 1.0f
        this.animationScale &lt;- 1
        ()
    
    new (hashtable: ABHashtable, rectangleHashtable: ABHashtable, rectangleArrayHashtable: ABHashtable) as this =
        { inherit BaseResourceAnimationInterfaceFactoryInterfaceFactory("Game Image Animations", hashtable, rectangleHashtable, rectangleArrayHashtable) }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    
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
                let mutable NaN : int = 0
                let mutable angleIncrement : int16 = (1s)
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
        if level = 1 then
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    
    override this.isFeature() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable features : Features = Features.getInstance()
        let mutable graphicsFeatureFactory : GraphicsFeatureFactory = GraphicsFeatureFactory.getInstance()
        let mutable openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if ((features.isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS) &amp;&amp; features.isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)) &amp;&amp; features.isDefault(openGLFeatureFactory.OPENGL)) &amp;&amp; (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) then
            jret &lt;- true
            jflow &lt;- 1
        else
            jret &lt;- false
            jflow &lt;- 1
        jret
    
    member this.addRectangles() : unit =
        ()</xsl:text>
</xsl:if>
<xsl:if test="number($GD_CURRENT_INDEX)=1">
<xsl:variable name="o1" select="$scene/objects[1]/name"/>
<xsl:variable name="o2" select="$scene/objects[2]/name"/>
<xsl:variable name="o3" select="$scene/objects[3]/name"/>
<xsl:variable name="o4" select="$scene/objects[4]/name"/>
<xsl:variable name="o5" select="$scene/objects[5]/name"/>
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory =
    inherit BaseResourceAnimationInterfaceFactoryInterfaceFactory
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable specialAnimationResources : GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources
    [&lt;DefaultValue(false)&gt;] val mutable scale : float32
    [&lt;DefaultValue(false)&gt;] val mutable halfScale : float32
    [&lt;DefaultValue(false)&gt;] val mutable scaleTouchButtons : float32
    [&lt;DefaultValue(false)&gt;] val mutable animationScale : int
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitDone then
            GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() : unit =
        this.pointFactory &lt;- PointFactory.getInstance()
        this.specialAnimationResources &lt;- GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.getInstance()
        this.scale &lt;- GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.getInstance().scale
        this.halfScale &lt;- (this.scale) / float32 (2.0f)
        this.scaleTouchButtons &lt;- GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f)
        this.animationScale &lt;- 1
        ()
    
    new (hashtable: ABHashtable, rectangleHashtable: ABHashtable, rectangleArrayHashtable: ABHashtable) as this =
        { inherit BaseResourceAnimationInterfaceFactoryInterfaceFactory("Game Image Animations", hashtable, rectangleHashtable, rectangleArrayHashtable) }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    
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
                let mutable NaN : int = 0
                let mutable angleIncrement : int16 = (1s)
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
        if level = 1 then
            jret &lt;- true
            jflow &lt;- 1
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret
    
    override this.isFeature() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable features : Features = Features.getInstance()
        let mutable graphicsFeatureFactory : GraphicsFeatureFactory = GraphicsFeatureFactory.getInstance()
        let mutable openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if ((features.isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS) &amp;&amp; features.isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)) &amp;&amp; features.isDefault(openGLFeatureFactory.OPENGL)) &amp;&amp; (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) then
            jret &lt;- true
            jflow &lt;- 1
        else
            jret &lt;- false
            jflow &lt;- 1
        jret
    
    member this.addRectangles() : unit =
        ()</xsl:text>
</xsl:if>
</xsl:template>
</xsl:stylesheet>
