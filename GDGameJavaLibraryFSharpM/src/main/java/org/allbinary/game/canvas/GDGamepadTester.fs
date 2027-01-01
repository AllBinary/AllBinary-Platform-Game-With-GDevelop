namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDGamepadTester =
    [<DefaultValue(false)>] val mutable state : GDInstructionState
    [<DefaultValue(false)>] val mutable controls : ArrayList
    [<DefaultValue(false)>] val mutable sceneWidth : int
    [<DefaultValue(false)>] val mutable sceneHeight : int
    [<DefaultValue(false)>] val mutable width_jfield : int
    [<DefaultValue(false)>] val mutable height_jfield : int
    [<DefaultValue(false)>] val mutable player : int
    [<DefaultValue(false)>] static val mutable private jcell_NONE : GDGamepadTester[]
    static member NONE with get() : GDGamepadTester[] = (GDGamepadTester.jclinit(); GDGamepadTester.jcell_NONE) and set (jvalue: GDGamepadTester[]) = (GDGamepadTester.jclinit(); GDGamepadTester.jcell_NONE <- jvalue)
    static member CELL : int = 100
    static member MARKER : int = 16
    static member TRAVEL : int = 34
    static member WHITE : int = 0xffffff
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGamepadTester.jclinitDone then GDGamepadTester.jclinitRun()
    static member private jclinitRun() : unit =
        GDGamepadTester.jclinitDone <- true
        try GDGamepadTester.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDGamepadTester.jcell_NONE <- (Array.zeroCreate<GDGamepadTester> (0))
        ()
    member this.jfields_GDGamepadTester() : unit =
        this.controls <- (new ArrayList())
        ()
    
    new (state: GDInstructionState, player: int, specs: string[][], width: int, height: int, sceneWidth: int, sceneHeight: int) as this =
        GDGamepadTester.jclinit()
        {  }
        then
            this.jfields_GDGamepadTester()
            this.jctor1(state, player, specs, width, height, sceneWidth, sceneHeight)
    member this.jctor1(state: GDInstructionState, player: int, specs: string[][], width: int, height: int, sceneWidth: int, sceneHeight: int) : unit =
        this.state <- state
        this.player <- player
        this.width_jfield <- width
        this.height_jfield <- height
        this.sceneWidth <- sceneWidth
        this.sceneHeight <- sceneHeight
        let jarr1 = specs
        let mutable ji1 = 0
        while ji1 < jarr1.Length do
            let mutable spec : string[] = jarr1.[ji1]
            ji1 <- ji1 + 1
            if (spec.Length = 5) && (not (JString.isEmpty(spec.[2]))) then
                ignore (this.controls.add((new Control(state, spec))))
        ()
    
    member this.connected() : bool =
        not (JString.isEmpty(this.state.gamepadType(this.player)))
    
    member this.direction() : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        if this.state.buttonHeld(this.player, "Right") then
            jret <- "Right"
            jflow <- 1
        if jflow = 0 then
            if this.state.buttonHeld(this.player, "Left") then
                jret <- "Left"
                jflow <- 1
            if jflow = 0 then
                if this.state.buttonHeld(this.player, "Down") then
                    jret <- "Down"
                    jflow <- 1
                if jflow = 0 then
                    if this.state.buttonHeld(this.player, "Up") then
                        jret <- "Up"
                        jflow <- 1
                    if jflow = 0 then
                        jret <- "Default"
                        jflow <- 1
        jret
    
    member this.offset(right: bool, vertical: bool) : int =
        JMath.round((float32 (float32 (GDGamepadTester.TRAVEL)) * this.state.axisValue(this.player, (if right then "Right" else "Left"), (if vertical then "Vertical" else "Horizontal"))))
    
    member this.draw(graphics: Graphics, control: Control, left: int, top: int, scale: float, alpha: int, direction: string) : unit =
        let mutable jflow = 0
        if JString.equals("Dpad", control.name) && (not (JString.equals(direction, control.frame))) then
            jflow <- 1
        if jflow = 0 then
            let mutable down : bool = this.state.buttonHeld(this.player, control.button)
            let mutable x : int = control.x
            let mutable y : int = control.y
            let mutable w : int = GDGamepadTester.CELL
            let mutable h : int = GDGamepadTester.CELL
            if JString.equals("Cursor", control.frame) then
                let mutable right : bool = JString.equals("RightStick", control.name)
                w <- GDGamepadTester.MARKER
                h <- GDGamepadTester.MARKER
                x <- x + (((GDGamepadTester.CELL - w) / 2) + this.offset(right, false))
                y <- y + (((GDGamepadTester.CELL - h) / 2) + this.offset(right, true))
            elif JString.equals("Bar", control.frame) then
                if not (down) then
                    jflow <- 1
                if jflow = 0 then
                    x <- x + 14
                    y <- y + 90
                    w <- 72
                    h <- 6
            if jflow = 0 then
                let mutable screenX : int = left + int (JMath.round((float (float (x)) * scale)))
                let mutable screenY : int = top + int (JMath.round((float (float (y)) * scale)))
                let mutable screenW : int = int (JMath.round((float (float (w)) * scale)))
                let mutable screenH : int = int (JMath.round((float (float (h)) * scale)))
                if down && (not (JString.equals("Bar", control.frame))) then
                    graphics.setColor(0xfff7bd53)
                    graphics.fillRect(screenX, screenY, screenW, screenH)
                if ((alpha = 255) && (screenW = control.image.getSource().getWidth())) && (screenH = control.image.getSource().getHeight()) then
                    graphics.drawImage(control.image.getSource(), screenX, screenY, (Graphics.LEFT ||| Graphics.TOP))
                else
                    control.image.draw(graphics, screenX, screenY, 0, screenW, screenH, ((alpha <<< 24) ||| GDGamepadTester.WHITE))
    
    member this.paint(graphics: Graphics, layer: GDGameLayer, x: int, y: int) : unit =
        let mutable jflow = 0
        let mutable alpha : int = int (layer.gdObject.opacity)
        if alpha <= 0 then
            jflow <- 1
        if jflow = 0 then
            let mutable availableWidth : int = graphics.getClipWidth()
            let mutable availableHeight : int = graphics.getClipHeight()
            let mutable scale : float = (if (((this.sceneWidth > 0) && (this.sceneHeight > 0)) && (availableWidth > 0)) && (availableHeight > 0) then JMath.min(1.0, JMath.min((float (availableWidth) / float (float (this.sceneWidth))), (float (availableHeight) / float (float (this.sceneHeight))))) else float (1))
            let mutable left : int = int (JMath.round((float (float (x)) * scale)))
            let mutable top : int = int (JMath.round((float (float (y)) * scale)))
            let mutable oldColor : int = graphics.getColor()
            let mutable oldFont : Font = graphics.getFont()
            try
                let mutable online : bool = this.connected()
                graphics.setColor((if online then 0xff404040 else 0xff292929))
                graphics.fillRect(left, top, int (JMath.round((float (float (this.width_jfield)) * scale))), int (JMath.round((float (float (this.height_jfield)) * scale))))
                let mutable direction : string = this.direction()
                let jarr2 = JR.toArray(this.controls)
                let mutable ji2 = 0
                while ji2 < jarr2.Length do
                    let mutable control : Control = (box (jarr2.[ji2]) :?> Control)
                    ji2 <- ji2 + 1
                    this.draw(graphics, control, left, top, scale, alpha, direction)
                let mutable center : int = left + int (JMath.round((float (65.0) * scale)))
                graphics.setColor((if online then 0xffe4e4e4 else 0xff989898))
                graphics.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, JMath.max(12, JR.d2i(float ((float (46.0) * scale))))))
                graphics.drawString((JR.nn("P") + JR.str(this.player)), center, (top + JR.d2i(float ((float (53.0) * scale)))), (Graphics.HCENTER ||| Graphics.TOP))
                graphics.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_PLAIN, JMath.max(9, JR.d2i(float ((float (16.0) * scale))))))
                graphics.drawString((if online then "Connected" else "Disconnected"), center, (top + JR.d2i(float ((float (123.0) * scale)))), (Graphics.HCENTER ||| Graphics.TOP))
            finally
                graphics.setFont(oldFont)
                graphics.setColor(oldColor)


[<AllowNullLiteral>]
type Control =
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable frame : string
    [<DefaultValue(false)>] val mutable button : string
    [<DefaultValue(false)>] val mutable x : int
    [<DefaultValue(false)>] val mutable y : int
    [<DefaultValue(false)>] val mutable image : GDWorldImage
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Control.jclinitDone then
            Control.jclinitDone <- true
            Control.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (state: GDInstructionState, spec: string[]) as this =
        {  }
        then
            this.jctor1(state, spec)
    member this.jctor1(state: GDInstructionState, spec: string[]) : unit =
        this.name <- spec.[0]
        this.frame <- spec.[1]
        this.image <- state.worldImage(spec.[2]).[0]
        this.x <- JR.d2i(float (Double.parseDouble(spec.[3])))
        this.y <- JR.d2i(float (Double.parseDouble(spec.[4])))
        if JString.endsWith(this.name, "_Button") then
            this.button <- JString.substring(this.name, 0, (JString.length(this.name) - 7))
        elif JString.equals("LeftTrigger", this.name) then
            this.button <- "LT"
        elif JString.equals("RightTrigger", this.name) then
            this.button <- "RT"
        else
            this.button <- this.name
        ()


