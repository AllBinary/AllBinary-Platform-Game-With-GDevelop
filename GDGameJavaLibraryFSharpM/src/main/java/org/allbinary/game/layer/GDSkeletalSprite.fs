namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDSkeletalSprite =
    [<DefaultValue(false)>] val mutable fractionalMillis : float
    [<DefaultValue(false)>] val mutable horizontalAnchor : float32
    [<DefaultValue(false)>] val mutable verticalAnchor : float32
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDSkeletalSprite
    static member EMPTY with get() : GDSkeletalSprite = (GDSkeletalSprite.jclinit(); GDSkeletalSprite.jcell_EMPTY) and set (jvalue: GDSkeletalSprite) = (GDSkeletalSprite.jclinit(); GDSkeletalSprite.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_FACTORIES : HashMap
    static member FACTORIES with get() : HashMap = (GDSkeletalSprite.jclinit(); GDSkeletalSprite.jcell_FACTORIES) and set (jvalue: HashMap) = (GDSkeletalSprite.jclinit(); GDSkeletalSprite.jcell_FACTORIES <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSkeletalSprite.jclinitDone then GDSkeletalSprite.jclinitRun()
    static member private jclinitRun() : unit =
        GDSkeletalSprite.jclinitDone <- true
        try GDSkeletalSprite.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDSkeletalSprite.jcell_EMPTY <- (new GDSkeletalSprite())
        GDSkeletalSprite.jcell_FACTORIES <- (new HashMap())
        ()
    new () =
        GDSkeletalSprite.jclinit()
        {  }
    
    member this.offsetX(width: int) : int =
        JMath.round((float32 (float32 (width)) * this.horizontalAnchor))
    
    member this.offsetY(height: int) : int =
        JMath.round((float32 (float32 (height)) * this.verticalAnchor))
    
    member this.scaledMillis(elapsed: int64, speed: float32) : int64 =
        let mutable jflow = 0
        let mutable jret : int64 = Unchecked.defaultof<int64>
        if (elapsed <= int64 (0L)) || (speed = float32 (0.0f)) then
            jret <- 0L
            jflow <- 1
        if jflow = 0 then
            let mutable scaled : float = this.fractionalMillis + (float (float (elapsed)) * JMath.abs(float (speed)))
            let mutable whole : int64 = JR.d2l(float (scaled))
            this.fractionalMillis <- scaled - float (float (whole))
            jret <- whole
            jflow <- 1
        jret
    
    static member register(key: string, factory: Factory) : unit =
        GDSkeletalSprite.jclinit()
        ignore (GDSkeletalSprite.FACTORIES.put(key, factory))
        ()
    
    static member update(layer: GDGameLayer, key: string, millis: int64) : unit =
        GDSkeletalSprite.jclinit()
        let mutable jflow = 0
        if (JR.same(layer.skeleton, GDSkeletalSprite.EMPTY)) then
            let mutable factory : Factory = (box (GDSkeletalSprite.FACTORIES.get(key)) :?> Factory)
            if (JR.same(factory, null)) then
                raise ((new JIllegalStateException((JR.nn("Missing skeletal sprite factory ") + JR.nn(key)))))
            let mutable width : int = layer.gdObject.width_jfield
            let mutable height : int = layer.gdObject.height_jfield
            if (width <= 0) || (height <= 0) then
                jflow <- 1
            if jflow = 0 then
                layer.skeleton <- factory.create(width, height)
        if jflow = 0 then
            let mutable clip : string = layer.gdObject.getAnimationFromIndex(layer.gdObject.animation)
            layer.skeleton.setMixDuration(layer.gdObject.animationMixingDuration)
            let mutable pixels : int[] = layer.skeleton.advance(clip, (if layer.animationPaused then 0 else layer.skeleton.scaledMillis(millis, layer.gdObject.timeScale)))
            if pixels.Length <> 0 then
                if layer.worldImage.Length = 0 then
                    let mutable first : Image = Image.createRGBImage(pixels, layer.gdObject.width_jfield, layer.gdObject.height_jfield, true)
                    layer.worldImage <- ([| (new GDWorldImage(first)) |] : GDWorldImage[])
                layer.worldImage.[0].setFrame(pixels)
    
    abstract setMixDuration : seconds: float32 -> unit
    default this.setMixDuration(seconds: float32) : unit =
        ()
    
    abstract advance : clip: string * millis: int64 -> int[]
    default this.advance(clip: string, millis: int64) : int[] =
        (Array.zeroCreate<int> (0))


[<AllowNullLiteral>]
type Factory =
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Factory.jclinitDone then
            Factory.jclinitDone <- true
            Factory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        {  }
    
    abstract create : width: int * height: int -> GDSkeletalSprite
    default this.create(width: int, height: int) : GDSkeletalSprite =
        GDSkeletalSprite.EMPTY


[<AllowNullLiteral>]
type Texture =
    [<DefaultValue(false)>] val mutable width_jfield : int
    [<DefaultValue(false)>] val mutable height_jfield : int
    [<DefaultValue(false)>] val mutable pixels : int[]
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Texture.jclinitDone then
            Texture.jclinitDone <- true
            Texture.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (asset: string) as this =
        {  }
        then
            this.jctor1(asset)
    member this.jctor1(asset: string) : unit =
        let mutable source : Image = GDWorldImage.load(asset)
        this.width_jfield <- source.getWidth()
        this.height_jfield <- source.getHeight()
        this.pixels <- (Array.zeroCreate<int> (this.width_jfield * this.height_jfield))
        source.getRGB(this.pixels, 0, this.width_jfield, 0, 0, this.width_jfield, this.height_jfield)
        ()


