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
type GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory =
    inherit BaseResourceAnimationInterfaceFactoryInterfaceFactory
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable specialAnimationResources : GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources
    [&lt;DefaultValue(false)&gt;] val mutable scale : float32
    [&lt;DefaultValue(false)&gt;] val mutable halfScale : float32
    [&lt;DefaultValue(false)&gt;] val mutable scaleTouchButtons : float32
    [&lt;DefaultValue(false)&gt;] val mutable animationScale : int
    [&lt;DefaultValue(false)&gt;] val mutable NaN : int
    [&lt;DefaultValue(false)&gt;] val mutable angleIncrement : int16
    [&lt;DefaultValue(false)&gt;] val mutable sequenceArray : int[]
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitDone then
            GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() : unit =
        this.stringUtil &lt;- StringUtil.getInstance()
        this.pointFactory &lt;- PointFactory.getInstance()
        this.specialAnimationResources &lt;- GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.getInstance()
        this.scale &lt;- GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.getInstance().scale
        this.halfScale &lt;- (this.scale) / float32 (2.0f)
        this.scaleTouchButtons &lt;- 1.0f
        this.animationScale &lt;- 1
        this.NaN &lt;- 0
        this.angleIncrement &lt;- (1s)
        this.sequenceArray &lt;- ([| -1 |] : int[])
        ()
    
    new () as this =
        { inherit BaseResourceAnimationInterfaceFactoryInterfaceFactory("Game Image Animations", StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable()) }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    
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
                let mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
                this.add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o2"/><xsl:text>SpriteAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o3"/><xsl:text>SpriteAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o4"/><xsl:text>SpriteAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o5"/><xsl:text>SpriteAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o6"/><xsl:text>SpriteAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o7"/><xsl:text>SpriteAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o8"/><xsl:text>SpriteAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o9"/><xsl:text>SpriteAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o10"/><xsl:text>TextObjectAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o11"/><xsl:text>TextObjectAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o12"/><xsl:text>SpriteAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o13"/><xsl:text>SpriteAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o14"/><xsl:text>TextObjectAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o15"/><xsl:text>TextObjectAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o16"/><xsl:text>SpriteAnimations(imageCache)
                (new GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.getHashtable(), this.getRectangleHashtable(), this.getRectangleArrayOfArraysHashtable())).init(-1)
            with jex -&gt;
                match JR.throwable(jex) with
                | :? JException as e -&gt;
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
                | _ -&gt; reraise ()
            base.init(level)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray : Image[] = (box (imageCache.getHashtableP().get(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)) :?&gt; Image[])
        if (JR.same(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray, null)) then
            raise ((new JException("</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)")))
        else
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        let mutable </xsl:text><xsl:value-of select="$o1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new LazyImageRotationAnimationFactory(1, 0, (new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray.[0], </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray.[0].getWidth(), </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray.[0].getHeight(), this.angleIncrement, (new IndexedAnimationBehaviorFactory(</xsl:text><xsl:choose><xsl:when test="$scene/objects[1]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[1]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>L)), true)))) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o1"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray.[0].getHeight(), </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray.[0].getHeight()))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o1"/><xsl:text>LayerInfo)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o2"/><xsl:text>SpriteAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray : Image[] = (box (imageCache.getHashtableP().get(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)) :?&gt; Image[])
        if (JR.same(</xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray, null)) then
            raise ((new JException("</xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)")))
        else
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        let mutable </xsl:text><xsl:value-of select="$o2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new LazyImageRotationAnimationFactory(1, 1, (new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray.[0], </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray.[0].getWidth(), </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray.[0].getHeight(), this.angleIncrement, (new IndexedAnimationBehaviorFactory(</xsl:text><xsl:choose><xsl:when test="$scene/objects[2]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[2]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>L)), true)))) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o2"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray.[0].getHeight(), </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray.[0].getHeight()))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o2"/><xsl:text>LayerInfo)
        let mutable rectangleArrayOfArrays : Rectangle[][] = (JR.newArray2&lt;Rectangle&gt;(1, 360))
        let mutable hackScale : float32 = this.scale
        let mutable Invader21CollisionMask : Rectangle = (new Rectangle(this.pointFactory.createXY(JR.d2i(float ((float32 (0.0f) * hackScale))), JR.d2i(float ((float32 (0.0f) * hackScale)))), JR.d2i(float ((float32 (float32 ((48 - 0))) * hackScale))), JR.d2i(float ((float32 (float32 ((48 - 0))) * hackScale)))))
        let mutable index2 : int = 0
        while index2 &lt; 1 do
            let mutable index : int = 0
            while index &lt; 360 do
                rectangleArrayOfArrays.[index2].[index] &lt;- Invader21CollisionMask
                index &lt;- index + 1
            index2 &lt;- index2 + 1
        this.addRectangleArrayOfArrays(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o3"/><xsl:text>SpriteAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray : Image[] = (box (imageCache.getHashtableP().get(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)) :?&gt; Image[])
        if (JR.same(</xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray, null)) then
            raise ((new JException("</xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)")))
        else
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        let mutable </xsl:text><xsl:value-of select="$o3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new LazyImageRotationAnimationFactory(1, 2, (new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray.[0], </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray.[0].getWidth(), </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray.[0].getHeight(), this.angleIncrement, (new IndexedAnimationBehaviorFactory(</xsl:text><xsl:choose><xsl:when test="$scene/objects[3]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[3]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>L)), true)))) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o3"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray.[0].getHeight(), </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray.[0].getHeight()))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o3"/><xsl:text>LayerInfo)
        let mutable rectangleArrayOfArrays : Rectangle[][] = (JR.newArray2&lt;Rectangle&gt;(1, 360))
        let mutable hackScale : float32 = this.scale
        let mutable Invader31CollisionMask : Rectangle = (new Rectangle(this.pointFactory.createXY(JR.d2i(float ((float32 (0.0f) * hackScale))), JR.d2i(float ((float32 (0.0f) * hackScale)))), JR.d2i(float ((float32 (float32 ((48 - 0))) * hackScale))), JR.d2i(float ((float32 (float32 ((48 - 0))) * hackScale)))))
        let mutable index2 : int = 0
        while index2 &lt; 1 do
            let mutable index : int = 0
            while index &lt; 360 do
                rectangleArrayOfArrays.[index2].[index] &lt;- Invader31CollisionMask
                index &lt;- index + 1
            index2 &lt;- index2 + 1
        this.addRectangleArrayOfArrays(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o4"/><xsl:text>SpriteAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray : Image[] = (box (imageCache.getHashtableP().get(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)) :?&gt; Image[])
        if (JR.same(</xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray, null)) then
            raise ((new JException("</xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)")))
        else
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        let mutable </xsl:text><xsl:value-of select="$o4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new LazyImageRotationAnimationFactory(1, 3, (new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray.[0], </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray.[0].getWidth(), </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray.[0].getHeight(), this.angleIncrement, (new IndexedAnimationBehaviorFactory(</xsl:text><xsl:choose><xsl:when test="$scene/objects[4]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[4]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>L)), true)))) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o4"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray.[0].getWidth(), </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray.[0].getHeight()))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o4"/><xsl:text>LayerInfo)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o5"/><xsl:text>SpriteAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray : Image[] = (box (imageCache.getHashtableP().get(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)) :?&gt; Image[])
        if (JR.same(</xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray, null)) then
            raise ((new JException("</xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)")))
        else
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        let mutable </xsl:text><xsl:value-of select="$o5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_jAnon1(this, 1, 4, (new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray.[0], </xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray.[0].getWidth(), </xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray.[0].getHeight(), this.angleIncrement, (new IndexedAnimationBehaviorFactory(</xsl:text><xsl:choose><xsl:when test="$scene/objects[5]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[5]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>L)), true)))) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), 1000, 600))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo)
        let mutable rectangleArrayOfArrays : Rectangle[][] = (JR.newArray2&lt;Rectangle&gt;(1, 360))
        let mutable autoScale : float32 = 1.0f
        let mutable newX : float32 = ((float32 (float32 (</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo.getWidth())) * 1.44f) - float32 (float32 (</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo.getWidth()))) / float32 (2.0f)
        let mutable newY : float32 = ((float32 (float32 (</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo.getHeight())) * 1.44f) - float32 (float32 (</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo.getHeight()))) / float32 (2.0f)
        let mutable BackgroundRotationCollisionMask : Rectangle = (new Rectangle(this.pointFactory.createXY(JR.d2i(float (((newX * float32 (3.0f)) * autoScale))), JR.d2i(float (((newY * float32 (3.0f)) * autoScale)))), JR.d2i(float ((float32 (float32 (</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo.getWidth() * 3)) * autoScale))), JR.d2i(float ((float32 (float32 (</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo.getHeight() * 3)) * autoScale)))))
        let mutable index2 : int = 0
        while index2 &lt; 1 do
            let mutable index : int = 0
            while index &lt; 360 do
                rectangleArrayOfArrays.[index2].[index] &lt;- BackgroundRotationCollisionMask
                index &lt;- index + 1
            index2 &lt;- index2 + 1
        this.addRectangleArrayOfArrays(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o6"/><xsl:text>SpriteAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray : Image[] = (box (imageCache.getHashtableP().get(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)) :?&gt; Image[])
        if (JR.same(</xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray, null)) then
            raise ((new JException("</xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)")))
        else
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        let mutable </xsl:text><xsl:value-of select="$o6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new LazyImageRotationAnimationFactory(1, 5, (new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray.[0], </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray.[0].getWidth(), </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray.[0].getHeight(), this.angleIncrement, (new IndexedAnimationBehaviorFactory(</xsl:text><xsl:choose><xsl:when test="$scene/objects[6]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[6]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>L)), true)))) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o6"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray.[0].getHeight(), </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray.[0].getHeight()))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o6"/><xsl:text>LayerInfo)
        let mutable rectangleArrayOfArrays : Rectangle[][] = (JR.newArray2&lt;Rectangle&gt;(1, 360))
        let mutable hackScale : float32 = this.scale
        let mutable Bullet1CollisionMask : Rectangle = (new Rectangle(this.pointFactory.createXY(JR.d2i(float ((float32 (0.0f) * hackScale))), JR.d2i(float ((float32 (0.0f) * hackScale)))), JR.d2i(float ((float32 (float32 ((8 - 0))) * hackScale))), JR.d2i(float ((float32 (float32 ((8 - 0))) * hackScale)))))
        let mutable index2 : int = 0
        while index2 &lt; 1 do
            let mutable index : int = 0
            while index &lt; 360 do
                rectangleArrayOfArrays.[index2].[index] &lt;- Bullet1CollisionMask
                index &lt;- index + 1
            index2 &lt;- index2 + 1
        this.addRectangleArrayOfArrays(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o7"/><xsl:text>SpriteAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray : Image[] = (box (imageCache.getHashtableP().get(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)) :?&gt; Image[])
        if (JR.same(</xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray, null)) then
            raise ((new JException("</xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)")))
        else
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        let mutable </xsl:text><xsl:value-of select="$o7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new LazyImageRotationAnimationFactory(1, 6, (new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray.[0], </xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray.[0].getWidth(), </xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray.[0].getHeight(), this.angleIncrement, (new IndexedAnimationBehaviorFactory(</xsl:text><xsl:choose><xsl:when test="$scene/objects[7]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[7]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>L)), true)))) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), 128, 128))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo)
        let mutable rectangleArrayOfArrays : Rectangle[][] = (JR.newArray2&lt;Rectangle&gt;(1, 360))
        let mutable autoScale : float32 = 1.0f
        let mutable newX : float32 = ((float32 (float32 (</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo.getWidth())) * 1.44f) - float32 (float32 (</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo.getWidth()))) / float32 (2.0f)
        let mutable newY : float32 = ((float32 (float32 (</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo.getHeight())) * 1.44f) - float32 (float32 (</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo.getHeight()))) / float32 (2.0f)
        let mutable LeftRotationCollisionMask : Rectangle = (new Rectangle(this.pointFactory.createXY(JR.d2i(float (((newX * float32 (3.0f)) * autoScale))), JR.d2i(float (((newY * float32 (3.0f)) * autoScale)))), JR.d2i(float ((float32 (float32 (</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo.getWidth() * 3)) * autoScale))), JR.d2i(float ((float32 (float32 (</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo.getHeight() * 3)) * autoScale)))))
        let mutable index2 : int = 0
        while index2 &lt; 1 do
            let mutable index : int = 0
            while index &lt; 360 do
                rectangleArrayOfArrays.[index2].[index] &lt;- LeftRotationCollisionMask
                index &lt;- index + 1
            index2 &lt;- index2 + 1
        this.addRectangleArrayOfArrays(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o8"/><xsl:text>SpriteAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray : Image[] = (box (imageCache.getHashtableP().get(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)) :?&gt; Image[])
        if (JR.same(</xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray, null)) then
            raise ((new JException("</xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)")))
        else
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        let mutable </xsl:text><xsl:value-of select="$o8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new LazyImageRotationAnimationFactory(1, 7, (new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray.[0], </xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray.[0].getWidth(), </xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray.[0].getHeight(), this.angleIncrement, (new IndexedAnimationBehaviorFactory(</xsl:text><xsl:choose><xsl:when test="$scene/objects[8]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[8]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>L)), true)))) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o8"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), 128, 128))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o8"/><xsl:text>LayerInfo)
        let mutable rectangleArrayOfArrays : Rectangle[][] = (JR.newArray2&lt;Rectangle&gt;(1, 360))
        let mutable hackScale : float32 = this.scale
        let mutable Right1CollisionMask : Rectangle = (new Rectangle(this.pointFactory.createXY(JR.d2i(float ((float32 (0.0f) * hackScale))), JR.d2i(float ((float32 (0.0f) * hackScale)))), JR.d2i(float ((float32 (float32 ((512 - 0))) * hackScale))), JR.d2i(float ((float32 (float32 ((512 - 0))) * hackScale)))))
        let mutable index2 : int = 0
        while index2 &lt; 1 do
            let mutable index : int = 0
            while index &lt; 360 do
                rectangleArrayOfArrays.[index2].[index] &lt;- Right1CollisionMask
                index &lt;- index + 1
            index2 &lt;- index2 + 1
        this.addRectangleArrayOfArrays(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o9"/><xsl:text>SpriteAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray : Image[] = (box (imageCache.getHashtableP().get(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)) :?&gt; Image[])
        if (JR.same(</xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray, null)) then
            raise ((new JException("</xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)")))
        else
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        let mutable </xsl:text><xsl:value-of select="$o9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new LazyImageRotationAnimationFactory(1, 8, (new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray.[0], </xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray.[0].getWidth(), </xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray.[0].getHeight(), this.angleIncrement, (new IndexedAnimationBehaviorFactory(</xsl:text><xsl:choose><xsl:when test="$scene/objects[9]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[9]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>L)), true)))) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), 128, 128))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo)
        let mutable rectangleArrayOfArrays : Rectangle[][] = (JR.newArray2&lt;Rectangle&gt;(1, 360))
        let mutable autoScale : float32 = 1.0f
        let mutable newX : float32 = ((float32 (float32 (</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo.getWidth())) * 1.44f) - float32 (float32 (</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo.getWidth()))) / float32 (2.0f)
        let mutable newY : float32 = ((float32 (float32 (</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo.getHeight())) * 1.44f) - float32 (float32 (</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo.getHeight()))) / float32 (2.0f)
        let mutable FireRotationCollisionMask : Rectangle = (new Rectangle(this.pointFactory.createXY(JR.d2i(float (((newX * float32 (3.0f)) * autoScale))), JR.d2i(float (((newY * float32 (3.0f)) * autoScale)))), JR.d2i(float ((float32 (float32 (</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo.getWidth() * 3)) * autoScale))), JR.d2i(float ((float32 (float32 (</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo.getHeight() * 3)) * autoScale)))))
        let mutable index2 : int = 0
        while index2 &lt; 1 do
            let mutable index : int = 0
            while index &lt; 360 do
                rectangleArrayOfArrays.[index2].[index] &lt;- FireRotationCollisionMask
                index &lt;- index + 1
            index2 &lt;- index2 + 1
        this.addRectangleArrayOfArrays(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o10"/><xsl:text>TextObjectAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o10"/><xsl:text>TextAnimationSize : int = ((20 * 3) / 2)
        let mutable </xsl:text><xsl:value-of select="$o10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new CustomTextAnimationFactory("SCORE:", </xsl:text><xsl:value-of select="$o10"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o10,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o10,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o10"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), (</xsl:text><xsl:value-of select="$o10"/><xsl:text>TextAnimationSize * (12 - 1)), </xsl:text><xsl:value-of select="$o10"/><xsl:text>TextAnimationSize))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o10,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o10"/><xsl:text>LayerInfo)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o11"/><xsl:text>TextObjectAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o11"/><xsl:text>TextAnimationSize : int = ((20 * 3) / 2)
        let mutable </xsl:text><xsl:value-of select="$o11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new CustomTextAnimationFactory("00000", </xsl:text><xsl:value-of select="$o11"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o11,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o11,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o11"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), (</xsl:text><xsl:value-of select="$o11"/><xsl:text>TextAnimationSize * (12 - 1)), </xsl:text><xsl:value-of select="$o11"/><xsl:text>TextAnimationSize))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o11,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o11"/><xsl:text>LayerInfo)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o12"/><xsl:text>SpriteAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray : Image[] = (box (imageCache.getHashtableP().get(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)) :?&gt; Image[])
        if (JR.same(</xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray, null)) then
            raise ((new JException("</xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)")))
        else
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        let mutable </xsl:text><xsl:value-of select="$o12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new LazyImageRotationAnimationFactory(1, 11, (new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray.[0], </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray.[0].getWidth(), </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray.[0].getHeight(), this.angleIncrement, (new IndexedAnimationBehaviorFactory(</xsl:text><xsl:choose><xsl:when test="$scene/objects[12]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[12]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>L)), true)))) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o12"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray.[0].getHeight(), </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray.[0].getHeight()))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o12"/><xsl:text>LayerInfo)
        let mutable rectangleArrayOfArrays : Rectangle[][] = (JR.newArray2&lt;Rectangle&gt;(1, 360))
        let mutable hackScale : float32 = this.scale
        let mutable UFO1CollisionMask : Rectangle = (new Rectangle(this.pointFactory.createXY(JR.d2i(float ((float32 (0.0f) * hackScale))), JR.d2i(float ((float32 (0.0f) * hackScale)))), JR.d2i(float ((float32 (float32 ((64 - 0))) * hackScale))), JR.d2i(float ((float32 (float32 ((64 - 0))) * hackScale)))))
        let mutable index2 : int = 0
        while index2 &lt; 1 do
            let mutable index : int = 0
            while index &lt; 360 do
                rectangleArrayOfArrays.[index2].[index] &lt;- UFO1CollisionMask
                index &lt;- index + 1
            index2 &lt;- index2 + 1
        this.addRectangleArrayOfArrays(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o13"/><xsl:text>SpriteAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray : Image[] = (box (imageCache.getHashtableP().get(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)) :?&gt; Image[])
        if (JR.same(</xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray, null)) then
            raise ((new JException("</xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)")))
        else
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        let mutable </xsl:text><xsl:value-of select="$o13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new LazyImageRotationAnimationFactory(1, 12, (new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray.[0], </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray.[0].getWidth(), </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray.[0].getHeight(), this.angleIncrement, (new IndexedAnimationBehaviorFactory(</xsl:text><xsl:choose><xsl:when test="$scene/objects[13]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[13]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>L)), true)))) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o13"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray.[0].getHeight(), </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray.[0].getHeight()))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o13"/><xsl:text>LayerInfo)
        let mutable rectangleArrayOfArrays : Rectangle[][] = (JR.newArray2&lt;Rectangle&gt;(1, 360))
        let mutable hackScale : float32 = this.scale
        let mutable Bomb1CollisionMask : Rectangle = (new Rectangle(this.pointFactory.createXY(JR.d2i(float ((float32 (0.0f) * hackScale))), JR.d2i(float ((float32 (0.0f) * hackScale)))), JR.d2i(float ((float32 (float32 ((16 - 0))) * hackScale))), JR.d2i(float ((float32 (float32 ((16 - 0))) * hackScale)))))
        let mutable index2 : int = 0
        while index2 &lt; 1 do
            let mutable index : int = 0
            while index &lt; 360 do
                rectangleArrayOfArrays.[index2].[index] &lt;- Bomb1CollisionMask
                index &lt;- index + 1
            index2 &lt;- index2 + 1
        this.addRectangleArrayOfArrays(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o14"/><xsl:text>TextObjectAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o14"/><xsl:text>TextAnimationSize : int = ((20 * 3) / 2)
        let mutable </xsl:text><xsl:value-of select="$o14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new CustomTextAnimationFactory("24", </xsl:text><xsl:value-of select="$o14"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o14,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o14,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o14"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), (</xsl:text><xsl:value-of select="$o14"/><xsl:text>TextAnimationSize * (12 - 1)), </xsl:text><xsl:value-of select="$o14"/><xsl:text>TextAnimationSize))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o14,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o14"/><xsl:text>LayerInfo)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o15"/><xsl:text>TextObjectAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o15"/><xsl:text>TextAnimationSize : int = ((20 * 3) / 2)
        let mutable </xsl:text><xsl:value-of select="$o15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new CustomTextAnimationFactory("Text", </xsl:text><xsl:value-of select="$o15"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o15,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o15,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o15"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), (</xsl:text><xsl:value-of select="$o15"/><xsl:text>TextAnimationSize * (12 - 1)), </xsl:text><xsl:value-of select="$o15"/><xsl:text>TextAnimationSize))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o15,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o15"/><xsl:text>LayerInfo)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o16"/><xsl:text>SpriteAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray : Image[] = (box (imageCache.getHashtableP().get(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)) :?&gt; Image[])
        if (JR.same(</xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray, null)) then
            raise ((new JException("</xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)")))
        else
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        let mutable </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new LazyImageRotationAnimationFactory(1, 15, (new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray.[0], </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray.[0].getWidth(), </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray.[0].getHeight(), this.angleIncrement, (new IndexedAnimationBehaviorFactory(</xsl:text><xsl:choose><xsl:when test="$scene/objects[16]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[16]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>L)), true)))) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o16"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray.[0].getHeight(), </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray.[0].getHeight()))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>LayerInfo)
        let mutable rectangleArrayOfArrays : Rectangle[][] = (JR.newArray2&lt;Rectangle&gt;(1, 360))
        let mutable hackScale : float32 = this.scale
        let mutable Base1CollisionMask : Rectangle = (new Rectangle(this.pointFactory.createXY(JR.d2i(float ((float32 (0.0f) * hackScale))), JR.d2i(float ((float32 (0.0f) * hackScale)))), JR.d2i(float ((float32 (float32 ((5 - 0))) * hackScale))), JR.d2i(float ((float32 (float32 ((8 - 0))) * hackScale)))))
        let mutable index2 : int = 0
        while index2 &lt; 1 do
            let mutable index : int = 0
            while index &lt; 360 do
                rectangleArrayOfArrays.[index2].[index] &lt;- Base1CollisionMask
                index &lt;- index + 1
            index2 &lt;- index2 + 1
        this.addRectangleArrayOfArrays(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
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
        ()


[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_jAnon1 =
    inherit LazyImageRotationAnimationFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    new (jouter: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, ja1: int, ja2: int, ja3: BaseImageAnimationFactory) as this =
        { inherit LazyImageRotationAnimationFactory(ja1, ja2, ja3) }
        then
            this.jouter &lt;- jouter
            ()
    override this.setInitialScale(scaleProperties: ScaleProperties) : unit =
        let mutable scaleProperties1 : ScaleProperties = (new ScaleProperties())
        scaleProperties1.shouldScale &lt;- scaleProperties.shouldScale
        scaleProperties1.scaleX &lt;- (scaleProperties.scaleX * float32 (116.0f)) / float32 (100.0f)
        scaleProperties1.scaleY &lt;- (scaleProperties.scaleY * float32 (116.0f)) / float32 (100.0f)
        scaleProperties1.scaleWidth &lt;- (scaleProperties.scaleWidth * 116) / 100
        scaleProperties1.scaleHeight &lt;- (scaleProperties.scaleHeight * 116) / 100
        base.setInitialScale(scaleProperties1)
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
type GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory =
    inherit BaseResourceAnimationInterfaceFactoryInterfaceFactory
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable specialAnimationResources : GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources
    [&lt;DefaultValue(false)&gt;] val mutable scale : float32
    [&lt;DefaultValue(false)&gt;] val mutable halfScale : float32
    [&lt;DefaultValue(false)&gt;] val mutable scaleTouchButtons : float32
    [&lt;DefaultValue(false)&gt;] val mutable animationScale : int
    [&lt;DefaultValue(false)&gt;] val mutable NaN : int
    [&lt;DefaultValue(false)&gt;] val mutable angleIncrement : int16
    [&lt;DefaultValue(false)&gt;] val mutable sequenceArray : int[]
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitDone then
            GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() : unit =
        this.stringUtil &lt;- StringUtil.getInstance()
        this.pointFactory &lt;- PointFactory.getInstance()
        this.specialAnimationResources &lt;- GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.getInstance()
        this.scale &lt;- GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.getInstance().scale
        this.halfScale &lt;- (this.scale) / float32 (2.0f)
        this.scaleTouchButtons &lt;- GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f)
        this.animationScale &lt;- 1
        this.NaN &lt;- 0
        this.angleIncrement &lt;- (1s)
        this.sequenceArray &lt;- ([| -1 |] : int[])
        ()
    
    new () as this =
        { inherit BaseResourceAnimationInterfaceFactoryInterfaceFactory("Game Image Animations", StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable()) }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    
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
                let mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
                this.add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o2"/><xsl:text>TextObjectAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o3"/><xsl:text>TextObjectAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o4"/><xsl:text>TextObjectAnimations(imageCache)
                this.add</xsl:text><xsl:value-of select="$o5"/><xsl:text>TextObjectAnimations(imageCache)
                (new GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.getHashtable(), this.getRectangleHashtable(), this.getRectangleArrayOfArraysHashtable())).init(-1)
            with jex -&gt;
                match JR.throwable(jex) with
                | :? JException as e -&gt;
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
                | _ -&gt; reraise ()
            base.init(level)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray : Image[] = (box (imageCache.getHashtableP().get(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)) :?&gt; Image[])
        if (JR.same(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray, null)) then
            raise ((new JException("</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)")))
        else
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        let mutable </xsl:text><xsl:value-of select="$o1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_jAnon1(this, 2, 0, (new AllBinaryJ2SEImageRotationAnimationFactory(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray.[0], </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray.[0].getWidth(), </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray.[0].getHeight(), this.angleIncrement, (new IndexedAnimationBehaviorFactory(</xsl:text><xsl:choose><xsl:when test="$scene/objects[1]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[1]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>L)), true)))) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new BaseAnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o1"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), 1077, 557))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o1"/><xsl:text>LayerInfo)
        let mutable rectangleArrayOfArrays : Rectangle[][] = (JR.newArray2&lt;Rectangle&gt;(1, 360))
        let mutable hackScale : float32 = this.scale
        let mutable Background1CollisionMask : Rectangle = (new Rectangle(this.pointFactory.createXY(JR.d2i(float ((float32 (0.0f) * hackScale))), JR.d2i(float ((float32 (0.0f) * hackScale)))), JR.d2i(float ((float32 (float32 ((2250 - 0))) * hackScale))), JR.d2i(float ((float32 (float32 ((1500 - 0))) * hackScale)))))
        let mutable index2 : int = 0
        while index2 &lt; 1 do
            let mutable index : int = 0
            while index &lt; 360 do
                rectangleArrayOfArrays.[index2].[index] &lt;- Background1CollisionMask
                index &lt;- index + 1
            index2 &lt;- index2 + 1
        this.addRectangleArrayOfArrays(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o2"/><xsl:text>TextObjectAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o2"/><xsl:text>TextAnimationSize : int = ((34 * 3) / 2)
        let mutable </xsl:text><xsl:value-of select="$o2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new CustomTextAnimationFactory("Mini Space Invaders", </xsl:text><xsl:value-of select="$o2"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new BaseAnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o2"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), (</xsl:text><xsl:value-of select="$o2"/><xsl:text>TextAnimationSize * (12 - 1)), </xsl:text><xsl:value-of select="$o2"/><xsl:text>TextAnimationSize))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o2"/><xsl:text>LayerInfo)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o3"/><xsl:text>TextObjectAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o3"/><xsl:text>TextAnimationSize : int = ((20 * 3) / 2)
        let mutable </xsl:text><xsl:value-of select="$o3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new CustomTextAnimationFactory("Desktop - Left, Right to move base, Ctrl or Space to Fire. ", </xsl:text><xsl:value-of select="$o3"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new BaseAnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o3"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), (</xsl:text><xsl:value-of select="$o3"/><xsl:text>TextAnimationSize * (12 - 1)), </xsl:text><xsl:value-of select="$o3"/><xsl:text>TextAnimationSize))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o3"/><xsl:text>LayerInfo)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o4"/><xsl:text>TextObjectAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o4"/><xsl:text>TextAnimationSize : int = ((28 * 3) / 2)
        let mutable </xsl:text><xsl:value-of select="$o4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new CustomTextAnimationFactory("Touch or press any key to start.", </xsl:text><xsl:value-of select="$o4"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new BaseAnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o4"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), (</xsl:text><xsl:value-of select="$o4"/><xsl:text>TextAnimationSize * (12 - 1)), </xsl:text><xsl:value-of select="$o4"/><xsl:text>TextAnimationSize))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o4"/><xsl:text>LayerInfo)
        ()
    
    member this.add</xsl:text><xsl:value-of select="$o5"/><xsl:text>TextObjectAnimations(imageCache: ImageCache) : unit =
        let mutable </xsl:text><xsl:value-of select="$o5"/><xsl:text>TextAnimationSize : int = ((20 * 3) / 2)
        let mutable </xsl:text><xsl:value-of select="$o5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray : AnimationInterfaceFactoryInterface[] = ([| (new CustomTextAnimationFactory("Mobile - Use touch controls", </xsl:text><xsl:value-of select="$o5"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())) |] : AnimationInterfaceFactoryInterface[])
        let mutable </xsl:text><xsl:value-of select="$o5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray : BasicAnimationInterfaceFactoryInterface[] = (Array.zeroCreate&lt;BasicAnimationInterfaceFactoryInterface&gt; (0))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, (new AnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)))
        this.add(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, (new BaseAnimationInterfaceFactoryInterfaceComposite(</xsl:text><xsl:value-of select="$o5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)))
        let mutable </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo : Rectangle = (new Rectangle(this.pointFactory.createXY(0, 0), (</xsl:text><xsl:value-of select="$o5"/><xsl:text>TextAnimationSize * (12 - 1)), </xsl:text><xsl:value-of select="$o5"/><xsl:text>TextAnimationSize))
        this.addRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo)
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
        ()


[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_jAnon1 =
    inherit LazyImageRotationAnimationFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    new (jouter: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, ja1: int, ja2: int, ja3: BaseImageAnimationFactory) as this =
        { inherit LazyImageRotationAnimationFactory(ja1, ja2, ja3) }
        then
            this.jouter &lt;- jouter
            ()
    override this.setInitialScale(scaleProperties: ScaleProperties) : unit =
        let mutable scaleProperties1 : ScaleProperties = (new ScaleProperties())
        scaleProperties1.shouldScale &lt;- scaleProperties.shouldScale
        scaleProperties1.scaleX &lt;- (scaleProperties.scaleX * float32 (116.0f)) / float32 (100.0f)
        scaleProperties1.scaleY &lt;- (scaleProperties.scaleY * float32 (116.0f)) / float32 (100.0f)
        scaleProperties1.scaleWidth &lt;- (scaleProperties.scaleWidth * 116) / 100
        scaleProperties1.scaleHeight &lt;- (scaleProperties.scaleHeight * 116) / 100
        base.setInitialScale(scaleProperties1)
        ()</xsl:text>
</xsl:if>
</xsl:template>
</xsl:stylesheet>
