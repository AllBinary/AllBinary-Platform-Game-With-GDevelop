namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDSwtRichText =
    inherit Renderer
    [<DefaultValue(false)>] val mutable cache : WeakHashMap
    [<DefaultValue(false)>] static val mutable private jcell_CONTEXT : FontRenderContext
    static member CONTEXT with get() : FontRenderContext = (GDSwtRichText.jclinit(); GDSwtRichText.jcell_CONTEXT) and set (jvalue: FontRenderContext) = (GDSwtRichText.jclinit(); GDSwtRichText.jcell_CONTEXT <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSwtRichText.jclinitDone then GDSwtRichText.jclinitRun()
    static member private jclinitRun() : unit =
        GDSwtRichText.jclinitDone <- true
        try GDSwtRichText.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDSwtRichText.jcell_CONTEXT <- (new FontRenderContext((new AffineTransform()), true, true))
        ()
    new () as this =
        GDSwtRichText.jclinit()
        { inherit Renderer() }
        then
            this.jfields_GDSwtRichText()
    member this.jfields_GDSwtRichText() : unit =
        this.cache <- (new WeakHashMap())
        ()
    
    static member parse(source: string, base_: GDRichText, spans: ArrayList) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        let mutable stack : ArrayList = (new ArrayList())
        let mutable plain : StringBuilder = (new StringBuilder())
        let mutable current : Span = (new Span(base_))
        let mutable i : int = 0
        while jflow = 0 && (i < JString.length(source)) do
            let mutable ch : char = JString.charAt(source, i)
            if base_.markup && ((int (ch)) = int ('[')) then
                let mutable end_ : int = JString.indexOf(source, int (']'), (i + 1))
                if end_ > i then
                    let mutable tag : string = JString.substring(source, (i + 1), end_)
                    let mutable close : bool = JString.startsWith(tag, "/") && (not (stack.isEmpty()))
                    let mutable next : Span = (if close then (new Span((box (stack.get((stack.size() - 1))) :?> Span))) else (new Span(current)))
                    if close || next.apply(tag) then
                        current.end_ <- plain.length()
                        if current.end_ > current.begin_ then
                            ignore (spans.add(current))
                        if close then
                            ignore (stack.remove((stack.size() - 1)))
                        else
                            ignore (stack.add(current))
                        current <- next
                        current.begin_ <- plain.length()
                        i <- end_
                        jflow <- 200003
            if jflow = 0 then
                if (int (ch)) <> int ('\r') then
                    ignore (plain.append(ch))
            if jflow = 200003 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100003 then jflow <- 0
        if jflow = 0 then
            current.end_ <- plain.length()
            if current.end_ > current.begin_ then
                ignore (spans.add(current))
            jret <- plain.ToString()
            jflow <- 1
        jret
    
    override this.paint(style: GDRichText, graphics: Graphics, layer: GDGameLayer, x: int, y: int) : bool =
        let mutable content : string = layer.Text()
        let mutable signature : int = Objects.hash(style.family, style.align, Integer.valueOf(style.size), Integer.valueOf(style.color), Integer.valueOf(style.wrap), Boolean.valueOf(style.shadow), Integer.valueOf(style.shadowColor), Integer.valueOf(style.outline), Integer.valueOf(style.outlineWidth), Integer.valueOf(style.distance), Double.valueOf(style.direction))
        let mutable frame : GDSwtRichText_Frame = (box (this.cache.get(style)) :?> GDSwtRichText_Frame)
        if (((JR.same(frame, null))) || (frame.signature <> signature)) || (not (JString.equals(frame.source, content))) then
            frame <- (new GDSwtRichText_Frame(style, content, signature))
            ignore (this.cache.put(style, frame))
            layer.setTextGeometry(frame.width, frame.height)
        let mutable alpha : int = JMath.min(255, JMath.max(0, JR.d2i(float (layer.gdObject.opacity))))
        if alpha > 0 then
            let mutable pixels : int[] = null
            if alpha = 255 then
                pixels <- frame.pixels
            else
                pixels <- (Array.zeroCreate<int> (frame.pixels.Length))
                let mutable i : int = 0
                while i < pixels.Length do
                    let mutable rgba : int = frame.pixels.[i]
                    pixels.[i] <- ((((int (uint32 (rgba) >>> 24)) * alpha) / 255) <<< 24) ||| (rgba &&& 0xffffff)
                    i <- i + 1
            graphics.drawRGB(pixels, 0, frame.width, x, y, frame.width, frame.height, true)
        true


[<AllowNullLiteral>]
type Span =
    [<DefaultValue(false)>] val mutable begin_ : int
    [<DefaultValue(false)>] val mutable end_ : int
    [<DefaultValue(false)>] val mutable style : int
    [<DefaultValue(false)>] val mutable size : int
    [<DefaultValue(false)>] val mutable color_jfield : int
    [<DefaultValue(false)>] val mutable outline : int
    [<DefaultValue(false)>] val mutable shadow : int
    [<DefaultValue(false)>] val mutable spacing : float32
    [<DefaultValue(false)>] val mutable family : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Span.jclinitDone then
            Span.jclinitDone <- true
            Span.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (base_: GDRichText) as this =
        {  }
        then
            this.jctor1(base_)
    member this.jctor1(base_: GDRichText) : unit =
        this.size <- base_.size
        this.color_jfield <- base_.color
        this.outline <- (if base_.outlineWidth > 0 then base_.outline else -1)
        this.shadow <- (if base_.shadow then base_.shadowColor else -1)
        this.family <- base_.family
        ()
    
    new (source: Span) as this =
        {  }
        then
            this.jctor2(source)
    member this.jctor2(source: Span) : unit =
        this.style <- source.style
        this.size <- source.size
        this.family <- source.family
        this.color_jfield <- source.color_jfield
        this.spacing <- source.spacing
        this.outline <- source.outline
        this.shadow <- source.shadow
        ()
    
    static member color(value: string) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let jsw1 = JString.toLowerCase(value, Locale.ROOT)
        let mutable jfall1 = false
        if jflow = 0 && (jfall1 || jsw1 = "red") then
            jret <- 0xff0000
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "blue") then
            jret <- 0x0000ff
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "green") then
            jret <- 0x008000
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "yellow") then
            jret <- 0xffff00
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "white") then
            jret <- 0xffffff
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "black") then
            jret <- 0
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || not (false || jsw1 = "red" || jsw1 = "blue" || jsw1 = "green" || jsw1 = "yellow" || jsw1 = "white" || jsw1 = "black")) then
            jret <- GDRichText.rgb(value)
            jflow <- 1
            jfall1 <- true
        if jflow = 100001 then jflow <- 0
        jret
    
    member this.apply(tag: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable equal : int = JString.indexOf(tag, int ('='))
        let mutable token : string = (if equal < 0 then tag else JString.substring(tag, 0, equal))
        let mutable value : string = JString.substring(tag, (equal + 1))
        try
            let jsw2 = token
            let mutable jfall2 = false
            if jflow = 0 && (jfall2 || jsw2 = "b") then
                this.style <- this.style ||| AwtFont.BOLD
                jflow <- 100002
                jfall2 <- true
            if jflow = 0 && (jfall2 || jsw2 = "i") then
                this.style <- this.style ||| AwtFont.ITALIC
                jflow <- 100002
                jfall2 <- true
            if jflow = 0 && (jfall2 || jsw2 = "color") then
                this.color_jfield <- Span.color(value)
                jflow <- 100002
                jfall2 <- true
            if jflow = 0 && (jfall2 || jsw2 = "outline") then
                this.outline <- Span.color(value)
                jflow <- 100002
                jfall2 <- true
            if jflow = 0 && (jfall2 || jsw2 = "shadow") then
                this.shadow <- Span.color(value)
                jflow <- 100002
                jfall2 <- true
            if jflow = 0 && (jfall2 || jsw2 = "font") then
                this.family <- (if JString.equalsIgnoreCase("times", value) then "Serif" else value)
                jflow <- 100002
                jfall2 <- true
            if jflow = 0 && (jfall2 || jsw2 = "size") then
                this.size <- JMath.min(512, JMath.max(1, Integer.parseInt(value)))
                jflow <- 100002
                jfall2 <- true
            if jflow = 0 && (jfall2 || jsw2 = "spacing") then
                this.spacing <- Float.parseFloat(value) / (float32 (JMath.max(1, this.size)))
                jflow <- 100002
                jfall2 <- true
            if jflow = 0 && (jfall2 || not (false || jsw2 = "b" || jsw2 = "i" || jsw2 = "color" || jsw2 = "outline" || jsw2 = "shadow" || jsw2 = "font" || jsw2 = "size" || jsw2 = "spacing")) then
                jret <- false
                jflow <- 1
                jfall2 <- true
            if jflow = 100002 then jflow <- 0
            if jflow = 0 then
                jret <- true
                jflow <- 1
        with jex ->
            match JR.throwable(jex) with
            | :? JIllegalArgumentException as invalid ->
                jret <- false
                jflow <- 1
            | _ -> reraise ()
        jret
    
    member this.attribute(text: AttributedString) : unit =
        let mutable font : AwtFont = (new AwtFont(this.family, this.style, this.size))
        ignore (text.addAttribute(TextAttribute.FAMILY, font.getFamily(), this.begin_, this.end_))
        ignore (text.addAttribute(TextAttribute.SIZE, Float.valueOf(float32 (this.size)), this.begin_, this.end_))
        ignore (text.addAttribute(TextAttribute.FOREGROUND, (new AwtColor(this.color_jfield)), this.begin_, this.end_))
        if font.isBold() then
            ignore (text.addAttribute(TextAttribute.WEIGHT, TextAttribute.WEIGHT_BOLD, this.begin_, this.end_))
        if font.isItalic() then
            ignore (text.addAttribute(TextAttribute.POSTURE, TextAttribute.POSTURE_OBLIQUE, this.begin_, this.end_))
        if this.spacing <> (0.0f) then
            ignore (text.addAttribute(TextAttribute.TRACKING, Float.valueOf(this.spacing), this.begin_, this.end_))


[<AllowNullLiteral>]
type GDSwtRichText_Line =
    [<DefaultValue(false)>] val mutable layout_jfield : AwtTextLayout
    [<DefaultValue(false)>] val mutable start : int
    [<DefaultValue(false)>] val mutable baseline : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSwtRichText_Line.jclinitDone then
            GDSwtRichText_Line.jclinitDone <- true
            GDSwtRichText_Line.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (layout: AwtTextLayout, start: int, baseline: int) as this =
        {  }
        then
            this.jctor1(layout, start, baseline)
    member this.jctor1(layout: AwtTextLayout, start: int, baseline: int) : unit =
        this.layout_jfield <- layout
        this.start <- start
        this.baseline <- baseline
        ()


[<AllowNullLiteral>]
type GDSwtRichText_Frame =
    [<DefaultValue(false)>] val mutable source : string
    [<DefaultValue(false)>] val mutable signature : int
    [<DefaultValue(false)>] val mutable width : int
    [<DefaultValue(false)>] val mutable height : int
    [<DefaultValue(false)>] val mutable pixels : int[]
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSwtRichText_Frame.jclinitDone then
            GDSwtRichText_Frame.jclinitDone <- true
            GDSwtRichText_Frame.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (style: GDRichText, source: string, signature: int) as this =
        {  }
        then
            this.jctor1(style, source, signature)
    member this.jctor1(style: GDRichText, source: string, signature: int) : unit =
        let mutable jflow = 0
        this.source <- source
        this.signature <- signature
        let mutable spans : ArrayList = (new ArrayList())
        let mutable plain : string = GDSwtRichText.parse(source, style, spans)
        style.drawnStyles <- spans.size()
        let mutable text : AttributedString = (new AttributedString((if JString.isEmpty(plain) then " " else plain)))
        let jarr4 = JR.toArray(spans)
        let mutable ji4 = 0
        while ji4 < jarr4.Length do
            let mutable span : Span = (box (jarr4.[ji4]) :?> Span)
            ji4 <- ji4 + 1
            span.attribute(text)
        if JString.isEmpty(plain) then
            ignore (text.addAttribute(TextAttribute.FONT, (new AwtFont(style.family, AwtFont.PLAIN, style.size))))
        let mutable lines : ArrayList = (new ArrayList())
        let mutable measure : LineBreakMeasurer = (new LineBreakMeasurer(text.getIterator(), GDSwtRichText.CONTEXT))
        let mutable top : int = 2
        let mutable widest : int = 1
        let mutable widthLimit : int = (if style.wrap > 0 then JMath.min(style.wrap, 4096) else 4096)
        while jflow = 0 && ((measure.getPosition() < JString.length(plain)) && (top < 4096)) do
            let mutable first : int = measure.getPosition()
            if (int (JString.charAt(plain, first))) = int ('\n') then
                ignore (measure.setPosition((first + 1)))
                top <- top + style.size
                jflow <- 200005
            if jflow = 0 then
                let mutable next : int = JString.indexOf(plain, int ('\n'), first)
                let mutable layout : AwtTextLayout = measure.nextLayout(float32 (widthLimit), (if next < 0 then JString.length(plain) else next), false)
                top <- top + JR.d2i(float (JMath.ceil(float (layout.getAscent()))))
                ignore (lines.add((new GDSwtRichText_Line(layout, first, top))))
                widest <- JMath.max(widest, JR.d2i(float (JMath.ceil(float (layout.getAdvance())))))
                top <- top + JR.d2i(float (JMath.ceil(float (layout.getDescent() + layout.getLeading()))))
                if next = measure.getPosition() then
                    ignore (measure.setPosition((next + 1)))
            if jflow = 200005 then jflow <- 0
        if jflow = 100005 then jflow <- 0
        if jflow = 0 then
            style.drawnLines <- lines.size()
            this.width <- JMath.min(4104, (((if style.wrap > 0 then widthLimit else widest)) + 8))
            this.height <- JMath.min(4104, (top + 6))
            let mutable image : BufferedImage = (new BufferedImage(this.width, this.height, BufferedImage.TYPE_INT_ARGB))
            let mutable g : Graphics2D = image.createGraphics()
            try
                ignore (g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON))
                ignore (g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON))
                let jarr6 = JR.toArray(lines)
                let mutable ji6 = 0
                while jflow = 0 && (ji6 < jarr6.Length) do
                    let mutable line : GDSwtRichText_Line = (box (jarr6.[ji6]) :?> GDSwtRichText_Line)
                    ji6 <- ji6 + 1
                    let mutable layout : AwtTextLayout = line.layout_jfield
                    let mutable spare : float32 = (float32 (this.width - 8)) - layout.getAdvance()
                    let mutable x : float32 = (2.0f) + ((if JString.equals("center", style.align) then spare / (2.0f) else (if JString.equals("right", style.align) then spare else 0.0f)))
                    let mutable position : AffineTransform = AffineTransform.getTranslateInstance(float (x), float (line.baseline))
                    let jarr7 = JR.toArray(spans)
                    let mutable ji7 = 0
                    while jflow = 0 && (ji7 < jarr7.Length) do
                        let mutable span : Span = (box (jarr7.[ji7]) :?> Span)
                        ji7 <- ji7 + 1
                        if (span.shadow < 0) && (span.outline < 0) then
                            jflow <- 200007
                        if jflow = 0 then
                            let mutable start : int = JMath.max(0, (span.begin_ - line.start))
                            let mutable end_ : int = JMath.min(layout.getCharacterCount(), (span.end_ - line.start))
                            if start >= end_ then
                                jflow <- 200007
                            if jflow = 0 then
                                let mutable glyphs : AwtShape = layout.getOutline(position)
                                let mutable selection : AwtShape = position.createTransformedShape(layout.getLogicalHighlightShape(start, end_))
                                ignore (g.setClip(selection))
                                if span.shadow >= 0 then
                                    let mutable distance : int = (if style.markup then 2 else style.distance)
                                    let mutable angle : float = (if style.markup then JMath.PI / (4.0) else JMath.toRadians(style.direction))
                                    let mutable shadow : AffineTransform = AffineTransform.getTranslateInstance(((float (distance)) * JMath.cos(angle)), ((float (distance)) * JMath.sin(angle)))
                                    g.setColor((new AwtColor(span.shadow)))
                                    ignore (g.fill(shadow.createTransformedShape(glyphs)))
                                if span.outline >= 0 then
                                    g.setColor((new AwtColor(span.outline)))
                                    ignore (g.setStroke((new BasicStroke(((float32 (JMath.max(1, style.outlineWidth))) * 2.0f)))))
                                    g.draw(glyphs)
                                ignore (g.setClip(null))
                        if jflow = 200007 then jflow <- 0
                    if jflow = 100007 then jflow <- 0
                    if jflow = 0 then
                        layout.draw(g, x, float32 (line.baseline))
                    if jflow = 200006 then jflow <- 0
                if jflow = 100006 then jflow <- 0
            finally
                g.dispose()
            if jflow = 0 then
                this.pixels <- ((box (image.getRaster().getDataBuffer()) :?> DataBufferInt)).getData()
        ()


