namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDGameOverDialog =
    [<DefaultValue(false)>] val mutable header : string
    [<DefaultValue(false)>] val mutable highScore : string
    [<DefaultValue(false)>] val mutable retry : string
    [<DefaultValue(false)>] val mutable maximum : int
    [<DefaultValue(false)>] val mutable bounds : int[]
    [<DefaultValue(false)>] val mutable ready : bool
    [<DefaultValue(false)>] val mutable scoreLabel : string
    [<DefaultValue(false)>] val mutable challenge : string
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDGameOverDialog
    static member EMPTY with get() : GDGameOverDialog = (GDGameOverDialog.jclinit(); GDGameOverDialog.jcell_EMPTY) and set (jvalue: GDGameOverDialog) = (GDGameOverDialog.jclinit(); GDGameOverDialog.jcell_EMPTY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameOverDialog.jclinitDone then GDGameOverDialog.jclinitRun()
    static member private jclinitRun() : unit =
        GDGameOverDialog.jclinitDone <- true
        try GDGameOverDialog.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDGameOverDialog.jcell_EMPTY <- (new GDGameOverDialog("", "", "", 0, (Array.zeroCreate<int> (0))))
        ()
    member this.jfields_GDGameOverDialog() : unit =
        this.scoreLabel <- ""
        this.challenge <- ""
        ()
    
    new (header: string, highScore: string, retry: string, maximum: int, bounds: int[]) as this =
        GDGameOverDialog.jclinit()
        {  }
        then
            this.jfields_GDGameOverDialog()
            this.jctor1(header, highScore, retry, maximum, bounds)
    member this.jctor1(header: string, highScore: string, retry: string, maximum: int, bounds: int[]) : unit =
        this.header <- header
        this.highScore <- highScore
        this.retry <- retry
        this.maximum <- maximum
        this.bounds <- bounds
        ()
    
    member this.reset() : unit =
        this.ready <- false
    
    member this.setScore(score: int) : unit =
        this.scoreLabel <- JR.nn(JR.nn("You got ") + JR.str(score)) + JR.nn(" points!")
        this.challenge <- (if score < this.maximum then JR.nn(JR.nn("Can you get ") + JR.str(this.maximum)) + JR.nn(" points?") else this.highScore)
        this.ready <- true
    
    member this.retryClicked(state: GDInstructionState, layer: GDGameLayer) : bool =
        (this.ready && layer.isVisible()) && (state.titleHit(layer, this.bounds) = 0)
    
    member this.paint(graphics: Graphics, x: int, y: int, width: int, height: int) : unit =
        let mutable jflow = 0
        if ((((not (this.ready)) || (width <= 0)) || (height <= 0)) || (this.bounds.[0] <= 0)) || (this.bounds.[1] <= 0) then
            jflow <- 1
        if jflow = 0 then
            let mutable font : Font = graphics.getFont()
            let mutable color : int = graphics.getColor()
            try
                let mutable center : int = x + (width / 2)
                GDSettingsDialog.box(graphics, x, y, width, height, 0x20213b)
                graphics.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, JMath.max(12, (height / 11))))
                GDSettingsDialog.center(graphics, this.header, center, (y + (height / 4)))
                graphics.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_PLAIN, JMath.max(10, (height / 16))))
                GDSettingsDialog.center(graphics, this.scoreLabel, center, (y + ((height * 2) / 5)))
                GDSettingsDialog.center(graphics, this.challenge, center, (y + ((height * 3) / 5)))
                let mutable left : int = x + (JR.idiv((this.bounds.[2] * width), this.bounds.[0]))
                let mutable top : int = y + (JR.idiv((this.bounds.[3] * height), this.bounds.[1]))
                let mutable w : int = JR.idiv((this.bounds.[4] * width), this.bounds.[0])
                let mutable h : int = JR.idiv((this.bounds.[5] * height), this.bounds.[1])
                GDSettingsDialog.box(graphics, left, top, w, h, 0x783ac2)
                GDSettingsDialog.center(graphics, this.retry, (left + (w / 2)), (top + (h / 2)))
            finally
                graphics.setFont(font)
                graphics.setColor(color)


