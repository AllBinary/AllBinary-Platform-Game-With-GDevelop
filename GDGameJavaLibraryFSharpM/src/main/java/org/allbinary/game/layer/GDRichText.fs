namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDRichText =
    [<DefaultValue(false)>] val mutable markup : bool
    [<DefaultValue(false)>] val mutable family : string
    [<DefaultValue(false)>] val mutable align : string
    [<DefaultValue(false)>] val mutable size : int
    [<DefaultValue(false)>] val mutable fontScale : float
    [<DefaultValue(false)>] val mutable fontPixels : float
    [<DefaultValue(false)>] val mutable naturalWrap : float
    [<DefaultValue(false)>] val mutable wrap : int
    [<DefaultValue(false)>] val mutable color_jfield : int
    [<DefaultValue(false)>] val mutable outline : int
    [<DefaultValue(false)>] val mutable outlineWidth : int
    [<DefaultValue(false)>] val mutable shadow : bool
    [<DefaultValue(false)>] val mutable shadowColor : int
    [<DefaultValue(false)>] val mutable distance : int
    [<DefaultValue(false)>] val mutable direction : float
    [<DefaultValue(false)>] val mutable drawnLines : int
    [<DefaultValue(false)>] val mutable drawnStyles : int
    [<DefaultValue(false)>] static val mutable private jcell_NONE : GDRichText
    static member NONE with get() : GDRichText = (GDRichText.jclinit(); GDRichText.jcell_NONE) and set (jvalue: GDRichText) = (GDRichText.jclinit(); GDRichText.jcell_NONE <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_renderer : Renderer
    static member renderer with get() : Renderer = (GDRichText.jclinit(); GDRichText.jcell_renderer) and set (jvalue: Renderer) = (GDRichText.jclinit(); GDRichText.jcell_renderer <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDRichText.jclinitDone then GDRichText.jclinitRun()
    static member private jclinitRun() : unit =
        GDRichText.jclinitDone <- true
        try GDRichText.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDRichText.jcell_NONE <- (new GDRichText())
        GDRichText.jcell_renderer <- (new Renderer())
        ()
    new () as this =
        GDRichText.jclinit()
        {  }
        then
            this.jfields_GDRichText()
    member this.jfields_GDRichText() : unit =
        this.family <- "Arial"
        this.align <- "left"
        this.size <- 24
        this.fontScale <- 1.0
        this.fontPixels <- 24.0
        this.color_jfield <- 0xffffff
        ()
    
    static member install(renderer: Renderer) : unit =
        GDRichText.jclinit()
        GDRichText.renderer <- renderer
    
    member this.refreshDimensions() : unit =
        this.size <- JMath.max(1, int (JMath.round((this.fontPixels * this.fontScale))))
        this.wrap <- JMath.max(0, int (JMath.round((this.naturalWrap * this.fontScale))))
    
    member this.configure(font: string, alignment: string, fontSize: int, color: int, width: int) : unit =
        this.markup <- true
        this.family <- font
        this.align <- alignment
        this.size <- fontSize
        this.fontPixels <- float (fontSize)
        this.naturalWrap <- float (width)
        this.color_jfield <- color
        this.wrap <- width
    
    member this.configureOutlined(alignment: string, fontSize: int, color: int, width: int, strokeColor: string, strokeWidth: int) : unit =
        this.configure(this.family, alignment, fontSize, color, width)
        this.markup <- false
        this.outline <- GDRichText.rgb(strokeColor)
        this.outlineWidth <- strokeWidth
    
    static member rgb(value: string) : int =
        GDRichText.jclinit()
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if JString.startsWith(value, "#") then
            jret <- Integer.parseInt(JString.substring(value, 1), 16)
            jflow <- 1
        if jflow = 0 then
            let mutable first : int = JString.indexOf(value, int (';'))
            let mutable last : int = JString.lastIndexOf(value, int (';'))
            if (first <= 0) || (first = last) then
                raise ((new JIllegalArgumentException(value)))
            jret <- ((Integer.parseInt(JString.substring(value, 0, first)) <<< 16) ||| (Integer.parseInt(JString.substring(value, (first + 1), last)) <<< 8)) ||| Integer.parseInt(JString.substring(value, (last + 1)))
            jflow <- 1
        jret
    
    member this.paint(graphics: Graphics, layer: GDGameLayer, x: int, y: int) : bool =
        GDRichText.renderer.paint(this, graphics, layer, x, y)


[<AllowNullLiteral>]
type Renderer =
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Renderer.jclinitDone then
            Renderer.jclinitDone <- true
            Renderer.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        {  }
    
    abstract paint : style: GDRichText * graphics: Graphics * layer: GDGameLayer * x: int * y: int -> bool
    default this.paint(style: GDRichText, graphics: Graphics, layer: GDGameLayer, x: int, y: int) : bool =
        false


