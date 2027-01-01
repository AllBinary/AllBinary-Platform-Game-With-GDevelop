namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDScreenshot =
    [<DefaultValue(false)>] static val mutable private jcell_backend : GDScreenshot
    static member backend with get() : GDScreenshot = (GDScreenshot.jclinit(); GDScreenshot.jcell_backend) and set (jvalue: GDScreenshot) = (GDScreenshot.jclinit(); GDScreenshot.jcell_backend <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDScreenshot.jclinitDone then GDScreenshot.jclinitRun()
    static member private jclinitRun() : unit =
        GDScreenshot.jclinitDone <- true
        try GDScreenshot.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDScreenshot.jcell_backend <- (new GDScreenshot())
        ()
    new () =
        GDScreenshot.jclinit()
        {  }
    
    static member install(service: GDScreenshot) : unit =
        GDScreenshot.jclinit()
        GDScreenshot.backend <- service
    
    static member getInstance() : GDScreenshot =
        GDScreenshot.jclinit()
        GDScreenshot.backend
    
    abstract desktopPath : unit -> string
    default this.desktopPath() : string =
        (new File(JSystem.getProperty("user.home"), "Desktop")).getPath()
    
    abstract save : filename: string -> unit
    default this.save(filename: string) : unit =
        raise ((new JUnsupportedOperationException("No screenshot backend installed")))


