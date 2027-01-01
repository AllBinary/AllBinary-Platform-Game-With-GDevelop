namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDPointer =
    [<DefaultValue(false)>] val mutable visible : bool
    [<DefaultValue(false)>] val mutable latestButton_jfield : int
    [<DefaultValue(false)>] val mutable rightPresses_jfield : int
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDPointer
    static member instance with get() : GDPointer = (GDPointer.jclinit(); GDPointer.jcell_instance) and set (jvalue: GDPointer) = (GDPointer.jclinit(); GDPointer.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPointer.jclinitDone then GDPointer.jclinitRun()
    static member private jclinitRun() : unit =
        GDPointer.jclinitDone <- true
        try GDPointer.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDPointer.jcell_instance <- (new GDPointer())
        ()
    new () as this =
        GDPointer.jclinit()
        {  }
        then
            this.jfields_GDPointer()
    member this.jfields_GDPointer() : unit =
        this.visible <- true
        this.latestButton_jfield <- 1
        ()
    
    abstract watchButtons : unit -> unit
    default this.watchButtons() : unit =
        ()
    
    member this.recordButton(button: int) : unit =
        if button = 3 then
            this.rightPresses_jfield <- this.rightPresses_jfield + 1
        this.latestButton_jfield <- button
    
    member this.rightPresses() : int =
        this.rightPresses_jfield
    
    member this.latestButton() : int =
        this.latestButton_jfield
    
    static member getInstance() : GDPointer =
        GDPointer.jclinit()
        GDPointer.instance
    
    static member install(pointer: GDPointer) : unit =
        GDPointer.jclinit()
        GDPointer.instance <- pointer
    
    member this.setVisible(show: bool) : unit =
        if this.visible <> show then
            this.visible <- show
            this.updateCursor(show)
    
    abstract updateCursor : show: bool -> unit
    default this.updateCursor(show: bool) : unit =
        ()


