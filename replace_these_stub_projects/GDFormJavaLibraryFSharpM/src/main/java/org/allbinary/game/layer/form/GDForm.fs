namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDForm =
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDForm.jclinitDone then
            GDForm.jclinitDone <- true
            GDForm.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new () =
        {  }
    
    abstract onEventRaw : keyCode: int * deviceId: int * repeated: bool -> unit
    default this.onEventRaw(keyCode: int, deviceId: int, repeated: bool) : unit =
        ()
    
    abstract submit : unit -> unit
    default this.submit() : unit =
        ()
    
    abstract open_ : unit -> unit
    default this.open_() : unit =
        ()
    
    abstract close : unit -> unit
    default this.close() : unit =
        ()
    
    abstract onMotionGestureEvent : motionGestureEvent: MotionGestureEvent -> unit
    default this.onMotionGestureEvent(motionGestureEvent: MotionGestureEvent) : unit =
        ()
    
    abstract onPressGameKeyEvent : gameKeyEvent: GameKeyEvent -> unit
    default this.onPressGameKeyEvent(gameKeyEvent: GameKeyEvent) : unit =
        ()
    
    abstract onDownGameKeyEvent : gameKeyEvent: GameKeyEvent -> unit
    default this.onDownGameKeyEvent(gameKeyEvent: GameKeyEvent) : unit =
        ()
    
    abstract onDownKeyEvent : keyInteger: GameKeyEvent -> unit
    default this.onDownKeyEvent(keyInteger: GameKeyEvent) : unit =
        ()
    
    abstract onDownKey : keyInteger: Integer -> unit
    default this.onDownKey(keyInteger: Integer) : unit =
        ()
    
    abstract onUpGameKeyEvent : gameKeyEvent: GameKeyEvent -> unit
    default this.onUpGameKeyEvent(gameKeyEvent: GameKeyEvent) : unit =
        ()
    
    abstract onEvent : eventObject: AllBinaryEventObject -> unit
    default this.onEvent(eventObject: AllBinaryEventObject) : unit =
        ()
    
    abstract append : gameLayerAsItem: GDGameLayer -> int
    default this.append(gameLayerAsItem: GDGameLayer) : int =
        -1
    
    abstract delete : itemNum: int -> unit
    default this.delete(itemNum: int) : unit =
        ()
    
    abstract deleteAll : unit -> unit
    default this.deleteAll() : unit =
        ()
    
    abstract get : itemNum: int -> GDGameLayer
    default this.get(itemNum: int) : GDGameLayer =
        raise ((new JRuntimeException()))
    
    abstract getHeight : unit -> int
    default this.getHeight() : int =
        -1
    
    abstract getWidth : unit -> int
    default this.getWidth() : int =
        -1
    
    abstract insert : itemNum: int * gameLayerAsItem: GDGameLayer -> unit
    default this.insert(itemNum: int, gameLayerAsItem: GDGameLayer) : unit =
        ()
    
    abstract set : itemNum: int * gameLayerAsItem: GDGameLayer -> unit
    default this.set(itemNum: int, gameLayerAsItem: GDGameLayer) : unit =
        ()
    
    abstract setItemStateListener : iListener: GDGameLayerItemStateListener -> unit
    default this.setItemStateListener(iListener: GDGameLayerItemStateListener) : unit =
        ()
    
    abstract size : unit -> int
    default this.size() : int =
        0
    
    abstract fireItemStateListener : gameLayerAsItem: GDGameLayer -> unit
    default this.fireItemStateListener(gameLayerAsItem: GDGameLayer) : unit =
        ()
    
    abstract fireItemStateListener : unit -> unit
    default this.fireItemStateListener() : unit =
        ()
    
    abstract hideNotify : unit -> unit
    default this.hideNotify() : unit =
        ()
    
    abstract keyPressed : keyCode: int -> unit
    default this.keyPressed(keyCode: int) : unit =
        ()
    
    abstract keyReleased : keyCode: int -> unit
    default this.keyReleased(keyCode: int) : unit =
        ()
    
    abstract keyRepeated : keyCode: int -> unit
    default this.keyRepeated(keyCode: int) : unit =
        ()
    
    abstract keyPressedByDevice : keyCode: int * deviceId: int -> unit
    default this.keyPressedByDevice(keyCode: int, deviceId: int) : unit =
        ()
    
    abstract keyReleasedByDevice : keyCode: int * deviceId: int -> unit
    default this.keyReleasedByDevice(keyCode: int, deviceId: int) : unit =
        ()
    
    abstract showNotify : unit -> unit
    default this.showNotify() : unit =
        ()
    
    abstract traverse : keyCode: int * top: int * bottom: int -> int
    default this.traverse(keyCode: int, top: int, bottom: int) : int =
        -1
    
    member this.getTopVisibleIndex(top: int) : int =
        -1
    
    member this.getBottomVisibleIndex(bottom: int) : int =
        -1
    
    member this.getHeightToItem(itemIndex: int) : int =
        -1
    
    abstract reset : unit -> unit
    default this.reset() : unit =
        ()
    interface RawKeyEventListener with
        member this.onEventRaw(jp0: int, jp1: int, jp2: bool) : unit = this.onEventRaw(jp0, jp1, jp2)
    interface DownKeyEventListenerInterface with
        member this.onDownKeyEvent(jp0: GameKeyEvent) : unit = this.onDownKeyEvent(jp0)
        member this.onDownKey(jp0: Integer) : unit = this.onDownKey(jp0)
    interface EventListenerInterface with
        member this.onEvent(jp0: AllBinaryEventObject) : unit = this.onEvent(jp0)


