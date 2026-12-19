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
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable imageCopyUtil : ImageCopyUtil
    [&lt;DefaultValue(false)&gt;] val mutable imageScaleUtil : ImageScaleUtil
    [&lt;DefaultValue(false)&gt;] val mutable imageCache : ImageCache
    [&lt;DefaultValue(false)&gt;] val mutable gdResources : GDResources
    [&lt;DefaultValue(false)&gt;] val mutable platformAssetManager : PlatformAssetManager
    [&lt;DefaultValue(false)&gt;] val mutable animationInterfaceFactoryInterfaceFactory : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray : Image[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray : string[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray : Image[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray : string[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray : Image[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray : string[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray : Image[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray : string[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray : Image[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray : string[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray : Image[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray : string[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray : Image[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray : string[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray : Image[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray : string[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray : Image[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray : string[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray : Image[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray : string[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray : Image[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray : string[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray : Image[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray : string[]
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.jcell_instance) and set (jvalue: obj) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources() : unit =
        this.imageCopyUtil &lt;- ImageCopyUtil.getInstance()
        this.imageScaleUtil &lt;- ImageScaleUtil.getInstance()
        this.imageCache &lt;- ImageCacheFactory.getInstance()
        this.gdResources &lt;- GDResources.getInstance()
        this.platformAssetManager &lt;- PlatformAssetManager.getInstance()
        this.animationInterfaceFactoryInterfaceFactory &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
        this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList &lt;- (new BasicArrayListD())
        ()
    
    static member getInstanceOrCreate() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources =
        if (JR.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources())
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources =
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    
    abstract getEnemyWidth : createIndex: int -&gt; int
    default this.getEnemyWidth(createIndex: int) : int =
        (((box (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList.get(createIndex)) :?&gt; Image[])).[0].getWidth())
    
    abstract getEnemyHeight : createIndex: int -&gt; int
    default this.getEnemyHeight(createIndex: int) : int =
        (((box (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList.get(createIndex)) :?&gt; Image[])).[0].getHeight())
    
    abstract </xsl:text><xsl:value-of select="$name1"/><xsl:text>Width : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray.[index].getWidth()
    
    abstract </xsl:text><xsl:value-of select="$name1"/><xsl:text>Height : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray.[index].getHeight()
    
    abstract </xsl:text><xsl:value-of select="$name2"/><xsl:text>Width : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray.[index].getWidth()
    
    abstract </xsl:text><xsl:value-of select="$name2"/><xsl:text>Height : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray.[index].getHeight()
    
    abstract </xsl:text><xsl:value-of select="$name3"/><xsl:text>Width : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>Width(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray.[index].getWidth()
    
    abstract </xsl:text><xsl:value-of select="$name3"/><xsl:text>Height : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>Height(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray.[index].getHeight()
    
    abstract </xsl:text><xsl:value-of select="$name4"/><xsl:text>Width : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>Width(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray.[index].getWidth()
    
    abstract </xsl:text><xsl:value-of select="$name4"/><xsl:text>Height : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>Height(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray.[index].getHeight()
    
    abstract </xsl:text><xsl:value-of select="$name5"/><xsl:text>Width : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>Width(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray.[index].getWidth()
    
    abstract </xsl:text><xsl:value-of select="$name5"/><xsl:text>Height : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>Height(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray.[index].getHeight()
    
    abstract </xsl:text><xsl:value-of select="$name6"/><xsl:text>Width : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>Width(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray.[index].getWidth()
    
    abstract </xsl:text><xsl:value-of select="$name6"/><xsl:text>Height : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>Height(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray.[index].getHeight()
    
    abstract </xsl:text><xsl:value-of select="$name7"/><xsl:text>Width : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>Width(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray.[index].getWidth()
    
    abstract </xsl:text><xsl:value-of select="$name7"/><xsl:text>Height : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>Height(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray.[index].getHeight()
    
    abstract </xsl:text><xsl:value-of select="$name8"/><xsl:text>Width : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>Width(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray.[index].getWidth()
    
    abstract </xsl:text><xsl:value-of select="$name8"/><xsl:text>Height : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>Height(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray.[index].getHeight()
    
    abstract </xsl:text><xsl:value-of select="$name9"/><xsl:text>Width : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>Width(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray.[index].getWidth()
    
    abstract </xsl:text><xsl:value-of select="$name9"/><xsl:text>Height : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>Height(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray.[index].getHeight()
    
    abstract </xsl:text><xsl:value-of select="$name12"/><xsl:text>Width : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>Width(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray.[index].getWidth()
    
    abstract </xsl:text><xsl:value-of select="$name12"/><xsl:text>Height : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>Height(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray.[index].getHeight()
    
    abstract </xsl:text><xsl:value-of select="$name13"/><xsl:text>Width : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>Width(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray.[index].getWidth()
    
    abstract </xsl:text><xsl:value-of select="$name13"/><xsl:text>Height : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>Height(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray.[index].getHeight()
    
    abstract </xsl:text><xsl:value-of select="$name16"/><xsl:text>Width : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>Width(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray.[index].getWidth()
    
    abstract </xsl:text><xsl:value-of select="$name16"/><xsl:text>Height : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>Height(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray.[index].getHeight()
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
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
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray &lt;- ([| this.gdResources.A18_25_SPACE_SHIPS_05 |] : string[])
        let mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0 : Image = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray.[0])
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray &lt;- ([| </xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0 |] : Image[])
        ignore (hashTable.put(this.animationInterfaceFactoryInterfaceFactory.INVADER1_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray))
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray.[0].getWidth(), this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray.[0].getHeight()))
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray &lt;- ([| this.gdResources.A18_25_SPACE_SHIPS_29 |] : string[])
        let mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>Image0 : Image = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray.[0])
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray &lt;- ([| </xsl:text><xsl:value-of select="$name2"/><xsl:text>Image0 |] : Image[])
        ignore (hashTable.put(this.animationInterfaceFactoryInterfaceFactory.INVADER2_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray))
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray.[0].getWidth(), this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray.[0].getHeight()))
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray &lt;- ([| this.gdResources.A18_25_SPACE_SHIPS_44 |] : string[])
        let mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>Image0 : Image = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray.[0])
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray &lt;- ([| </xsl:text><xsl:value-of select="$name3"/><xsl:text>Image0 |] : Image[])
        ignore (hashTable.put(this.animationInterfaceFactoryInterfaceFactory.INVADER3_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray))
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray.[0].getWidth(), this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray.[0].getHeight()))
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray &lt;- ([| this.gdResources.PLAYER_18_25_SPACE_SHIPS_46 |] : string[])
        let mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>Image0 : Image = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray.[0])
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray &lt;- ([| </xsl:text><xsl:value-of select="$name4"/><xsl:text>Image0 |] : Image[])
        ignore (hashTable.put(this.animationInterfaceFactoryInterfaceFactory.SHIP_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray))
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray.[0].getWidth(), this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray.[0].getHeight()))
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray &lt;- ([| this.gdResources.BG_2 |] : string[])
        let mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>Image0 : Image = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray.[0])
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray &lt;- ([| </xsl:text><xsl:value-of select="$name5"/><xsl:text>Image0 |] : Image[])
        ignore (hashTable.put(this.animationInterfaceFactoryInterfaceFactory.BACKGROUND_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray))
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray.[0].getWidth(), this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray.[0].getHeight()))
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray &lt;- ([| this.gdResources.LASER |] : string[])
        let mutable </xsl:text><xsl:value-of select="$name6"/><xsl:text>Image0 : Image = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray.[0])
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray &lt;- ([| </xsl:text><xsl:value-of select="$name6"/><xsl:text>Image0 |] : Image[])
        ignore (hashTable.put(this.animationInterfaceFactoryInterfaceFactory.BULLET_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray))
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray.[0].getWidth(), this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray.[0].getHeight()))
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray &lt;- ([| this.gdResources.LEFT |] : string[])
        let mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>Image0 : Image = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray.[0])
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray &lt;- ([| </xsl:text><xsl:value-of select="$name7"/><xsl:text>Image0 |] : Image[])
        ignore (hashTable.put(this.animationInterfaceFactoryInterfaceFactory.LEFT_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray))
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray.[0].getWidth(), this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray.[0].getHeight()))
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray &lt;- ([| this.gdResources.RIGHT |] : string[])
        let mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>Image0 : Image = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray.[0])
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray &lt;- ([| </xsl:text><xsl:value-of select="$name8"/><xsl:text>Image0 |] : Image[])
        ignore (hashTable.put(this.animationInterfaceFactoryInterfaceFactory.RIGHT_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray))
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray.[0].getWidth(), this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray.[0].getHeight()))
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray &lt;- ([| this.gdResources.FIRE |] : string[])
        let mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>Image0 : Image = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray.[0])
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray &lt;- ([| </xsl:text><xsl:value-of select="$name9"/><xsl:text>Image0 |] : Image[])
        ignore (hashTable.put(this.animationInterfaceFactoryInterfaceFactory.FIRE_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray))
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray.[0].getWidth(), this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray.[0].getHeight()))
        this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, 0, 0))
        this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, 0, 0))
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray &lt;- ([| this.gdResources.SPACESTATION_002 |] : string[])
        let mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>Image0 : Image = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray.[0])
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray &lt;- ([| </xsl:text><xsl:value-of select="$name12"/><xsl:text>Image0 |] : Image[])
        ignore (hashTable.put(this.animationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray))
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray.[0].getWidth(), this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray.[0].getHeight()))
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray &lt;- ([| this.gdResources.BOMB |] : string[])
        let mutable </xsl:text><xsl:value-of select="$name13"/><xsl:text>Image0 : Image = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray.[0])
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray &lt;- ([| </xsl:text><xsl:value-of select="$name13"/><xsl:text>Image0 |] : Image[])
        ignore (hashTable.put(this.animationInterfaceFactoryInterfaceFactory.BOMB_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray))
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray.[0].getWidth(), this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray.[0].getHeight()))
        this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, 0, 0))
        this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, 0, 0))
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray &lt;- ([| this.gdResources.BASE |] : string[])
        let mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>Image0 : Image = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray.[0])
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray &lt;- ([| </xsl:text><xsl:value-of select="$name16"/><xsl:text>Image0 |] : Image[])
        ignore (hashTable.put(this.animationInterfaceFactoryInterfaceFactory.BASE_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray))
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray.[0].getWidth(), this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray.[0].getHeight()))
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList.add(this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray))
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList.add(this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray))
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList.add(this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray))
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
 *objectsGroupsAsString=,
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable imageCopyUtil : ImageCopyUtil
    [&lt;DefaultValue(false)&gt;] val mutable imageScaleUtil : ImageScaleUtil
    [&lt;DefaultValue(false)&gt;] val mutable imageCache : ImageCache
    [&lt;DefaultValue(false)&gt;] val mutable gdResources : GDResources
    [&lt;DefaultValue(false)&gt;] val mutable platformAssetManager : PlatformAssetManager
    [&lt;DefaultValue(false)&gt;] val mutable animationInterfaceFactoryInterfaceFactory : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray : Image[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray : string[]
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle : Rectangle
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.jcell_instance) and set (jvalue: obj) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources() : unit =
        this.imageCopyUtil &lt;- ImageCopyUtil.getInstance()
        this.imageScaleUtil &lt;- ImageScaleUtil.getInstance()
        this.imageCache &lt;- ImageCacheFactory.getInstance()
        this.gdResources &lt;- GDResources.getInstance()
        this.platformAssetManager &lt;- PlatformAssetManager.getInstance()
        this.animationInterfaceFactoryInterfaceFactory &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
        ()
    
    static member getInstanceOrCreate() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources =
        if (JR.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources())
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources =
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
    
    abstract </xsl:text><xsl:value-of select="$name1"/><xsl:text>Width : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray.[index].getWidth()
    
    abstract </xsl:text><xsl:value-of select="$name1"/><xsl:text>Height : index: int -&gt; int
    default this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height(index: int) : int =
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray.[index].getHeight()
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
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
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray &lt;- ([| this.gdResources.BG_2 |] : string[])
        let mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0 : Image = this.imageCache.getWithKey(this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray.[0])
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray &lt;- ([| </xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0 |] : Image[])
        ignore (hashTable.put(this.animationInterfaceFactoryInterfaceFactory.BACKGROUND_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray))
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray.[0].getWidth(), this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray.[0].getHeight()))
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, 0, 0))
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, 0, 0))
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, 0, 0))
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle &lt;- (new Rectangle(pointFactory.ZERO_ZERO, 0, 0))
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
