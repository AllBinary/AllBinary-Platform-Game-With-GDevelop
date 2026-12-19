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
 *instancesAsString=,
 *)

[&lt;AllowNullLiteral&gt;]
type GDGlobalSpecialAnimationImageResources =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable imageCopyUtil : ImageCopyUtil
    [&lt;DefaultValue(false)&gt;] val mutable imageScaleUtil : ImageScaleUtil
    [&lt;DefaultValue(false)&gt;] val mutable imageCache : ImageCache
    [&lt;DefaultValue(false)&gt;] val mutable gdResources : GDResources
    [&lt;DefaultValue(false)&gt;] val mutable animationInterfaceFactoryInterfaceFactory : GDGlobalSpecialAnimationResources
    [&lt;DefaultValue(false)&gt;] val mutable platformAssetManager : PlatformAssetManager
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GDGlobalSpecialAnimationImageResources.jclinit(); GDGlobalSpecialAnimationImageResources.jcell_instance) and set (jvalue: obj) = (GDGlobalSpecialAnimationImageResources.jclinit(); GDGlobalSpecialAnimationImageResources.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGlobalSpecialAnimationImageResources.jclinitDone then
            GDGlobalSpecialAnimationImageResources.jclinitDone &lt;- true
            GDGlobalSpecialAnimationImageResources.jclinitBody()
    static member private jclinitBody() : unit =
        GDGlobalSpecialAnimationImageResources.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GDGlobalSpecialAnimationImageResources() : unit =
        this.imageCopyUtil &lt;- ImageCopyUtil.getInstance()
        this.imageScaleUtil &lt;- ImageScaleUtil.getInstance()
        this.imageCache &lt;- ImageCacheFactory.getInstance()
        this.gdResources &lt;- GDResources.getInstance()
        this.animationInterfaceFactoryInterfaceFactory &lt;- GDGlobalSpecialAnimationResources.getInstance()
        this.platformAssetManager &lt;- PlatformAssetManager.getInstance()
        ()
    
    static member getInstanceOrCreate() : GDGlobalSpecialAnimationImageResources =
        if (JR.same(GDGlobalSpecialAnimationImageResources.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GDGlobalSpecialAnimationImageResources.instance &lt;- (new GDGlobalSpecialAnimationImageResources())
        (box (GDGlobalSpecialAnimationImageResources.instance) :?&gt; GDGlobalSpecialAnimationImageResources)
    
    static member getInstance() : GDGlobalSpecialAnimationImageResources =
        (box (GDGlobalSpecialAnimationImageResources.instance) :?&gt; GDGlobalSpecialAnimationImageResources)
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GDGlobalSpecialAnimationImageResources()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)
        let mutable pointFactory : PointFactory = PointFactory.getInstance()
        let mutable hashTable : ABHashtable = this.imageCache.getHashtableP()
        let mutable scale : float32 = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f)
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
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
