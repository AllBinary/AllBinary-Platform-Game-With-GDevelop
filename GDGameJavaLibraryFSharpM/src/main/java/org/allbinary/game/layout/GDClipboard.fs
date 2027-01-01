namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDClipboard =
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDClipboard
    static member instance with get() : GDClipboard = (GDClipboard.jclinit(); GDClipboard.jcell_instance) and set (jvalue: GDClipboard) = (GDClipboard.jclinit(); GDClipboard.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDClipboard.jclinitDone then GDClipboard.jclinitRun()
    static member private jclinitRun() : unit =
        GDClipboard.jclinitDone <- true
        try GDClipboard.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDClipboard.jcell_instance <- (new GDClipboard())
        ()
    new () =
        GDClipboard.jclinit()
        {  }
    
    static member getInstance() : GDClipboard =
        GDClipboard.jclinit()
        GDClipboard.instance
    
    static member install(clipboard: GDClipboard) : unit =
        GDClipboard.jclinit()
        GDClipboard.instance <- clipboard
    
    abstract watchPaste : unit -> unit
    default this.watchPaste() : unit =
        ()


