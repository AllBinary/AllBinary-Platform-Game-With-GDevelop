namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 * 
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 * 
 * Created By: Travis Berthelot 
 *  
 *)

[<AllowNullLiteral>]
type GDFormInput =
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDFormInput.jclinitDone then
            GDFormInput.jclinitDone <- true
            GDFormInput.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        {  }
    
    abstract onEventRaw : keyCode: int * deviceId: int * repeated: bool -> unit
    default this.onEventRaw(keyCode: int, deviceId: int, repeated: bool) : unit =
        ()
    
    abstract onEvent : eventObject: AllBinaryEventObject -> unit
    default this.onEvent(eventObject: AllBinaryEventObject) : unit =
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
    
    abstract onMotionGestureEvent : motionGestureEvent: MotionGestureEvent -> unit
    default this.onMotionGestureEvent(motionGestureEvent: MotionGestureEvent) : unit =
        ()
    
    abstract onScrolledMotionGestureEvent : motionGestureEvent: MotionGestureEvent -> unit
    default this.onScrolledMotionGestureEvent(motionGestureEvent: MotionGestureEvent) : unit =
        ()
    
    abstract keyPressed : keyCode: int -> unit
    default this.keyPressed(keyCode: int) : unit =
        ()
    
    abstract keyReleased : keyCode: int -> unit
    default this.keyReleased(keyCode: int) : unit =
        ()
    
    abstract keyPressedByDevice : keyCode: int * deviceId: int -> unit
    default this.keyPressedByDevice(keyCode: int, deviceId: int) : unit =
        ()
    
    abstract keyReleasedByDevice : keyCode: int * deviceId: int -> unit
    default this.keyReleasedByDevice(keyCode: int, deviceId: int) : unit =
        ()
    
    abstract reset : unit -> unit
    default this.reset() : unit =
        ()
    interface KeyInterface with
        member this.keyPressed(jp0: int) : unit = this.keyPressed(jp0)
        member this.keyReleased(jp0: int) : unit = this.keyReleased(jp0)
        member this.keyPressedByDevice(jp0: int, jp1: int) : unit = this.keyPressedByDevice(jp0, jp1)
        member this.keyReleasedByDevice(jp0: int, jp1: int) : unit = this.keyReleasedByDevice(jp0, jp1)
    interface DownGameKeyEventListenerInterface with
        member this.onDownGameKeyEvent(jp0: GameKeyEvent) : unit = this.onDownGameKeyEvent(jp0)
    interface BaseMotionGestureEventListener with
        member this.onMotionGestureEvent(jp0: MotionGestureEvent) : unit = this.onMotionGestureEvent(jp0)
        member this.onScrolledMotionGestureEvent(jp0: MotionGestureEvent) : unit = this.onScrolledMotionGestureEvent(jp0)
    interface RawKeyEventListener with
        member this.onEventRaw(jp0: int, jp1: int, jp2: bool) : unit = this.onEventRaw(jp0, jp1, jp2)
    interface DownKeyEventListenerInterface with
        member this.onDownKeyEvent(jp0: GameKeyEvent) : unit = this.onDownKeyEvent(jp0)
        member this.onDownKey(jp0: Integer) : unit = this.onDownKey(jp0)
    interface EventListenerInterface with
        member this.onEvent(jp0: AllBinaryEventObject) : unit = this.onEvent(jp0)


