namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDSwtClipboard =
    inherit GDClipboard
    [<DefaultValue(false)>] val mutable isWatching : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSwtClipboard.jclinitDone then
            GDSwtClipboard.jclinitDone <- true
            GDSwtClipboard.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        { inherit GDClipboard() }
    
    override this.watchPaste() : unit =
        let mutable jflow = 0
        let mutable display : EclipseDisplay = EclipseDisplay.getDefault()
        if display.isDisposed() then
            jflow <- 1
        if jflow = 0 then
            display.asyncExec((new GDSwtClipboard_jAnon1(this, display)))
        ()
    
    member this.watch(display: EclipseDisplay) : unit =
        let mutable jflow = 0
        if this.isWatching || display.isDisposed() then
            jflow <- 1
        if jflow = 0 then
            this.isWatching <- true
            display.addFilter(SWT.KeyDown, (new GDSwtClipboard_jAnon2(this, display)))
        ()
    
    static member isTaken(display: EclipseDisplay, event_: Event) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable keys : int = event_.stateMask &&& SWT.MODIFIER_MASK
        let mutable isControl : bool = (keys = SWT.MOD1) || (keys = (SWT.MOD1 ||| SWT.SHIFT))
        if ((keys = SWT.MOD1) && (event_.keyCode = int ('v'))) || ((keys = SWT.SHIFT) && (event_.keyCode = SWT.INSERT)) then
            jret <- GDSwtClipboard.paste(display)
            jflow <- 1
        if jflow = 0 then
            if (keys = SWT.MOD1) && ((event_.keyCode = int ('c')) || (event_.keyCode = int ('x'))) then
                let mutable text : string = GDTextInputFocus.getInstance().copy((event_.keyCode = int ('x')))
                if JString.length(text) > 0 then
                    GDSwtClipboard.copy(display, text)
                    jret <- true
                    jflow <- 1
            if jflow = 0 then
                let mutable typed : char = (if (isControl && (event_.keyCode > 31)) && (event_.keyCode < 127) then char (event_.keyCode) else event_.character)
                jret <- GDTextInputFocus.getInstance().key(GDSwtClipboard.key(event_.keyCode), (if ((int (typed)) < 32) || ((int (typed)) = 127) then char (0) else typed), ((keys &&& SWT.SHIFT) <> 0), isControl)
                jflow <- 1
        jret
    
    static member key(code: int) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if code = (int (SWT.BS)) then
            jret <- GDTextInputFocus.KEY_BACKSPACE
            jflow <- 1
        if jflow = 0 then
            if code = (int (SWT.DEL)) then
                jret <- GDTextInputFocus.KEY_DELETE
                jflow <- 1
            if jflow = 0 then
                if code = SWT.ARROW_LEFT then
                    jret <- GDTextInputFocus.KEY_LEFT
                    jflow <- 1
                if jflow = 0 then
                    if code = SWT.ARROW_RIGHT then
                        jret <- GDTextInputFocus.KEY_RIGHT
                        jflow <- 1
                    if jflow = 0 then
                        if code = SWT.HOME then
                            jret <- GDTextInputFocus.KEY_HOME
                            jflow <- 1
                        if jflow = 0 then
                            if code = SWT.END then
                                jret <- GDTextInputFocus.KEY_END
                                jflow <- 1
                            if jflow = 0 then
                                if (code = (int (SWT.CR))) || (code = SWT.KEYPAD_CR) then
                                    jret <- GDTextInputFocus.KEY_ENTER
                                    jflow <- 1
                                if jflow = 0 then
                                    jret <- (if code = (int (SWT.ESC)) then GDTextInputFocus.KEY_ESCAPE else GDTextInputFocus.KEY_NONE)
                                    jflow <- 1
        jret
    
    static member copy(display: EclipseDisplay, text: string) : unit =
        let mutable clipboard : Clipboard = (new Clipboard(display))
        try
            clipboard.setContents(([| text |] : obj[]), ([| TextTransfer.getInstance() |] : Transfer[]))
        finally
            clipboard.dispose()
    
    static member paste(display: EclipseDisplay) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable clipboard : Clipboard = (new Clipboard(display))
        try
            let mutable text : obj = clipboard.getContents(TextTransfer.getInstance())
            jret <- GDTextInputFocus.getInstance().paste((if (JR.same(text, null)) then "" else text.ToString()))
            jflow <- 1
        finally
            clipboard.dispose()
        jret


[<AllowNullLiteral>]
type GDSwtClipboard_jAnon1 =
    [<DefaultValue(false)>] val mutable jouter : GDSwtClipboard
    [<DefaultValue(false)>] val mutable jc_display : EclipseDisplay
    new (jouter: GDSwtClipboard, jc_display: EclipseDisplay) as this =
        {  }
        then
            this.jouter <- jouter
            this.jc_display <- jc_display
            ()
    member this.run() : unit =
        this.jouter.watch(this.jc_display)
        ()
    interface Runnable with
        member this.run() : unit = this.run()


[<AllowNullLiteral>]
type GDSwtClipboard_jAnon2 =
    [<DefaultValue(false)>] val mutable jouter : GDSwtClipboard
    [<DefaultValue(false)>] val mutable jc_display : EclipseDisplay
    new (jouter: GDSwtClipboard, jc_display: EclipseDisplay) as this =
        {  }
        then
            this.jouter <- jouter
            this.jc_display <- jc_display
            ()
    member this.handleEvent(event_: Event) : unit =
        if GDSwtClipboard.isTaken(this.jc_display, event_) then
            event_.type_ <- SWT.None
            event_.doit <- false
    interface Listener with
        member this.handleEvent(jp0: Event) : unit = this.handleEvent(jp0)


