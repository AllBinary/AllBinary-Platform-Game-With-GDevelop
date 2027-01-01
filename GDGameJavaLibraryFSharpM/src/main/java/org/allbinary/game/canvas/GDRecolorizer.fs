namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDRecolorizer =
    [<DefaultValue(false)>] val mutable rules : Rule[]
    [<DefaultValue(false)>] val mutable sources : GDWorldImage[][]
    [<DefaultValue(false)>] val mutable rendered : HashMap
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDRecolorizer
    static member EMPTY with get() : GDRecolorizer = (GDRecolorizer.jclinit(); GDRecolorizer.jcell_EMPTY) and set (jvalue: GDRecolorizer) = (GDRecolorizer.jclinit(); GDRecolorizer.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDRecolorizer.jclinitDone then GDRecolorizer.jclinitRun()
    static member private jclinitRun() : unit =
        GDRecolorizer.jclinitDone <- true
        try GDRecolorizer.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDRecolorizer.jcell_EMPTY <- (new GDRecolorizer())
        ()
    member this.jfields_GDRecolorizer() : unit =
        this.rendered <- (new HashMap())
        ()
    
    new () as this =
        GDRecolorizer.jclinit()
        {  }
        then
            this.jfields_GDRecolorizer()
            this.jctor1()
    member this.jctor1() : unit =
        this.rules <- (Array.zeroCreate<Rule> (0))
        this.sources <- (JR.newArray2<GDWorldImage>(0, 0))
        ()
    
    new (previous: GDRecolorizer, sources: GDWorldImage[][], rule: Rule) as this =
        GDRecolorizer.jclinit()
        {  }
        then
            this.jfields_GDRecolorizer()
            this.jctor2(previous, sources, rule)
    member this.jctor2(previous: GDRecolorizer, sources: GDWorldImage[][], rule: Rule) : unit =
        this.sources <- sources
        this.rules <- (Array.zeroCreate<Rule> (previous.rules.Length + 1))
        JSystem.arraycopy(previous.rules, 0, this.rules, 0, previous.rules.Length)
        this.rules.[previous.rules.Length] <- rule
        ()
    
    static member apply(pixels: int[], rules: Rule[]) : unit =
        GDRecolorizer.jclinit()
        let mutable jflow = 0
        let mutable pixel : Hsl = (new Hsl(0))
        let mutable i : int = 0
        while jflow = 0 && (i < pixels.Length) do
            let mutable color : int = pixels.[i]
            if (int (uint32 (color) >>> 24)) = 0 then
                jflow <- 200001
            if jflow = 0 then
                pixel.set(color)
                let mutable j : int = rules.Length - 1
                while jflow = 0 && (j >= 0) do
                    if rules.[j].matches(pixel) then
                        pixels.[i] <- (color &&& 0xff000000) ||| rules.[j].rgb(pixel)
                        jflow <- 100002
                    if jflow = 200002 then jflow <- 0
                    if jflow = 0 then j <- j - 1
                if jflow = 100002 then jflow <- 0
            if jflow = 200001 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100001 then jflow <- 0
    
    member this.frame(animation: int, frame: int) : GDWorldImage =
        let mutable frames : GDWorldImage[] = this.sources.[JMath.max(0, JMath.min(animation, (this.sources.Length - 1)))]
        let mutable source : GDWorldImage = frames.[JMath.floorMod(frame, frames.Length)]
        if not (this.rendered.containsKey(source)) then
            let mutable image : Image = source.getSource()
            let mutable width : int = image.getWidth()
            let mutable height : int = image.getHeight()
            let mutable pixels : int[] = (Array.zeroCreate<int> (width * height))
            image.getRGB(pixels, 0, width, 0, 0, width, height)
            GDRecolorizer.apply(pixels, this.rules)
            let mutable mapped : GDWorldImage = (new GDWorldImage(image))
            mapped.setFrame(pixels)
            ignore (this.rendered.put(source, mapped))
        this.rendered.get(source)


[<AllowNullLiteral>]
type Hsl =
    [<DefaultValue(false)>] val mutable hue : float
    [<DefaultValue(false)>] val mutable saturation : float
    [<DefaultValue(false)>] val mutable lightness : float
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Hsl.jclinitDone then
            Hsl.jclinitDone <- true
            Hsl.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (color: int) as this =
        {  }
        then
            this.jctor1(color)
    member this.jctor1(color: int) : unit =
        this.set(color)
        ()
    
    member this.set(color: int) : unit =
        let mutable r : float = float (float (((color >>> 16) &&& 255))) / 255.0
        let mutable g : float = float (float (((color >>> 8) &&& 255))) / 255.0
        let mutable b : float = float (float ((color &&& 255))) / 255.0
        let mutable high : float = JMath.max(r, JMath.max(g, b))
        let mutable low : float = JMath.min(r, JMath.min(g, b))
        let mutable range : float = high - low
        this.lightness <- (high + low) / float (2.0)
        if range = float (0.0) then
            this.hue <- 0.0
            this.saturation <- 0.0
        else
            this.saturation <- range / ((if this.lightness > 0.5 then (float (2.0) - high) - low else high + low))
            if high = r then
                this.hue <- ((g - b) / range) + float (float (((if g < b then 6 else 0))))
            elif high = g then
                this.hue <- ((b - r) / range) + float (2.0)
            else
                this.hue <- ((r - g) / range) + float (4.0)
            this.hue <- this.hue / 6.0


[<AllowNullLiteral>]
type Rule =
    [<DefaultValue(false)>] val mutable from : Hsl
    [<DefaultValue(false)>] val mutable to_ : Hsl
    [<DefaultValue(false)>] val mutable hueScope : float
    [<DefaultValue(false)>] val mutable saturationScope : float
    [<DefaultValue(false)>] val mutable lightnessScope : float
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Rule.jclinitDone then
            Rule.jclinitDone <- true
            Rule.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (from: int, to_: int, hue: float, saturation: float, lightness: float) as this =
        {  }
        then
            this.jctor1(from, to_, hue, saturation, lightness)
    member this.jctor1(from: int, to_: int, hue: float, saturation: float, lightness: float) : unit =
        this.from <- (new Hsl(from))
        this.to_ <- (new Hsl(to_))
        this.hueScope <- JMath.max(0.0, (hue / float (360.0)))
        this.saturationScope <- JMath.max(0.0, (saturation / float (100.0)))
        this.lightnessScope <- JMath.max(0.0, (lightness / float (100.0)))
        ()
    
    static member clamp(value: float) : float =
        JMath.max(0.0, JMath.min(1.0, value))
    
    static member wrap(value: float) : float =
        value - JMath.floor(value)
    
    member this.matches(pixel: Hsl) : bool =
        let mutable difference : float = float (Rule.wrap((float (pixel.hue - float (this.from.hue)) + 0.5))) - 0.5
        (((this.hueScope >= 0.5) || (JMath.abs(difference) <= this.hueScope)) && (float (JMath.abs((pixel.saturation - float (this.from.saturation)))) <= this.saturationScope)) && (float (JMath.abs((pixel.lightness - float (this.from.lightness)))) <= this.lightnessScope)
    
    member this.rgb(pixel: Hsl) : int =
        let mutable hue : float = 360 * ((if pixel.saturation = float (0.0) then this.to_.hue else Rule.wrap(((pixel.hue - float (this.from.hue)) + this.to_.hue))))
        let mutable saturation : float = (if pixel.lightness > 0.999 then this.to_.saturation else Rule.clamp(((pixel.saturation + float (this.to_.saturation)) - this.from.saturation)))
        let mutable lightness : float = Rule.clamp(((pixel.lightness + float (this.to_.lightness)) - this.from.lightness))
        ((GDInstructionOperands.channel(hue, saturation, lightness, 0) <<< 16) ||| (GDInstructionOperands.channel(hue, saturation, lightness, 8) <<< 8)) ||| GDInstructionOperands.channel(hue, saturation, lightness, 4)


