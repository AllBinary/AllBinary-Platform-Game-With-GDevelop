namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDDialogueBox =
    [<DefaultValue(false)>] val mutable lines : ArrayList
    [<DefaultValue(false)>] val mutable ids : ArrayList
    [<DefaultValue(false)>] val mutable labels : ArrayList
    [<DefaultValue(false)>] val mutable starts : ArrayList
    [<DefaultValue(false)>] val mutable ends : ArrayList
    [<DefaultValue(false)>] val mutable initialSpeed : float
    [<DefaultValue(false)>] val mutable openOnAdd : bool
    [<DefaultValue(false)>] val mutable anywhere : bool
    [<DefaultValue(false)>] val mutable initialPause : bool
    [<DefaultValue(false)>] val mutable escape : bool
    [<DefaultValue(false)>] val mutable initialPortrait : bool
    [<DefaultValue(false)>] val mutable closeAtEnd : bool
    [<DefaultValue(false)>] val mutable controls : bool
    [<DefaultValue(false)>] val mutable widthMode : string
    [<DefaultValue(false)>] val mutable spacing : int
    [<DefaultValue(false)>] val mutable style : int[]
    [<DefaultValue(false)>] val mutable bounds : int[]
    [<DefaultValue(false)>] val mutable current : int
    [<DefaultValue(false)>] val mutable focused : int
    [<DefaultValue(false)>] val mutable speed : float
    [<DefaultValue(false)>] val mutable revealed : float
    [<DefaultValue(false)>] val mutable priorScale : float
    [<DefaultValue(false)>] val mutable open__jfield : bool
    [<DefaultValue(false)>] val mutable pause : bool
    [<DefaultValue(false)>] val mutable portrait_jfield : bool
    [<DefaultValue(false)>] val mutable pendingClose : bool
    [<DefaultValue(false)>] val mutable layoutDirty : bool
    [<DefaultValue(false)>] val mutable picked_jfield : string
    [<DefaultValue(false)>] val mutable inputFrame : int64
    [<DefaultValue(false)>] val mutable openedFrame : int64
    [<DefaultValue(false)>] val mutable pickedFrame : int64
    [<DefaultValue(false)>] val mutable advancedFrame : int64
    [<DefaultValue(false)>] val mutable typedFrame : int64
    [<DefaultValue(false)>] val mutable finishedFrame : int64
    [<DefaultValue(false)>] static val mutable private jcell_EMPTY : GDDialogueBox
    static member EMPTY with get() : GDDialogueBox = (GDDialogueBox.jclinit(); GDDialogueBox.jcell_EMPTY) and set (jvalue: GDDialogueBox) = (GDDialogueBox.jclinit(); GDDialogueBox.jcell_EMPTY <- jvalue)
    static member WIDTH : int = 0
    static member HEIGHT : int = 1
    static member BODY_LEFT : int = 2
    static member BODY_TOP : int = 3
    static member BODY_WIDTH : int = 4
    static member FULL_LEFT : int = 5
    static member BUTTON_WIDTH : int = 6
    static member BUTTON_HEIGHT : int = 7
    static member SIDE_MARGIN : int = 8
    static member MINIMUM_WIDTH : int = 9
    static member GAP : int = 10
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDDialogueBox.jclinitDone then GDDialogueBox.jclinitRun()
    static member private jclinitRun() : unit =
        GDDialogueBox.jclinitDone <- true
        try GDDialogueBox.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDDialogueBox.jcell_EMPTY <- (new GDDialogueBox(0.0, false, false, false, false, false, false, false, "", 0, (Array.zeroCreate<int> (0))))
        ()
    member this.jfields_GDDialogueBox() : unit =
        this.lines <- (new ArrayList())
        this.ids <- (new ArrayList())
        this.labels <- (new ArrayList())
        this.starts <- (new ArrayList())
        this.ends <- (new ArrayList())
        this.bounds <- (Array.zeroCreate<int> (0))
        this.priorScale <- 1.0
        this.picked_jfield <- ""
        this.inputFrame <- int64 (-1)
        this.openedFrame <- int64 (-1)
        this.pickedFrame <- int64 (-1)
        this.advancedFrame <- int64 (-1)
        this.typedFrame <- int64 (-1)
        this.finishedFrame <- int64 (-1)
        ()
    
    new (speed: float, openOnAdd: bool, anywhere: bool, pause: bool, escape: bool, portrait: bool, closeAtEnd: bool, controls: bool, widthMode: string, spacing: int, style: int[]) as this =
        GDDialogueBox.jclinit()
        {  }
        then
            this.jfields_GDDialogueBox()
            this.jctor1(speed, openOnAdd, anywhere, pause, escape, portrait, closeAtEnd, controls, widthMode, spacing, style)
    member this.jctor1(speed: float, openOnAdd: bool, anywhere: bool, pause: bool, escape: bool, portrait: bool, closeAtEnd: bool, controls: bool, widthMode: string, spacing: int, style: int[]) : unit =
        this.initialSpeed <- speed
        this.openOnAdd <- openOnAdd
        this.anywhere <- anywhere
        this.initialPause <- pause
        this.escape <- escape
        this.initialPortrait <- portrait
        this.closeAtEnd <- closeAtEnd
        this.controls <- controls
        this.widthMode <- widthMode
        this.spacing <- spacing
        this.style <- style
        this.reset()
        ()
    
    member this.reset() : unit =
        this.clear()
        this.open__jfield <- false
        this.pause <- this.initialPause
        this.portrait_jfield <- this.initialPortrait
        this.speed <- this.initialSpeed
        this.inputFrame <- int64 (-1)
        this.openedFrame <- int64 (-1)
        this.pickedFrame <- int64 (-1)
        this.finishedFrame <- int64 (-1)
        this.advancedFrame <- int64 (-1)
        this.typedFrame <- int64 (-1)
        this.picked_jfield <- ""
    
    member this.clear() : unit =
        ignore (this.lines.clear())
        ignore (this.ids.clear())
        ignore (this.labels.clear())
        this.current <- 0
        this.focused <- 0
        this.revealed <- 0.0
        this.layoutDirty <- true
        this.bounds <- (Array.zeroCreate<int> (0))
    
    member this.setPause(state: GDInstructionState, pause: bool) : unit =
        if this.open__jfield && (this.pause <> pause) then
            if pause then
                this.priorScale <- state.timeScale
                state.timeScale <- 0.0
            else
                state.timeScale <- this.priorScale
        this.pause <- pause
    
    member this.setPortrait(portrait: bool) : unit =
        this.portrait_jfield <- portrait
        this.layoutDirty <- true
    
    member this.setSpeed(speed: float) : unit =
        this.speed <- speed
        if speed <= (0.0) then
            this.skip()
    
    member this.open_(state: GDInstructionState) : unit =
        if (not (this.open__jfield)) && this.pause then
            this.priorScale <- state.timeScale
            state.timeScale <- 0.0
        this.open__jfield <- true
        this.openedFrame <- state.frameIndex()
        this.inputFrame <- this.openedFrame
        this.pendingClose <- false
        this.current <- 0
        this.loadLine()
        ()
    
    member this.close(state: GDInstructionState) : unit =
        if this.open__jfield && this.pause then
            state.timeScale <- this.priorScale
        this.open__jfield <- false
        this.pendingClose <- false
    
    member this.addLine(state: GDInstructionState, speaker: string, body: string, portrait: string, replace: bool) : unit =
        if replace then
            this.clear()
        ignore (this.lines.add((new GDDialogueBox_Line(speaker, body, portrait))))
        this.pendingClose <- false
        if (not (this.open__jfield)) && (this.openOnAdd || replace) then
            this.open_(state)
        elif this.lines.size() = 1 then
            this.loadLine()
    
    member this.addChoice(id_: string, label: string) : unit =
        ignore (this.ids.add(id_))
        ignore (this.labels.add(label))
        this.layoutDirty <- true
    
    member this.loadLine() : unit =
        this.focused <- 0
        this.revealed <- 0.0
        this.layoutDirty <- true
        if this.speed <= (0.0) then
            this.skip()
    
    member this.skip() : unit =
        if this.current < this.lines.size() then
            this.revealed <- float (JString.length(((box (this.lines.get(this.current)) :?> GDDialogueBox_Line)).body))
    
    member this.typing() : bool =
        (this.open__jfield && (this.current < this.lines.size())) && (this.revealed < (float (JString.length(((box (this.lines.get(this.current)) :?> GDDialogueBox_Line)).body))))
    
    member this.waiting() : bool =
        ((this.open__jfield && (not (this.typing()))) && ((this.current + 1) = this.lines.size())) && (not (this.ids.isEmpty()))
    
    member this.isOpen() : bool =
        this.open__jfield
    
    member this.finished(frame: int64) : bool =
        this.finishedFrame = frame
    
    member this.advanced(frame: int64) : bool =
        this.advancedFrame = frame
    
    member this.typed(frame: int64) : bool =
        this.typedFrame = frame
    
    member this.chose(frame: int64) : bool =
        this.pickedFrame = frame
    
    member this.picked(frame: int64) : string =
        (if this.chose(frame) then this.picked_jfield else "")
    
    member this.focusedChoice() : string =
        (if this.waiting() then ((box (this.ids.get(this.focused)) :?> string)) else "")
    
    member this.speaker() : string =
        (if this.lines.isEmpty() then "" else ((box (this.lines.get(this.current)) :?> GDDialogueBox_Line)).speaker)
    
    member this.portrait() : string =
        (if this.lines.isEmpty() then "" else ((box (this.lines.get(this.current)) :?> GDDialogueBox_Line)).portrait)
    
    member this.lineIndex() : int =
        this.current
    
    member this.lineCount() : int =
        this.lines.size()
    
    member this.advance(state: GDInstructionState) : unit =
        let mutable jflow = 0
        if (not (this.open__jfield)) || this.lines.isEmpty() then
            jflow <- 1
        if jflow = 0 then
            if this.typing() then
                this.skip()
            elif this.waiting() then
                this.picked_jfield <- (box (this.ids.get(this.focused)) :?> string)
                this.pickedFrame <- state.frameIndex()
                this.clear()
                this.pendingClose <- this.closeAtEnd
            elif (this.current + 1) < this.lines.size() then
                this.current <- this.current + 1
                this.advancedFrame <- state.frameIndex()
                this.loadLine()
            else
                this.finishedFrame <- state.frameIndex()
                this.clear()
                if this.closeAtEnd then
                    this.close(state)
    
    member this.input(state: GDInstructionState, layer: GDGameLayer) : unit =
        let mutable jflow = 0
        let mutable frame : int64 = state.frameIndex()
        if (not (this.open__jfield)) || (this.inputFrame = frame) then
            jflow <- 1
        if jflow = 0 then
            this.inputFrame <- frame
            if this.pendingClose then
                this.close(state)
                jflow <- 1
            if jflow = 0 then
                if this.typing() then
                    let mutable before : int = JR.d2i(float (this.revealed))
                    this.revealed <- JMath.min(float (JString.length(((box (this.lines.get(this.current)) :?> GDDialogueBox_Line)).body)), (this.revealed + (this.speed * state.dialogueDelta)))
                    if JR.d2i(float (this.revealed)) > before then
                        this.typedFrame <- frame
                if (((not (this.controls)) || (not (layer.isVisible()))) || (not (state.layerVisible(layer.gdObject.gdLayerName)))) || ((frame - this.openedFrame) < (2L)) then
                    jflow <- 1
                if jflow = 0 then
                    if this.escape && state.justPressed("Escape") then
                        this.close(state)
                        jflow <- 1
                    if jflow = 0 then
                        if this.waiting() then
                            if this.bounds.Length <> (2 + (4 * this.ids.size())) then
                                this.choiceBounds(layer.getYP(), (Array.zeroCreate<int> (0)))
                            let mutable hit : int = state.titleHit(layer, this.bounds)
                            if hit >= 0 then
                                this.focused <- hit
                                this.advance(state)
                                jflow <- 1
                            if jflow = 0 then
                                if state.justPressed("Up") || state.justPressed("w") then
                                    this.focused <- JR.irem(((this.focused + this.ids.size()) - 1), this.ids.size())
                                elif state.justPressed("Down") || state.justPressed("s") then
                                    this.focused <- JR.irem((this.focused + 1), this.ids.size())
                        elif (if this.anywhere then state.hasDialogueClick() else state.clicked(layer)) then
                            this.advance(state)
                            jflow <- 1
                        if jflow = 0 then
                            if state.justPressed("Space") || state.justPressed("Return") then
                                this.advance(state)
    
    member this.choiceBounds(originY: int, measured: int[]) : unit =
        let mutable width : int = this.style.[GDDialogueBox.WIDTH]
        let mutable height : int = this.style.[GDDialogueBox.HEIGHT]
        let mutable margin : int = this.style.[GDDialogueBox.SIDE_MARGIN]
        let mutable h : int = this.style.[GDDialogueBox.BUTTON_HEIGHT]
        let mutable stack : int = (this.ids.size() * (h + this.spacing)) - this.spacing
        let mutable gap : int = this.style.[GDDialogueBox.GAP]
        let mutable top : int = (if originY >= ((stack + gap) + 8) then (-(stack)) - gap else height + gap)
        let mutable shape : int[] = (Array.zeroCreate<int> (2 + (4 * this.ids.size())))
        shape.[0] <- width
        shape.[1] <- height
        let mutable widest : int = 0
        let jarr1 = measured
        let mutable ji1 = 0
        while ji1 < jarr1.Length do
            let mutable label : int = jarr1.[ji1]
            ji1 <- ji1 + 1
            widest <- JMath.max(widest, label)
        let mutable i : int = 0
        while i < this.ids.size() do
            let mutable w : int = this.style.[GDDialogueBox.BUTTON_WIDTH]
            if (i < measured.Length) && JString.startsWith(this.widthMode, "Fit to") then
                let mutable text : int = (if JString.equals(this.widthMode, "Fit to each label") then measured.[i] else widest)
                w <- JMath.min((width - (2 * margin)), JMath.max(this.style.[GDDialogueBox.MINIMUM_WIDTH], (text + h)))
            let mutable start : int = 2 + (i * 4)
            shape.[start] <- (width - margin) - w
            shape.[start + 1] <- top + (i * (h + this.spacing))
            shape.[start + 2] <- w
            shape.[start + 3] <- h
            i <- i + 1
        this.bounds <- shape
    
    member this.layoutBodyText(text: string, font: Font, width: int) : unit =
        let mutable jflow = 0
        ignore (this.starts.clear())
        ignore (this.ends.clear())
        let mutable first : int = 0
        while jflow = 0 && (first < JString.length(text)) do
            let mutable end_ : int = first
            let mutable space : int = -1
            while jflow = 0 && ((end_ < JString.length(text)) && ((int (JString.charAt(text, end_))) <> int ('\n'))) do
                if (end_ > first) && (font.stringWidth(JString.substring(text, first, (end_ + 1))) > width) then
                    jflow <- 100004
                if jflow = 0 then
                    if (int (JString.charAt(text, end_))) = int (' ') then
                        space <- end_
                    end_ <- end_ + 1
                if jflow = 200004 then jflow <- 0
            if jflow = 100004 then jflow <- 0
            if jflow = 0 then
                if ((end_ < JString.length(text)) && ((int (JString.charAt(text, end_))) <> int ('\n'))) && (space > first) then
                    end_ <- space
                ignore (this.starts.add(Integer.valueOf(first)))
                ignore (this.ends.add(Integer.valueOf(end_)))
                first <- end_
                while (first < JString.length(text)) && ((int (JString.charAt(text, first))) = int (' ')) do
                    first <- first + 1
                if (first < JString.length(text)) && ((int (JString.charAt(text, first))) = int ('\n')) then
                    first <- first + 1
            if jflow = 200003 then jflow <- 0
        if jflow = 100003 then jflow <- 0
    
    member this.paint(graphics: Graphics, x: int, y: int, width: int, height: int) : unit =
        let mutable jflow = 0
        if (((not (this.open__jfield)) || this.lines.isEmpty()) || (width <= 0)) || (height <= 0) then
            jflow <- 1
        if jflow = 0 then
            let mutable line : GDDialogueBox_Line = (box (this.lines.get(this.current)) :?> GDDialogueBox_Line)
            let mutable previous : Font = graphics.getFont()
            let mutable color : int = graphics.getColor()
            let mutable sx : float = float (width) / (float (this.style.[GDDialogueBox.WIDTH]))
            let mutable sy : float = float (height) / (float (this.style.[GDDialogueBox.HEIGHT]))
            let mutable hasPortrait : bool = (this.portrait_jfield && (not (JString.isEmpty(line.portrait)))) && (this.style.[GDDialogueBox.FULL_LEFT] < this.style.[GDDialogueBox.BODY_LEFT])
            let mutable left : int = (if hasPortrait then this.style.[GDDialogueBox.BODY_LEFT] else this.style.[GDDialogueBox.FULL_LEFT])
            let mutable textWidth : int = JMath.max(1, JR.d2i(float (((float (((this.style.[GDDialogueBox.BODY_WIDTH] + this.style.[GDDialogueBox.BODY_LEFT]) - left))) * sx))))
            let mutable top : int = y + JR.d2i(float (((float (this.style.[GDDialogueBox.BODY_TOP])) * sy)))
            let mutable accent : int = (if this.style.[GDDialogueBox.WIDTH] > 800 then 0x296451 else 0x246181)
            try
                let mutable normal : Font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, JMath.max(10, (height / 11)))
                let mutable bold : Font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, JMath.max(10, (height / 11)))
                if this.layoutDirty then
                    this.layoutBodyText(line.body, normal, textWidth)
                    let mutable widths : int[] = (Array.zeroCreate<int> (this.labels.size()))
                    let mutable i : int = 0
                    while i < widths.Length do
                        widths.[i] <- JR.d2i(float (JMath.ceil(((float (bold.stringWidth((box (this.labels.get(i)) :?> string)))) / sx))))
                        i <- i + 1
                    this.choiceBounds(JR.d2i(float (((float (y)) / sy))), widths)
                    this.layoutDirty <- false
                GDSettingsDialog.box(graphics, x, (y + (height / 8)), width, ((height * 7) / 8), accent)
                GDSettingsDialog.box(graphics, (x + 4), ((y + (height / 8)) + 4), (width - 8), (((height * 7) / 8) - 8), 0x162338)
                graphics.setFont(bold)
                if not (JString.isEmpty(line.speaker)) then
                    let mutable plate : int = JMath.min(((width * 4) / 5), JMath.max((width / 4), (bold.stringWidth(line.speaker) + 40)))
                    GDSettingsDialog.box(graphics, (x + (width / 16)), y, plate, (height / 4), accent)
                    GDSettingsDialog.center(graphics, line.speaker, ((x + (width / 16)) + (plate / 2)), (y + (height / 8)))
                if hasPortrait then
                    let mutable inset : int = x + JR.d2i(float (((float (this.style.[GDDialogueBox.FULL_LEFT])) * sx)))
                    let mutable size : int = JR.d2i(float (((float ((left - this.style.[GDDialogueBox.FULL_LEFT]))) * sx))) - 14
                    GDSettingsDialog.box(graphics, inset, top, size, size, accent)
                    GDSettingsDialog.center(graphics, line.portrait, (inset + (size / 2)), (top + (size / 2)))
                graphics.setFont(normal)
                let mutable i : int = 0
                while jflow = 0 && (i < this.starts.size()) do
                    let mutable start : int = ((box (this.starts.get(i)) :?> Integer)).intValue()
                    let mutable end_ : int = JMath.min(((box (this.ends.get(i)) :?> Integer)).intValue(), JR.d2i(float (this.revealed)))
                    if end_ <= start then
                        jflow <- 200007
                    if jflow = 0 then
                        GDSettingsDialog.text(graphics, JString.substring(line.body, start, end_), (x + JR.d2i(float (((float (left)) * sx)))), ((top + (i * normal.getHeight())) + (normal.getHeight() / 2)), 0xffffff)
                    if jflow = 200007 then jflow <- 0
                    if jflow = 0 then i <- i + 1
                if jflow = 100007 then jflow <- 0
                if jflow = 0 then
                    if this.waiting() then
                        graphics.setFont(bold)
                        let mutable i : int = 0
                        while i < this.ids.size() do
                            let mutable start : int = 2 + (4 * i)
                            let mutable bx : int = x + JR.d2i(float (((float (this.bounds.[start])) * sx)))
                            let mutable by : int = y + JR.d2i(float (((float (this.bounds.[start + 1])) * sy)))
                            let mutable w : int = JR.d2i(float (((float (this.bounds.[start + 2])) * sx)))
                            let mutable h : int = JR.d2i(float (((float (this.bounds.[start + 3])) * sy)))
                            GDSettingsDialog.box(graphics, bx, by, w, h, (if i = this.focused then 0x8c5b26 else accent))
                            GDSettingsDialog.center(graphics, (box (this.labels.get(i)) :?> string), (bx + (w / 2)), (by + (h / 2)))
                            i <- i + 1
                    elif not (this.typing()) then
                        GDSettingsDialog.text(graphics, ">", ((x + width) - 46), ((y + height) - 34), 0xffdc84)
            finally
                graphics.setFont(previous)
                graphics.setColor(color)


[<AllowNullLiteral>]
type GDDialogueBox_Line =
    [<DefaultValue(false)>] val mutable speaker : string
    [<DefaultValue(false)>] val mutable body : string
    [<DefaultValue(false)>] val mutable portrait : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDDialogueBox_Line.jclinitDone then
            GDDialogueBox_Line.jclinitDone <- true
            GDDialogueBox_Line.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (speaker: string, body: string, portrait: string) as this =
        {  }
        then
            this.jctor1(speaker, body, portrait)
    member this.jctor1(speaker: string, body: string, portrait: string) : unit =
        this.speaker <- speaker
        this.body <- body
        this.portrait <- portrait
        ()


