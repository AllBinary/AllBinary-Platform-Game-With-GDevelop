namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDVoiceRecognition =
    [<DefaultValue(false)>] val mutable status_jfield : string
    [<DefaultValue(false)>] val mutable error_jfield : string
    [<DefaultValue(false)>] val mutable result_jfield : string
    [<DefaultValue(false)>] val mutable success_jfield : bool
    [<DefaultValue(false)>] val mutable failed_jfield : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDVoiceRecognition.jclinitDone then
            GDVoiceRecognition.jclinitDone <- true
            GDVoiceRecognition.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDVoiceRecognition()
    member this.jfields_GDVoiceRecognition() : unit =
        this.status_jfield <- ""
        this.error_jfield <- ""
        this.result_jfield <- ""
        ()
    
    abstract listen : language: string -> unit
    default this.listen(language: string) : unit =
        this.reject("Speech recognition unavailable")
        ()
    
    member this.begin_(message: string) : unit =
        this.success_jfield <- false
        this.failed_jfield <- false
        this.error_jfield <- ""
        this.result_jfield <- ""
        this.status_jfield <- message
    
    member this.reject(message: string) : unit =
        this.begin_(message)
        this.error_jfield <- message
        this.failed_jfield <- true
    
    member this.recognized(text: string) : unit =
        this.begin_("Recognized")
        this.result_jfield <- text
        this.success_jfield <- true
    
    abstract success : unit -> bool
    default this.success() : bool =
        this.success_jfield
    
    abstract failed : unit -> bool
    default this.failed() : bool =
        this.failed_jfield
    
    abstract status : unit -> string
    default this.status() : string =
        this.status_jfield
    
    abstract error : unit -> string
    default this.error() : string =
        this.error_jfield
    
    abstract result : unit -> string
    default this.result() : string =
        this.result_jfield


