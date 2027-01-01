namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDWindow =
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDWindow
    static member instance with get() : GDWindow = (GDWindow.jclinit(); GDWindow.jcell_instance) and set (jvalue: GDWindow) = (GDWindow.jclinit(); GDWindow.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDWindow.jclinitDone then GDWindow.jclinitRun()
    static member private jclinitRun() : unit =
        GDWindow.jclinitDone <- true
        try GDWindow.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDWindow.jcell_instance <- (new GDWindow())
        ()
    new () =
        GDWindow.jclinit()
        {  }
    
    static member getInstance() : GDWindow =
        GDWindow.jclinit()
        GDWindow.instance
    
    static member install(window: GDWindow) : unit =
        GDWindow.jclinit()
        GDWindow.instance <- window
    
    abstract watchClose : unit -> unit
    default this.watchClose() : unit =
        ()
    
    abstract close : unit -> unit
    default this.close() : unit =
        ()


