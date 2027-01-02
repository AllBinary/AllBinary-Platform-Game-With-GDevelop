namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
type GDMotionGestureEventListener =
    [<DefaultValue(false)>] val mutable initialized : bool
    [<DefaultValue(false)>] static val mutable private jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER : GDMotionGestureEventListener
    static member NULL_GD_MOTION_GESTURE_EVENT_LISTENER with get() : GDMotionGestureEventListener = (GDMotionGestureEventListener.jclinit(); GDMotionGestureEventListener.jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER) and set (jvalue: GDMotionGestureEventListener) = (GDMotionGestureEventListener.jclinit(); GDMotionGestureEventListener.jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDMotionGestureEventListener.jclinitDone then GDMotionGestureEventListener.jclinitRun()
    static member private jclinitRun() : unit =
        GDMotionGestureEventListener.jclinitDone <- true
        try GDMotionGestureEventListener.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDMotionGestureEventListener.jcell_NULL_GD_MOTION_GESTURE_EVENT_LISTENER <- (new GDMotionGestureEventListener())
        ()
    new () as this =
        GDMotionGestureEventListener.jclinit()
        {  }
        then
            this.jfields_GDMotionGestureEventListener()
    member this.jfields_GDMotionGestureEventListener() : unit =
        this.initialized <- false
        ()
    
    abstract onEvent : eventObject: AllBinaryEventObject -> unit
    default this.onEvent(eventObject: AllBinaryEventObject) : unit =
        ()
    
    abstract onMotionGestureEvent : motionGestureEvent: MotionGestureEvent -> unit
    default this.onMotionGestureEvent(motionGestureEvent: MotionGestureEvent) : unit =
        ()
    
    abstract onScrolledMotionGestureEvent : motionGestureEvent: MotionGestureEvent -> unit
    default this.onScrolledMotionGestureEvent(motionGestureEvent: MotionGestureEvent) : unit =
        ()
    interface BaseMotionGestureEventListener with
        member this.onMotionGestureEvent(jp0: MotionGestureEvent) : unit = this.onMotionGestureEvent(jp0)
        member this.onScrolledMotionGestureEvent(jp0: MotionGestureEvent) : unit = this.onScrolledMotionGestureEvent(jp0)
    interface EventListenerInterface with
        member this.onEvent(jp0: AllBinaryEventObject) : unit = this.onEvent(jp0)


