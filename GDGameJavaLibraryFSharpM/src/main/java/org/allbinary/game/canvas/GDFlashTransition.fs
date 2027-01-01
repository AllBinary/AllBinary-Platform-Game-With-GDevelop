namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDFlashTransition =
    [<DefaultValue(false)>] val mutable clock : GDInstructionState
    [<DefaultValue(false)>] val mutable start : int64
    [<DefaultValue(false)>] val mutable duration : int64
    [<DefaultValue(false)>] val mutable color : int
    [<DefaultValue(false)>] val mutable opacity : int
    [<DefaultValue(false)>] val mutable type_ : string
    [<DefaultValue(false)>] val mutable direction : string
    [<DefaultValue(false)>] val mutable row : int[]
    [<DefaultValue(false)>] static val mutable private jcell_NONE : GDFlashTransition[]
    static member NONE with get() : GDFlashTransition[] = (GDFlashTransition.jclinit(); GDFlashTransition.jcell_NONE) and set (jvalue: GDFlashTransition[]) = (GDFlashTransition.jclinit(); GDFlashTransition.jcell_NONE <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDFlashTransition.jclinitDone then GDFlashTransition.jclinitRun()
    static member private jclinitRun() : unit =
        GDFlashTransition.jclinitDone <- true
        try GDFlashTransition.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDFlashTransition.jcell_NONE <- (Array.zeroCreate<GDFlashTransition> (0))
        ()
    member this.jfields_GDFlashTransition() : unit =
        this.row <- (Array.zeroCreate<int> (0))
        ()
    
    new (clock: GDInstructionState, color: int, seconds: float, type_: string, direction: string, opacity: int) as this =
        GDFlashTransition.jclinit()
        {  }
        then
            this.jfields_GDFlashTransition()
            this.jctor1(clock, color, seconds, type_, direction, opacity)
    member this.jctor1(clock: GDInstructionState, color: int, seconds: float, type_: string, direction: string, opacity: int) : unit =
        this.clock <- clock
        this.start <- clock.sceneTime()
        this.duration <- JMath.max(0L, JMath.round((seconds * float (1000.0))))
        this.color <- color &&& 0xffffff
        this.opacity <- (if opacity <= 0 then 255 else JMath.min(255, opacity))
        this.type_ <- (if JString.isEmpty(type_) then "Flash" else type_)
        this.direction <- direction
        ()
    
    member this.ended() : bool =
        (this.clock.sceneTime() - this.start) >= this.duration
    
    member this.progress() : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable elapsed : int64 = JMath.max(0L, (this.clock.sceneTime() - this.start))
        let mutable t : float = (if this.duration = int64 (0L) then float (1) else JMath.min(1.0, (float (elapsed) / float (float (this.duration)))))
        if JString.equals(this.direction, "Backward") then
            jret <- float (1.0) - t
            jflow <- 1
        if jflow = 0 then
            if JString.equals(this.direction, "Both") then
                jret <- JMath.min((float (2.0) * t), (float (2.0) * (float (1.0) - t)))
                jflow <- 1
            if jflow = 0 then
                jret <- t
                jflow <- 1
        jret
    
    member this.paint(graphics: Graphics) : unit =
        let mutable jflow = 0
        let mutable progress : float = this.progress()
        if progress <= float (0.0) then
            jflow <- 1
        if jflow = 0 then
            let mutable left : int = graphics.getClipX()
            let mutable top : int = graphics.getClipY()
            let mutable width : int = graphics.getClipWidth()
            let mutable height : int = graphics.getClipHeight()
            if (width <= 0) || (height <= 0) then
                jflow <- 1
            if jflow = 0 then
                let mutable alpha : int = (if JString.equals(this.type_, "Flash") then int (JMath.round((progress * float (float (this.opacity))))) else this.opacity)
                if alpha = 0 then
                    jflow <- 1
                if jflow = 0 then
                    let mutable w : int = (if JString.equals(this.type_, "Horizontal") then int (JMath.round((progress * float (float (width))))) else width)
                    let mutable h : int = (if JString.equals(this.type_, "Vertical") then int (JMath.round((progress * float (float (height))))) else height)
                    if (w = 0) || (h = 0) then
                        jflow <- 1
                    if jflow = 0 then
                        let mutable circle : bool = JString.equals(this.type_, "Circular") && (progress < float (1.0))
                        let mutable radius : int = JR.d2i(float (JMath.ceil(float (float (((float (JMath.hypot(float (width), float (height))) * 0.5) + 1)) * progress))))
                        if alpha = 255 then
                            let mutable original : int = graphics.getColor()
                            try
                                graphics.setColor((0xff000000 ||| this.color))
                                if circle then
                                    graphics.fillArc(((left + (width / 2)) - radius), ((top + (height / 2)) - radius), (radius * 2), (radius * 2), 0, 360)
                                else
                                    graphics.fillRect(left, top, w, h)
                            finally
                                graphics.setColor(original)
                            jflow <- 1
                        if jflow = 0 then
                            if this.row.Length < w then
                                this.row <- (Array.zeroCreate<int> (w))
                            ignore (Arrays.fill(this.row, ((alpha <<< 24) ||| this.color)))
                            let mutable y : int = 0
                            while jflow = 0 && (y < h) do
                                let mutable inset : int = 0
                                if circle then
                                    let mutable dy : int = y - (height / 2)
                                    if JMath.abs(dy) >= radius then
                                        jflow <- 200001
                                    if jflow = 0 then
                                        let mutable half : int = JR.d2i(float (JMath.sqrt(((float (radius) * float (float (radius))) - (float (dy) * float (float (dy)))))))
                                        inset <- JMath.max(0, ((width / 2) - half))
                                if jflow = 0 then
                                    graphics.drawRGB(this.row, 0, w, (left + inset), (top + y), (w - (2 * inset)), 1, true)
                                if jflow = 200001 then jflow <- 0
                                if jflow = 0 then y <- y + 1
                            if jflow = 100001 then jflow <- 0


