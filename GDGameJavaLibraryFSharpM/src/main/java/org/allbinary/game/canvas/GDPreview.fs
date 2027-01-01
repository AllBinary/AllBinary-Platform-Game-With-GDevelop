namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDPreview =
    [<DefaultValue(false)>] static val mutable private jcell_service : GDPreview
    static member service with get() : GDPreview = (GDPreview.jclinit(); GDPreview.jcell_service) and set (jvalue: GDPreview) = (GDPreview.jclinit(); GDPreview.jcell_service <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPreview.jclinitDone then GDPreview.jclinitRun()
    static member private jclinitRun() : unit =
        GDPreview.jclinitDone <- true
        try GDPreview.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDPreview.jcell_service <- (new GDPreview())
        ()
    new () =
        GDPreview.jclinit()
        {  }
    
    static member install(service: GDPreview) : unit =
        GDPreview.jclinit()
        GDPreview.service <- service
    
    static member getInstance() : GDPreview =
        GDPreview.jclinit()
        GDPreview.service
    
    abstract load : path: string -> unit
    default this.load(path: string) : unit =
        ()
    
    abstract show : unit -> unit
    default this.show() : unit =
        ()
    
    abstract show : path: string * text: string -> unit
    default this.show(path: string, text: string) : unit =
        ()


