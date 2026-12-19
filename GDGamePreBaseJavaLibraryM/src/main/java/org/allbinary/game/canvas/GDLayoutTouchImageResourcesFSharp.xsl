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
 *instancesAsString=,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name1"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name2"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name3"/><xsl:text>,:</xsl:text><xsl:value-of select="$name4"/><xsl:text>,:</xsl:text><xsl:value-of select="$name5"/><xsl:text>,:</xsl:text><xsl:value-of select="$name6"/><xsl:text>,:</xsl:text><xsl:value-of select="$name7"/><xsl:text>,Below:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable imageCopyUtil : ImageCopyUtil
    [&lt;DefaultValue(false)&gt;] val mutable imageScaleUtil : ImageScaleUtil
    [&lt;DefaultValue(false)&gt;] val mutable imageCache : ImageCache
    [&lt;DefaultValue(false)&gt;] val mutable gdResources : GDResources
    [&lt;DefaultValue(false)&gt;] val mutable animationInterfaceFactoryInterfaceFactory : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.jcell_instance) and set (jvalue: obj) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources() : unit =
        this.imageCopyUtil &lt;- ImageCopyUtil.getInstance()
        this.imageScaleUtil &lt;- ImageScaleUtil.getInstance()
        this.imageCache &lt;- ImageCacheFactory.getInstance()
        this.gdResources &lt;- GDResources.getInstance()
        this.animationInterfaceFactoryInterfaceFactory &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
        ()
    
    static member getInstanceOrCreate() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources =
        if (JR.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources())
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources)
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources =
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources)
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)
        let mutable pointFactory : PointFactory = PointFactory.getInstance()
        let mutable hashTable : ABHashtable = this.imageCache.getHashtableP()
        let mutable scale : float32 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        let mutable scaleLayout : int = 1
        let mutable scaleTouchButtons : float32 = 1.0f
        let mutable size : int = 0
        ()
        ()
    
    abstract validateSprites : name: string * resourceArray: string[] * imageArray: Image[] -&gt; unit
    default this.validateSprites(name: string, resourceArray: string[], imageArray: Image[]) : unit =
        let mutable commonSeps : CommonSeps = CommonSeps.getInstance()
        let mutable size : int = imageArray.Length
        let mutable image : Image = null
        let mutable index : int = 0
        while index &lt; size do
            image &lt;- imageArray.[index]
            if (image.getWidth() &gt; image.getHeight()) &amp;&amp; ((image.getWidth() % image.getHeight()) &lt;&gt; 0) then
                this.logUtil.put((new StringMaker()).appendint(index).append(name).appendint(image.getWidth()).append(commonSeps.COLON).appendint(image.getHeight()).ToString(), this, this.commonStrings.PROCESS, (new JException()))
            index &lt;- index + 1


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *instancesAsString=,:</xsl:text><xsl:value-of select="$name9"/><xsl:text>,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,:</xsl:text><xsl:value-of select="$name10"/><xsl:text>,:</xsl:text><xsl:value-of select="$name11"/><xsl:text>,:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable imageCopyUtil : ImageCopyUtil
    [&lt;DefaultValue(false)&gt;] val mutable imageScaleUtil : ImageScaleUtil
    [&lt;DefaultValue(false)&gt;] val mutable imageCache : ImageCache
    [&lt;DefaultValue(false)&gt;] val mutable gdResources : GDResources
    [&lt;DefaultValue(false)&gt;] val mutable animationInterfaceFactoryInterfaceFactory : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.jcell_instance) and set (jvalue: obj) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources() : unit =
        this.imageCopyUtil &lt;- ImageCopyUtil.getInstance()
        this.imageScaleUtil &lt;- ImageScaleUtil.getInstance()
        this.imageCache &lt;- ImageCacheFactory.getInstance()
        this.gdResources &lt;- GDResources.getInstance()
        this.animationInterfaceFactoryInterfaceFactory &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
        ()
    
    static member getInstanceOrCreate() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources =
        if (JR.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources())
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources)
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources =
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources)
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)
        let mutable pointFactory : PointFactory = PointFactory.getInstance()
        let mutable hashTable : ABHashtable = this.imageCache.getHashtableP()
        let mutable scale : float32 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        let mutable scaleLayout : int = 1
        let mutable scaleTouchButtons : float32 = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f)
        let mutable size : int = 0
        ()
        ()
    
    abstract validateSprites : name: string * resourceArray: string[] * imageArray: Image[] -&gt; unit
    default this.validateSprites(name: string, resourceArray: string[], imageArray: Image[]) : unit =
        let mutable commonSeps : CommonSeps = CommonSeps.getInstance()
        let mutable size : int = imageArray.Length
        let mutable image : Image = null
        let mutable index : int = 0
        while index &lt; size do
            image &lt;- imageArray.[index]
            if (image.getWidth() &gt; image.getHeight()) &amp;&amp; ((image.getWidth() % image.getHeight()) &lt;&gt; 0) then
                this.logUtil.put((new StringMaker()).appendint(index).append(name).appendint(image.getWidth()).append(commonSeps.COLON).appendint(image.getHeight()).ToString(), this, this.commonStrings.PROCESS, (new JException()))
            index &lt;- index + 1


</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[4]/name"/>
<xsl:variable name="name1" select="$scene/objects[7]/name"/>
<xsl:variable name="name2" select="$scene/objects[8]/name"/>
<xsl:variable name="name3" select="$scene/objects[9]/name"/>
<xsl:variable name="name4" select="$scene/objects[14]/name"/>
<xsl:variable name="name5" select="$scene/objects[11]/name"/>
<xsl:variable name="name6" select="$scene/objects[10]/name"/>
<xsl:variable name="name7" select="$scene/objects[15]/name"/>
<xsl:variable name="name8" select="$scene/objects[5]/name"/>
<xsl:variable name="name9" select="$scene/objects[2]/name"/>
<xsl:variable name="name10" select="$scene/objects[1]/name"/>
<xsl:variable name="name11" select="$scene/objects[3]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
