namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDSwtWindow =
    inherit GDWindow
    [<DefaultValue(false)>] val mutable isWatching : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSwtWindow.jclinitDone then
            GDSwtWindow.jclinitDone <- true
            GDSwtWindow.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        { inherit GDWindow() }
    
    override this.watchClose() : unit =
        let mutable jflow = 0
        let mutable display : EclipseDisplay = EclipseDisplay.getDefault()
        if display.isDisposed() then
            jflow <- 1
        if jflow = 0 then
            display.asyncExec((new GDSwtWindow_jAnon1(this, display)))
        ()
    
    member this.watch(display: EclipseDisplay) : unit =
        let mutable jflow = 0
        if this.isWatching || display.isDisposed() then
            jflow <- 1
        if jflow = 0 then
            this.isWatching <- true
            display.addFilter(SWT.Close, (new GDSwtWindow_jAnon2(this)))
        ()
    
    override this.close() : unit =
        let mutable jflow = 0
        let mutable display : EclipseDisplay = EclipseDisplay.getDefault()
        if display.isDisposed() then
            jflow <- 1
        if jflow = 0 then
            display.asyncExec((new GDSwtWindow_jAnon3(this, display)))
        ()
    
    static member closeShells(display: EclipseDisplay) : unit =
        let mutable jflow = 0
        if display.isDisposed() then
            jflow <- 1
        if jflow = 0 then
            let mutable shells : Shell[] = display.getShells()
            let mutable index : int = 0
            while index < shells.Length do
                if (not (shells.[index].isDisposed())) && ((JR.same(shells.[index].getParent(), null))) then
                    shells.[index].dispose()
                index <- index + 1


[<AllowNullLiteral>]
type GDSwtWindow_jAnon1 =
    [<DefaultValue(false)>] val mutable jouter : GDSwtWindow
    [<DefaultValue(false)>] val mutable jc_display : EclipseDisplay
    new (jouter: GDSwtWindow, jc_display: EclipseDisplay) as this =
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
type GDSwtWindow_jAnon2 =
    [<DefaultValue(false)>] val mutable jouter : GDSwtWindow
    new (jouter: GDSwtWindow) as this =
        {  }
        then
            this.jouter <- jouter
            ()
    member this.handleEvent(event_: Event) : unit =
        let mutable jflow = 0
        if not (((box (event_.widget) :? Shell))) then
            jflow <- 1
        if jflow = 0 then
            let mutable shell : Shell = (box (event_.widget) :?> Shell)
            if (not (JR.same(shell.getParent(), null))) || GDProjectEditor.getInstance().mayClose() then
                jflow <- 1
            if jflow = 0 then
                event_.doit <- false
                event_.type_ <- SWT.None
                if shell.getMinimized() then
                    shell.setMinimized(false)
                shell.setActive()
        ()
    interface Listener with
        member this.handleEvent(jp0: Event) : unit = this.handleEvent(jp0)


[<AllowNullLiteral>]
type GDSwtWindow_jAnon3 =
    [<DefaultValue(false)>] val mutable jouter : GDSwtWindow
    [<DefaultValue(false)>] val mutable jc_display : EclipseDisplay
    new (jouter: GDSwtWindow, jc_display: EclipseDisplay) as this =
        {  }
        then
            this.jouter <- jouter
            this.jc_display <- jc_display
            ()
    member this.run() : unit =
        GDSwtWindow.closeShells(this.jc_display)
        ()
    interface Runnable with
        member this.run() : unit = this.run()


