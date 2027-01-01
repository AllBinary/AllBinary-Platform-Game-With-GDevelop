namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDSwtPointer =
    inherit GDPointer
    [<DefaultValue(false)>] val mutable tracking : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSwtPointer.jclinitDone then
            GDSwtPointer.jclinitDone <- true
            GDSwtPointer.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        { inherit GDPointer() }
    
    override this.watchButtons() : unit =
        let mutable jflow = 0
        let mutable display : EclipseDisplay = EclipseDisplay.getDefault()
        if display.isDisposed() then
            jflow <- 1
        if jflow = 0 then
            display.asyncExec((new GDSwtPointer_jAnon1(this, display)))
        ()
    
    member this.track(display: EclipseDisplay) : unit =
        let mutable jflow = 0
        if this.tracking || display.isDisposed() then
            jflow <- 1
        if jflow = 0 then
            this.tracking <- true
            display.addFilter(SWT.MouseDown, (new GDSwtPointer_jAnon2(this)))
        ()
    
    override this.updateCursor(show: bool) : unit =
        let mutable jflow = 0
        let mutable display : EclipseDisplay = EclipseDisplay.getDefault()
        if display.isDisposed() then
            jflow <- 1
        if jflow = 0 then
            display.asyncExec((new GDSwtPointer_jAnon3(this, display, show)))
        ()
    
    member this.updateShells(display: EclipseDisplay, show: bool) : unit =
        let mutable jflow = 0
        let mutable key : string = "GDSwtPointer"
        let jarr1 = JR.toArray(display.getShells())
        let mutable ji1 = 0
        while jflow = 0 && (ji1 < jarr1.Length) do
            let mutable shell : Shell = (box (jarr1.[ji1]) :?> Shell)
            ji1 <- ji1 + 1
            if shell.isDisposed() || (not (JR.same(shell.getParent(), null))) then
                jflow <- 200001
            if jflow = 0 then
                if show then
                    if (box (shell.getData(key)) :? Cursor) then
                        shell.setCursor((box (shell.getData((JR.nn(key) + JR.nn(".original")))) :?> Cursor))
                else
                    if not (((box (shell.getData(key)) :? Cursor))) then
                        shell.setData(key, this.hiddenCursor(display, shell))
                    if not (JR.same(shell.getCursor(), shell.getData(key))) then
                        shell.setData((JR.nn(key) + JR.nn(".original")), shell.getCursor())
                        shell.setCursor((box (shell.getData(key)) :?> Cursor))
            if jflow = 200001 then jflow <- 0
        if jflow = 100001 then jflow <- 0
    
    member this.hiddenCursor(display: EclipseDisplay, shell: Shell) : Cursor =
        let mutable image : ImageData = (new ImageData(16, 16, 24, (new PaletteData(0xff0000, 0xff00, 0xff))))
        image.alphaData <- (Array.zeroCreate<sbyte> (256))
        let mutable hidden : Cursor = (new Cursor(display, image, 0, 0))
        shell.addListener(SWT.Dispose, (new GDSwtPointer_jAnon4(this, hidden)))
        hidden


[<AllowNullLiteral>]
type GDSwtPointer_jAnon1 =
    [<DefaultValue(false)>] val mutable jouter : GDSwtPointer
    [<DefaultValue(false)>] val mutable jc_display : EclipseDisplay
    new (jouter: GDSwtPointer, jc_display: EclipseDisplay) as this =
        {  }
        then
            this.jouter <- jouter
            this.jc_display <- jc_display
            ()
    member this.run() : unit =
        this.jouter.track(this.jc_display)
        ()
    interface Runnable with
        member this.run() : unit = this.run()


[<AllowNullLiteral>]
type GDSwtPointer_jAnon2 =
    [<DefaultValue(false)>] val mutable jouter : GDSwtPointer
    new (jouter: GDSwtPointer) as this =
        {  }
        then
            this.jouter <- jouter
            ()
    member this.handleEvent(event_: Event) : unit =
        this.jouter.recordButton(event_.button)
        ()
    interface Listener with
        member this.handleEvent(jp0: Event) : unit = this.handleEvent(jp0)


[<AllowNullLiteral>]
type GDSwtPointer_jAnon3 =
    [<DefaultValue(false)>] val mutable jouter : GDSwtPointer
    [<DefaultValue(false)>] val mutable jc_display : EclipseDisplay
    [<DefaultValue(false)>] val mutable jc_show : bool
    new (jouter: GDSwtPointer, jc_display: EclipseDisplay, jc_show: bool) as this =
        {  }
        then
            this.jouter <- jouter
            this.jc_display <- jc_display
            this.jc_show <- jc_show
            ()
    member this.run() : unit =
        this.jouter.updateShells(this.jc_display, this.jc_show)
        ()
    interface Runnable with
        member this.run() : unit = this.run()


[<AllowNullLiteral>]
type GDSwtPointer_jAnon4 =
    [<DefaultValue(false)>] val mutable jouter : GDSwtPointer
    [<DefaultValue(false)>] val mutable jc_hidden : Cursor
    new (jouter: GDSwtPointer, jc_hidden: Cursor) as this =
        {  }
        then
            this.jouter <- jouter
            this.jc_hidden <- jc_hidden
            ()
    member this.handleEvent(event_: Event) : unit =
        this.jc_hidden.dispose()
        ()
    interface Listener with
        member this.handleEvent(jp0: Event) : unit = this.handleEvent(jp0)


