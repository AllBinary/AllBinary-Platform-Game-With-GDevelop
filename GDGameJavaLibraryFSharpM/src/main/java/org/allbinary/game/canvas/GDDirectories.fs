namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDDirectories =
    static member OK : string = "ok"
    static member ERROR : string = "error"
    [<DefaultValue(false)>] static val mutable private jcell_service : GDDirectories
    static member service with get() : GDDirectories = (GDDirectories.jclinit(); GDDirectories.jcell_service) and set (jvalue: GDDirectories) = (GDDirectories.jclinit(); GDDirectories.jcell_service <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDDirectories.jclinitDone then GDDirectories.jclinitRun()
    static member private jclinitRun() : unit =
        GDDirectories.jclinitDone <- true
        try GDDirectories.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDDirectories.jcell_service <- (new GDDirectories())
        ()
    new () =
        GDDirectories.jclinit()
        {  }
    
    static member install(service: GDDirectories) : unit =
        GDDirectories.jclinit()
        GDDirectories.service <- service
    
    static member getInstance() : GDDirectories =
        GDDirectories.jclinit()
        GDDirectories.service
    
    abstract desktopPath : unit -> string
    default this.desktopPath() : string =
        FileSystem.DesktopPath()
    
    abstract documentsPath : unit -> string
    default this.documentsPath() : string =
        ""
    
    abstract makeDirectory : path: string -> bool
    default this.makeDirectory(path: string) : bool =
        false


