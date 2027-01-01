namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDTextInputFocus =
    static member KEY_NONE : int = 0
    static member KEY_BACKSPACE : int = 1
    static member KEY_DELETE : int = 2
    static member KEY_LEFT : int = 3
    static member KEY_RIGHT : int = 4
    static member KEY_HOME : int = 5
    static member KEY_END : int = 6
    static member KEY_ENTER : int = 7
    static member KEY_ESCAPE : int = 8
    [<DefaultValue(false)>] static val mutable private jcell_service : GDTextInputFocus
    static member service with get() : GDTextInputFocus = (GDTextInputFocus.jclinit(); GDTextInputFocus.jcell_service) and set (jvalue: GDTextInputFocus) = (GDTextInputFocus.jclinit(); GDTextInputFocus.jcell_service <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDTextInputFocus.jclinitDone then GDTextInputFocus.jclinitRun()
    static member private jclinitRun() : unit =
        GDTextInputFocus.jclinitDone <- true
        try GDTextInputFocus.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDTextInputFocus.jcell_service <- (new GDTextInputFocus())
        ()
    new () =
        GDTextInputFocus.jclinit()
        {  }
    
    static member install(service: GDTextInputFocus) : unit =
        GDTextInputFocus.jclinit()
        GDTextInputFocus.service <- service
    
    static member getInstance() : GDTextInputFocus =
        GDTextInputFocus.jclinit()
        GDTextInputFocus.service
    
    abstract focus : layer: GDGameLayer -> unit
    default this.focus(layer: GDGameLayer) : unit =
        ignore (layer.getDimensionalBehavior().getAnimationBehavior().setFocus(true))
        ()
    
    abstract click : layer: GDGameLayer * inside: bool -> unit
    default this.click(layer: GDGameLayer, inside: bool) : unit =
        ignore (layer.getDimensionalBehavior().getAnimationBehavior().setFocus(inside))
        ()
    
    abstract submissions : layer: GDGameLayer -> int
    default this.submissions(layer: GDGameLayer) : int =
        0
    
    abstract press : layer: GDGameLayer * x: int -> unit
    default this.press(layer: GDGameLayer, x: int) : unit =
        ()
    
    abstract key : key: int * character: char * isShift: bool * isControl: bool -> bool
    default this.key(key: int, character: char, isShift: bool, isControl: bool) : bool =
        false
    
    abstract copy : isCut: bool -> string
    default this.copy(isCut: bool) : string =
        ""
    
    abstract paste : text: string -> bool
    default this.paste(text: string) : bool =
        false


