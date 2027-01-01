namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDBitmapText =
    [<DefaultValue(false)>] val mutable glyphs : HashMap
    [<DefaultValue(false)>] val mutable lineHeight : int
    [<DefaultValue(false)>] val mutable wrap : int
    [<DefaultValue(false)>] val mutable atlasWidth : int
    [<DefaultValue(false)>] val mutable scale : float
    [<DefaultValue(false)>] val mutable atlas : int[]
    [<DefaultValue(false)>] val mutable pixels : int[]
    [<DefaultValue(false)>] val mutable mask : int[]
    [<DefaultValue(false)>] val mutable width_jfield : int
    [<DefaultValue(false)>] val mutable height_jfield : int
    [<DefaultValue(false)>] val mutable tint_jfield : int
    [<DefaultValue(false)>] val mutable text_jfield : string
    [<DefaultValue(false)>] val mutable recolor : bool
    [<DefaultValue(false)>] val mutable outlined : string
    [<DefaultValue(false)>] val mutable buttonThickness : int
    [<DefaultValue(false)>] val mutable buttonColor : int
    [<DefaultValue(false)>] val mutable buttonPixels : int[]
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDBitmapText
    static member EMPTY with get() : GDBitmapText = (GDBitmapText.jclinit(); GDBitmapText.jcell_EMPTY) and set (jvalue: GDBitmapText) = (GDBitmapText.jclinit(); GDBitmapText.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDBitmapText.jclinitDone then GDBitmapText.jclinitRun()
    static member private jclinitRun() : unit =
        GDBitmapText.jclinitDone <- true
        try GDBitmapText.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDBitmapText.jcell_EMPTY <- (new GDBitmapText())
        ()
    member this.jfields_GDBitmapText() : unit =
        this.glyphs <- (new HashMap())
        this.atlas <- (Array.zeroCreate<int> (0))
        this.pixels <- (Array.zeroCreate<int> (0))
        this.mask <- (Array.zeroCreate<int> (0))
        this.text_jfield <- ""
        this.recolor <- true
        this.outlined <- ""
        this.buttonPixels <- (Array.zeroCreate<int> (0))
        ()
    
    member this.buttonOutline(thickness: int, color: string) : unit =
        let mutable jflow = 0
        if (JR.same(this, GDBitmapText.EMPTY)) then
            jflow <- 1
        if jflow = 0 then
            let mutable edge : int = (if (thickness > 0) && (not (JString.isEmpty(color))) then GDRichText.rgb(color) else 0)
            if (this.buttonThickness = thickness) && (this.buttonColor = edge) then
                jflow <- 1
            if jflow = 0 then
                this.buttonThickness <- thickness
                this.buttonColor <- edge
                this.recolor <- true
    
    new () as this =
        GDBitmapText.jclinit()
        {  }
        then
            this.jfields_GDBitmapText()
    
    new (asset: string, metrics: string, scale: float, wrap: int, tint: int, initial: string) as this =
        GDBitmapText.jclinit()
        {  }
        then
            this.jfields_GDBitmapText()
            this.jctor2(asset, metrics, scale, wrap, tint, initial)
    member this.jctor2(asset: string, metrics: string, scale: float, wrap: int, tint: int, initial: string) : unit =
        let mutable image : Image = GDWorldImage.load(asset)
        this.atlasWidth <- image.getWidth()
        this.atlas <- (Array.zeroCreate<int> (this.atlasWidth * image.getHeight()))
        image.getRGB(this.atlas, 0, this.atlasWidth, 0, 0, this.atlasWidth, image.getHeight())
        this.scale <- scale
        this.wrap <- wrap
        this.tint_jfield <- tint
        let mutable fields : string[] = JString.split(metrics, ",")
        this.lineHeight <- Integer.parseInt(fields.[0])
        let mutable i : int = 1
        while (i + 7) < fields.Length do
            let mutable glyph : int[] = (Array.zeroCreate<int> (7))
            let mutable k : int = 0
            while k < 7 do
                glyph.[k] <- Integer.parseInt(fields.[(i + k) + 1])
                k <- k + 1
            ignore (this.glyphs.put(Integer.parseInt(fields.[i]), glyph))
            i <- i + 8
        let mutable value : StringBuilder = (new StringBuilder())
        if not (JString.isEmpty(initial)) then
            let jarr3 = JR.toArray(JString.split(initial, ","))
            let mutable ji3 = 0
            while ji3 < jarr3.Length do
                let mutable code : string = (box (jarr3.[ji3]) :?> string)
                ji3 <- ji3 + 1
                ignore (value.append(char (Integer.parseInt(code))))
        this.setText(value.ToString())
        ()
    
    member this.text() : string =
        this.text_jfield
    
    member this.tint() : int =
        this.tint_jfield
    
    member this.width() : int =
        this.width_jfield
    
    member this.height() : int =
        this.height_jfield
    
    member this.setTint(color: int) : unit =
        if (not (JR.same(this, GDBitmapText.EMPTY))) && (this.tint_jfield <> color) then
            this.tint_jfield <- color
            this.recolor <- true
    
    member this.wordWidth(start: int) : int =
        let mutable length : int = 0
        let mutable i : int = start
        while (i < JString.length(this.text_jfield)) && (not (Character.isWhitespace(JString.charAt(this.text_jfield, i)))) do
            let mutable glyph : int[] = this.glyphs.get(int (JString.charAt(this.text_jfield, i)))
            if not (JR.same(glyph, null)) then
                length <- length + glyph.[6]
            i <- i + 1
        length
    
    member this.colorGlyphs(symbols: string, rgb: int) : unit =
        let mutable jflow = 0
        this.outlined <- (if (rgb &&& 0xffffff) = 0xffffff then symbols else "")
        let mutable i : int = 0
        while jflow = 0 && (i < JString.length(symbols)) do
            let mutable glyph : int[] = this.glyphs.get(int (JString.charAt(symbols, i)))
            if (JR.same(glyph, null)) then
                jflow <- 200005
            if jflow = 0 then
                let mutable y : int = 0
                while y < glyph.[3] do
                    let mutable start : int = ((glyph.[1] + y) * this.atlasWidth) + glyph.[0]
                    let mutable x : int = 0
                    while x < glyph.[2] do
                        this.atlas.[start + x] <- (this.atlas.[start + x] &&& 0xff000000) ||| (rgb &&& 0xffffff)
                        x <- x + 1
                    y <- y + 1
            if jflow = 200005 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100005 then jflow <- 0
    
    member this.setText(value: string) : unit =
        let mutable jflow = 0
        if ((JR.same(this, GDBitmapText.EMPTY))) || JString.equals(this.text_jfield, value) then
            jflow <- 1
        if jflow = 0 then
            this.text_jfield <- value
            let mutable maxWidth : int = 0
            let mutable pass : int = 0
            while jflow = 0 && (pass < 2) do
                let mutable x : int = 0
                let mutable y : int = 0
                let mutable i : int = 0
                while jflow = 0 && (i < JString.length(value)) do
                    let mutable letter : char = JString.charAt(value, i)
                    if letter = '\n' then
                        x <- 0
                        y <- y + this.lineHeight
                        jflow <- 200009
                    if jflow = 0 then
                        let mutable glyph : int[] = this.glyphs.get(int (letter))
                        if (JR.same(glyph, null)) then
                            jflow <- 200009
                        if jflow = 0 then
                            if ((((this.wrap > 0) && (x > 0)) && (i > 0)) && Character.isWhitespace(JString.charAt(value, (i - 1)))) && ((float (float ((x + this.wordWidth(i)))) * this.scale) > float (float (this.wrap))) then
                                x <- 0
                                y <- y + this.lineHeight
                            if pass = 1 then
                                if JString.indexOf(this.outlined, int (letter)) >= 0 then
                                    this.outline(glyph, (x + glyph.[4]), (y + glyph.[5]))
                                this.drawGlyph(glyph, (x + glyph.[4]), (y + glyph.[5]))
                            maxWidth <- JMath.max(maxWidth, ((x + glyph.[4]) + glyph.[2]))
                            x <- x + glyph.[6]
                    if jflow = 200009 then jflow <- 0
                    if jflow = 0 then i <- i + 1
                if jflow = 100009 then jflow <- 0
                if jflow = 0 then
                    if pass = 0 then
                        this.width_jfield <- JMath.max(1, JR.d2i(float (JMath.ceil((float (float (maxWidth)) * this.scale)))))
                        this.height_jfield <- JMath.max(1, JR.d2i(float (JMath.ceil((float (float ((y + this.lineHeight))) * this.scale)))))
                        this.mask <- (Array.zeroCreate<int> (this.width_jfield * this.height_jfield))
                        this.pixels <- (Array.zeroCreate<int> (this.mask.Length))
                if jflow = 200008 then jflow <- 0
                if jflow = 0 then pass <- pass + 1
            if jflow = 100008 then jflow <- 0
            if jflow = 0 then
                this.recolor <- true
    
    member this.drawGlyph(glyph: int[], dx: int, dy: int) : unit =
        let mutable jflow = 0
        let mutable left : int = int (JMath.round((float (float (dx)) * this.scale)))
        let mutable top : int = int (JMath.round((float (float (dy)) * this.scale)))
        let mutable y : int = 0
        while jflow = 0 && ((float (float (y)) < (float (float (glyph.[3])) * this.scale)) && ((top + y) < this.height_jfield)) do
            if (top + y) < 0 then
                jflow <- 200010
            if jflow = 0 then
                let mutable x : int = 0
                while jflow = 0 && ((float (float (x)) < (float (float (glyph.[2])) * this.scale)) && ((left + x) < this.width_jfield)) do
                    if (left + x) < 0 then
                        jflow <- 200011
                    if jflow = 0 then
                        let mutable pixel : int = this.atlas.[(((glyph.[1] + JR.d2i(float ((float (float (y)) / this.scale)))) * this.atlasWidth) + glyph.[0]) + JR.d2i(float ((float (float (x)) / this.scale)))]
                        if (int (uint32 (pixel) >>> 24)) <> 0 then
                            this.mask.[(((top + y) * this.width_jfield) + left) + x] <- pixel
                    if jflow = 200011 then jflow <- 0
                    if jflow = 0 then x <- x + 1
                if jflow = 100011 then jflow <- 0
            if jflow = 200010 then jflow <- 0
            if jflow = 0 then y <- y + 1
        if jflow = 100010 then jflow <- 0
    
    member this.outline(glyph: int[], dx: int, dy: int) : unit =
        let mutable jflow = 0
        let mutable left : int = JR.d2i(float ((float (float (dx)) * this.scale)))
        let mutable top : int = JR.d2i(float ((float (float (dy)) * this.scale)))
        let mutable y : int = 0
        while jflow = 0 && (float (float (y)) < (float (float (glyph.[3])) * this.scale)) do
            let mutable x : int = 0
            while jflow = 0 && (float (float (x)) < (float (float (glyph.[2])) * this.scale)) do
                let mutable pixel : int = this.atlas.[(((glyph.[1] + JR.d2i(float ((float (float (y)) / this.scale)))) * this.atlasWidth) + glyph.[0]) + JR.d2i(float ((float (float (x)) / this.scale)))]
                if (int (uint32 (pixel) >>> 24)) < 128 then
                    jflow <- 200013
                if jflow = 0 then
                    let mutable row : int = JMath.max(0, ((top + y) - 1))
                    while row <= JMath.min((this.height_jfield - 1), ((top + y) + 1)) do
                        let mutable col : int = JMath.max(0, ((left + x) - 1))
                        while col <= JMath.min((this.width_jfield - 1), ((left + x) + 1)) do
                            let mutable index : int = (row * this.width_jfield) + col
                            if this.mask.[index] = 0 then
                                this.mask.[index] <- 0xff202020
                            col <- col + 1
                        row <- row + 1
                if jflow = 200013 then jflow <- 0
                if jflow = 0 then x <- x + 1
            if jflow = 100013 then jflow <- 0
            if jflow = 200012 then jflow <- 0
            if jflow = 0 then y <- y + 1
        if jflow = 100012 then jflow <- 0
    
    member this.paint(graphics: Graphics, x: int, y: int) : unit =
        let mutable jflow = 0
        if this.pixels.Length = 0 then
            jflow <- 1
        if jflow = 0 then
            if this.recolor then
                if (this.buttonThickness > 0) && (this.buttonPixels.Length <> this.mask.Length) then
                    this.buttonPixels <- (Array.zeroCreate<int> (this.mask.Length))
                let mutable i : int = 0
                while i < this.mask.Length do
                    let mutable pixel : int = this.mask.[i]
                    if this.buttonThickness > 0 then
                        this.buttonPixels.[i] <- (pixel &&& 0xff000000) ||| (this.buttonColor &&& 0xffffff)
                    let mutable red : int = (((int (uint32 (pixel) >>> 16)) &&& 255) * ((int (uint32 (this.tint_jfield) >>> 16)) &&& 255)) / 255
                    let mutable green : int = (((int (uint32 (pixel) >>> 8)) &&& 255) * ((int (uint32 (this.tint_jfield) >>> 8)) &&& 255)) / 255
                    let mutable blue : int = ((pixel &&& 255) * (this.tint_jfield &&& 255)) / 255
                    this.pixels.[i] <- (((pixel &&& 0xff000000) ||| (red <<< 16)) ||| (green <<< 8)) ||| blue
                    i <- i + 1
                this.recolor <- false
            if this.buttonThickness > 0 then
                let mutable step : int = 0
                while step < 16 do
                    let mutable dx : int = int (JMath.round((float (float (this.buttonThickness)) * JMath.cos(((float (float (step)) * JMath.PI) / float (8.0))))))
                    let mutable dy : int = int (JMath.round((float (float (this.buttonThickness)) * JMath.sin(((float (float (step)) * JMath.PI) / float (8.0))))))
                    graphics.drawRGB(this.buttonPixels, 0, this.width_jfield, (x + dx), (y + dy), this.width_jfield, this.height_jfield, true)
                    step <- step + 1
            graphics.drawRGB(this.pixels, 0, this.width_jfield, x, y, this.width_jfield, this.height_jfield, true)
        ()


