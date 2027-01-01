namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDChatBubble =
    [<DefaultValue(false)>] val mutable background : int
    [<DefaultValue(false)>] val mutable tag : int
    [<DefaultValue(false)>] val mutable message : string
    [<DefaultValue(false)>] val mutable title : string
    [<DefaultValue(false)>] val mutable lines : string[]
    [<DefaultValue(false)>] val mutable x : int
    [<DefaultValue(false)>] val mutable y : int
    [<DefaultValue(false)>] val mutable width_jfield : int
    [<DefaultValue(false)>] val mutable height_jfield : int
    [<DefaultValue(false)>] val mutable style : GDRichText
    [<DefaultValue(false)>] val mutable nameStyle : GDRichText
    [<DefaultValue(false)>] val mutable nameLayers : GDGameLayer[]
    [<DefaultValue(false)>] val mutable pixels : int[]
    [<DefaultValue(false)>] val mutable heading : int[]
    [<DefaultValue(false)>] static val mutable private jcell_NONE : GDChatBubble
    static member NONE with get() : GDChatBubble = (GDChatBubble.jclinit(); GDChatBubble.jcell_NONE) and set (jvalue: GDChatBubble) = (GDChatBubble.jclinit(); GDChatBubble.jcell_NONE <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDChatBubble.jclinitDone then GDChatBubble.jclinitRun()
    static member private jclinitRun() : unit =
        GDChatBubble.jclinitDone <- true
        try GDChatBubble.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDChatBubble.jcell_NONE <- (new GDChatBubble("255;255;255", ""))
        ()
    member this.jfields_GDChatBubble() : unit =
        this.message <- ""
        this.title <- ""
        this.lines <- (Array.zeroCreate<string> (0))
        this.style <- (new GDRichText())
        this.nameStyle <- (new GDRichText())
        this.nameLayers <- (Array.zeroCreate<GDGameLayer> (0))
        this.pixels <- (Array.zeroCreate<int> (0))
        this.heading <- (Array.zeroCreate<int> (0))
        ()
    
    new (background: string, tag: string) as this =
        GDChatBubble.jclinit()
        {  }
        then
            this.jfields_GDChatBubble()
            this.jctor1(background, tag)
    member this.jctor1(background: string, tag: string) : unit =
        this.background <- GDRichText.rgb(background)
        this.tag <- (if JString.isEmpty(tag) then this.background else GDRichText.rgb(tag))
        ()
    
    member this.update(x: int, y: int, message: string, title: string) : unit =
        this.x <- x
        this.y <- y
        this.title <- title
        if not (JString.equals(this.message, message)) then
            this.message <- message
            this.lines <- JString.split(message, "\n", -1)
    
    member this.nameLayer(layer: GDGameLayer) : unit =
        if (this.nameLayers.Length = 0) || (not (JR.same(this.nameLayers.[0], layer))) then
            this.nameLayers <- ([| layer |] : GDGameLayer[])
    
    member this.paint(graphics: Graphics, layer: GDGameLayer) : unit =
        this.style.size <- (if this.lines.Length > 4 then 16 else 20)
        this.style.color_jfield <- 0
        let mutable w : int = JMath.max(100, (layer.gdObject.width_jfield + 48))
        let mutable h : int = JMath.max(60, (layer.gdObject.height_jfield + 36))
        let mutable px : int = this.x - 32
        let mutable py : int = (this.y - 24) - h
        if (w <> this.width_jfield) || (h <> this.height_jfield) then
            this.width_jfield <- w
            this.height_jfield <- h
            this.pixels <- (Array.zeroCreate<int> (w * (h + 24)))
            let mutable row : int = 0
            while row < (h + 24) do
                let mutable radius : int = JMath.max(0, (10 - JMath.min(row, ((h - 1) - row))))
                let mutable inset : int = (if row < h then 10 - JR.d2i(float (JMath.sqrt(float (100 - (radius * radius))))) else 0)
                let mutable start : int = (if row < h then inset else 32)
                let mutable end_ : int = (if row < h then w - inset else ((32 + h) + 24) - row)
                let mutable col : int = start
                while col < end_ do
                    this.pixels.[(row * w) + col] <- 0xff000000 ||| this.background
                    col <- col + 1
                row <- row + 1
        graphics.drawRGB(this.pixels, 0, w, px, py, w, (h + 24), true)
        if not (JString.isEmpty(this.title)) then
            let mutable labelWidth : int = 15 + (JString.length(this.title) * 10)
            if this.heading.Length <> (labelWidth * 24) then
                this.heading <- (Array.zeroCreate<int> (labelWidth * 24))
                let mutable i : int = 0
                while i < this.heading.Length do
                    this.heading.[i] <- 0xff000000 ||| this.tag
                    i <- i + 1
            graphics.drawRGB(this.heading, 0, labelWidth, (px - 3), (py - 15), labelWidth, 24, true)
            if this.nameLayers.Length <> 0 then
                this.nameStyle.size <- 15
                this.nameStyle.color_jfield <- 0xffffff
                ignore (this.nameStyle.paint(graphics, this.nameLayers.[0], (px + 4), (py - 12)))
        if not (this.style.paint(graphics, layer, (px + 24), (py + 18))) then
            this.fallback(graphics)
    
    member this.fallback(graphics: Graphics) : unit =
        let mutable font : Font = graphics.getFont()
        let mutable row : int = font.getHeight()
        let mutable longest : int = font.stringWidth(this.title)
        let jarr4 = this.lines
        let mutable ji4 = 0
        while ji4 < jarr4.Length do
            let mutable line : string = jarr4.[ji4]
            ji4 <- ji4 + 1
            longest <- JMath.max(longest, font.stringWidth(line))
        let mutable left : int = this.x - 32
        let mutable top : int = (this.y - 24) - this.height_jfield
        let mutable previous : int = graphics.getColor()
        graphics.setColor(this.background)
        graphics.fillRoundRect(left, top, (longest + 48), ((row * this.lines.Length) + 36), 20, 20)
        let mutable index : int = 0
        while index < 25 do
            graphics.drawLine(this.x, (this.y - index), (this.x + index), (this.y - index))
            index <- index + 1
        graphics.setColor(0)
        let mutable index : int = 0
        while index < this.lines.Length do
            graphics.drawString(this.lines.[index], (left + 24), ((top + 18) + (index * row)), (Graphics.LEFT ||| Graphics.TOP))
            index <- index + 1
        if not (JString.isEmpty(this.title)) then
            graphics.setColor(this.tag)
            graphics.fillRoundRect((left - 3), (top - (row / 2)), (font.stringWidth(this.title) + 16), (row + 6), 10, 10)
            graphics.setColor(0xffffff)
            graphics.drawString(this.title, (left + 4), ((top - (row / 2)) + 3), (Graphics.LEFT ||| Graphics.TOP))
        graphics.setColor(previous)
        ()


