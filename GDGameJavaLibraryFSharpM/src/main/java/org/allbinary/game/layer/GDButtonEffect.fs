namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDButtonEffect =
    [<DefaultValue(false)>] val mutable mode : string
    [<DefaultValue(false)>] val mutable state : string
    [<DefaultValue(false)>] val mutable target_jfield : string
    [<DefaultValue(false)>] val mutable easing : string
    [<DefaultValue(false)>] val mutable start : int64
    [<DefaultValue(false)>] val mutable duration : int64
    [<DefaultValue(false)>] val mutable from : float
    [<DefaultValue(false)>] val mutable to_ : float
    [<DefaultValue(false)>] val mutable value_jfield : float
    [<DefaultValue(false)>] val mutable color_jfield : int
    [<DefaultValue(false)>] val mutable fromColor : int
    [<DefaultValue(false)>] val mutable toColor : int
    [<DefaultValue(false)>] val mutable source : int[]
    [<DefaultValue(false)>] val mutable output : int[]
    [<DefaultValue(false)>] val mutable width_jfield : int
    [<DefaultValue(false)>] val mutable height_jfield : int
    [<DefaultValue(false)>] val mutable drawWidth : int
    [<DefaultValue(false)>] val mutable drawHeight : int
    [<DefaultValue(false)>] val mutable thickness : int
    [<DefaultValue(false)>] val mutable edge : int
    [<DefaultValue(false)>] val mutable outlined : bool
    [<DefaultValue(false)>] val mutable outline : int[]
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDButtonEffect
    static member EMPTY with get() : GDButtonEffect = (GDButtonEffect.jclinit(); GDButtonEffect.jcell_EMPTY) and set (jvalue: GDButtonEffect) = (GDButtonEffect.jclinit(); GDButtonEffect.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDButtonEffect.jclinitDone then GDButtonEffect.jclinitRun()
    static member private jclinitRun() : unit =
        GDButtonEffect.jclinitDone <- true
        try GDButtonEffect.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDButtonEffect.jcell_EMPTY <- (new GDButtonEffect())
        ()
    member this.jfields_GDButtonEffect() : unit =
        this.mode <- ""
        this.state <- ""
        this.target_jfield <- ""
        this.easing <- ""
        this.color_jfield <- 0xffffff
        this.source <- (Array.zeroCreate<int> (0))
        this.output <- (Array.zeroCreate<int> (0))
        this.outline <- (Array.zeroCreate<int> (0))
        ()
    
    new () as this =
        GDButtonEffect.jclinit()
        {  }
        then
            this.jfields_GDButtonEffect()
    
    new (mode: string, asset: string, thickness: int, outline: string) as this =
        GDButtonEffect.jclinit()
        {  }
        then
            this.jfields_GDButtonEffect()
            this.jctor2(mode, asset, thickness, outline)
    member this.jctor2(mode: string, asset: string, thickness: int, outline: string) : unit =
        let mutable jflow = 0
        this.mode <- mode
        this.thickness <- thickness
        if not (JString.isEmpty(outline)) then
            this.edge <- GDRichText.rgb(outline)
        if JString.endsWith(mode, "ButtonAnimationName") || JString.endsWith(mode, "ButtonAngleTween") then
            jflow <- 1
        if jflow = 0 then
            let mutable image : Image = GDWorldImage.load(asset)
            this.width_jfield <- image.getWidth()
            this.height_jfield <- image.getHeight()
            this.source <- (Array.zeroCreate<int> (this.width_jfield * this.height_jfield))
            image.getRGB(this.source, 0, this.width_jfield, 0, 0, this.width_jfield, this.height_jfield)
        ()
    
    member this.target() : string =
        this.target_jfield
    
    member this.value() : float =
        this.value_jfield
    
    member this.color() : int =
        this.color_jfield
    
    member this.ease(t: float) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if JString.equals("easeOutQuad", this.easing) then
            jret <- t * (float (2.0) - t)
            jflow <- 1
        if jflow = 0 then
            if JString.equals("easeInOutQuad", this.easing) then
                jret <- (if t < 0.5 then (float (2.0) * t) * t else float (1.0) - ((float (2.0) * (float (1.0) - t)) * (float (1.0) - t)))
                jflow <- 1
            if jflow = 0 then
                if JString.equals("easeOutBounce", this.easing) then
                    if t < (float (1.0) / 2.75) then
                        jret <- (7.5625 * t) * t
                        jflow <- 1
                    if jflow = 0 then
                        let mutable shift : float = (if t < (float (2.0) / 2.75) then 1.5 else (if t < (2.5 / 2.75) then 2.25 else 2.625))
                        let mutable bump : float = t - (shift / 2.75)
                        jret <- ((7.5625 * bump) * bump) + ((if shift = 1.5 then 0.75 else (if shift = 2.25 then 0.9375 else 0.984375)))
                        jflow <- 1
                if jflow = 0 then
                    jret <- t
                    jflow <- 1
        jret
    
    member this.update(layer: GDGameLayer, next: string, requested: string, now: int64, easing: string, millis: int64) : unit =
        let mutable jflow = 0
        let mutable changed : bool = not (JString.equals(next, this.state))
        if changed then
            this.duration <- (if JString.isEmpty(this.state) then int64 (0) else millis)
            this.state <- next
            this.start <- now
            this.easing <- easing
            this.target_jfield <- requested
            if JString.endsWith(this.mode, "ButtonAnimationName") then
                if (not (JString.isEmpty(requested))) && layer.gdObject.setAnimation(layer.gdObject.getAnimation(requested)) then
                    layer.resetAnimation()
                jflow <- 1
            if jflow = 0 then
                if JString.endsWith(this.mode, "ButtonColorTintTween") then
                    this.fromColor <- this.color_jfield
                    this.toColor <- GDRichText.rgb(requested)
                elif not (JString.endsWith(this.mode, "ButtonObjectEffects")) then
                    this.from <- this.value_jfield
                    this.to_ <- Double.parseDouble(requested)
        elif this.duration = int64 (0L) then
            jflow <- 1
        if jflow = 0 then
            let mutable elapsed : int64 = JMath.max(0L, (now - this.start))
            if elapsed >= this.duration then
                this.duration <- 0L
            let mutable progress : float = (if this.duration = int64 (0L) then float (1) else this.ease((float (elapsed) / float (float (this.duration)))))
            this.value_jfield <- this.from + ((this.to_ - this.from) * progress)
            if JString.endsWith(this.mode, "ButtonAngleTween") then
                layer.gdObject.setAngle(int16 (JMath.round(this.value_jfield)), layer)
                jflow <- 1
            if jflow = 0 then
                if JString.endsWith(this.mode, "ButtonScaleTween") then
                    layer.gdObject.scaleX <- float32 (this.value_jfield)
                    layer.gdObject.scaleY <- float32 (this.value_jfield)
                if JString.endsWith(this.mode, "ButtonColorTintTween") then
                    this.color_jfield <- 0
                    let mutable shift : int = 0
                    while shift <= 16 do
                        let mutable a : int = (int (uint32 (this.fromColor) >>> shift)) &&& 255
                        let mutable b : int = (int (uint32 (this.toColor) >>> shift)) &&& 255
                        this.color_jfield <- this.color_jfield ||| (int (JMath.round((float (float (a)) + (float (float ((b - a))) * progress)))) <<< shift)
                        shift <- shift + 8
                this.rasterize(layer)
        ()
    
    member this.rasterize(layer: GDGameLayer) : unit =
        let mutable jflow = 0
        if this.source.Length = 0 then
            jflow <- 1
        if jflow = 0 then
            let mutable scale : bool = JString.endsWith(this.mode, "ButtonScaleTween")
            this.drawWidth <- JMath.max(1, (if scale then int (JMath.round((float (float (this.width_jfield)) * this.value_jfield))) else layer.gdObject.width_jfield))
            this.drawHeight <- JMath.max(1, (if scale then int (JMath.round((float (float (this.height_jfield)) * this.value_jfield))) else layer.gdObject.height_jfield))
            let mutable count : int = this.drawWidth * this.drawHeight
            if this.output.Length < count then
                this.output <- (Array.zeroCreate<int> (count))
            let mutable grey : bool = JString.equals("BlackAndWhite", this.target_jfield)
            let mutable brightness : float = (if JString.endsWith(this.mode, "ButtonObjectEffectTween") then this.value_jfield else float (1))
            let mutable red : float = (float (float (((this.color_jfield >>> 16) &&& 255))) * brightness) / float (255.0)
            let mutable green : float = (float (float (((this.color_jfield >>> 8) &&& 255))) * brightness) / float (255.0)
            let mutable blue : float = (float (float ((this.color_jfield &&& 255))) * brightness) / float (255.0)
            let mutable y : int = 0
            while y < this.drawHeight do
                let mutable row : int = (JR.idiv((y * this.height_jfield), this.drawHeight)) * this.width_jfield
                let mutable x : int = 0
                while x < this.drawWidth do
                    let mutable px : int = this.source.[row + (JR.idiv((x * this.width_jfield), this.drawWidth))]
                    let mutable r : int = JMath.min(255, JR.d2i(float ((float (float (((px >>> 16) &&& 255))) * red))))
                    let mutable g : int = JMath.min(255, JR.d2i(float ((float (float (((px >>> 8) &&& 255))) * green))))
                    let mutable b : int = JMath.min(255, JR.d2i(float ((float (float ((px &&& 255))) * blue))))
                    let mutable rgb : int = (if grey then ((((r * 299) + (g * 587)) + (b * 114)) / 1000) * 0x010101 else ((r <<< 16) ||| (g <<< 8)) ||| b)
                    this.output.[(y * this.drawWidth) + x] <- (px &&& 0xff000000) ||| rgb
                    x <- x + 1
                y <- y + 1
            this.outlined <- JString.equals("Outline", this.target_jfield)
            if this.outlined then
                if this.outline.Length <> count then
                    this.outline <- (Array.zeroCreate<int> (count))
                let mutable i : int = 0
                while i < count do
                    this.outline.[i] <- (this.output.[i] &&& 0xff000000) ||| this.edge
                    i <- i + 1
    
    member this.paint(graphics: Graphics, x: int, y: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if this.output.Length = 0 then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            if this.outlined then
                let mutable step : int = 0
                while step < 16 do
                    let mutable dx : int = int (JMath.round((float (float (this.thickness)) * JMath.cos(((float (float (step)) * JMath.PI) / float (8.0))))))
                    let mutable dy : int = int (JMath.round((float (float (this.thickness)) * JMath.sin(((float (float (step)) * JMath.PI) / float (8.0))))))
                    graphics.drawRGB(this.outline, 0, this.drawWidth, (x + dx), (y + dy), this.drawWidth, this.drawHeight, true)
                    step <- step + 1
            graphics.drawRGB(this.output, 0, this.drawWidth, x, y, this.drawWidth, this.drawHeight, true)
            jret <- true
            jflow <- 1
        jret


