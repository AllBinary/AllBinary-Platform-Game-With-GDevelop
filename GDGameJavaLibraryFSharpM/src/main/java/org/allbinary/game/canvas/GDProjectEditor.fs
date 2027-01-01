namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDProjectEditor =
    [<DefaultValue(false)>] static val mutable private jcell_service : GDProjectEditor
    static member service with get() : GDProjectEditor = (GDProjectEditor.jclinit(); GDProjectEditor.jcell_service) and set (jvalue: GDProjectEditor) = (GDProjectEditor.jclinit(); GDProjectEditor.jcell_service <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDProjectEditor.jclinitDone then GDProjectEditor.jclinitRun()
    static member private jclinitRun() : unit =
        GDProjectEditor.jclinitDone <- true
        try GDProjectEditor.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDProjectEditor.jcell_service <- (new GDProjectEditor())
        ()
    new () =
        GDProjectEditor.jclinit()
        {  }
    
    static member install(service: GDProjectEditor) : unit =
        GDProjectEditor.jclinit()
        GDProjectEditor.service <- service
    
    static member getInstance() : GDProjectEditor =
        GDProjectEditor.jclinit()
        GDProjectEditor.service
    
    abstract run : command: string * argument: string -> string
    default this.run(command: string, argument: string) : string =
        ""
    
    abstract text : part: string * row: int * key: string -> string
    default this.text(part: string, row: int, key: string) : string =
        ""
    
    abstract number : part: string * row: int * key: string -> int
    default this.number(part: string, row: int, key: string) : int =
        0
    
    abstract mayClose : unit -> bool
    default this.mayClose() : bool =
        true
    
    abstract paintPart : graphics: Graphics * part: string * x: int * y: int * width: int * height: int -> unit
    default this.paintPart(graphics: Graphics, part: string, x: int, y: int, width: int, height: int) : unit =
        ()


