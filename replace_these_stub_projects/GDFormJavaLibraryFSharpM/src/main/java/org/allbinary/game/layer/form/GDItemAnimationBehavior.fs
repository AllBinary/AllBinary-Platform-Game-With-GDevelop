namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDItemAnimationBehavior =
    inherit GDAnimationBehaviorBase
    [<DefaultValue(false)>] val mutable gameKeyFactory : GameKeyFactory
    [<DefaultValue(false)>] val mutable hasFocus_jfield : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDItemAnimationBehavior.jclinitDone then
            GDItemAnimationBehavior.jclinitDone <- true
            GDItemAnimationBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        { inherit GDAnimationBehaviorBase() }
        then
            this.jfields_GDItemAnimationBehavior()
    member this.jfields_GDItemAnimationBehavior() : unit =
        this.gameKeyFactory <- GameKeyFactory.getInstance()
        ()
    
    abstract select_ : gameKey: GameKey * keyCode: int -> int
    default this.select_(gameKey: GameKey, keyCode: int) : int =
        0
    
    abstract onMotionGestureEvent : motionGestureEvent: MotionGestureEvent -> unit
    default this.onMotionGestureEvent(motionGestureEvent: MotionGestureEvent) : unit =
        ()
    
    abstract keyPressed : keyCode: int -> unit
    default this.keyPressed(keyCode: int) : unit =
        ()
    
    abstract isFocusable : unit -> bool
    default this.isFocusable() : bool =
        true
    
    abstract setFocus : hasFocus: bool -> unit
    default this.setFocus(hasFocus: bool) : unit =
        this.hasFocus_jfield <- hasFocus
    
    abstract hasFocus : unit -> bool
    default this.hasFocus() : bool =
        this.hasFocus_jfield
    
    abstract traverse : gameKeyCode: int * top: int * bottom: int * action: bool -> int
    default this.traverse(gameKeyCode: int, top: int, bottom: int, action: bool) : int =
        0


