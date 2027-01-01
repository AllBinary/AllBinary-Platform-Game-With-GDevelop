namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
type GDGameMotionGestureListener =
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable commonStrings : CommonStrings
    [<DefaultValue(false)>] val mutable rectangleCollisionUtil : RectangleCollisionUtil
    [<DefaultValue(false)>] val mutable gameLayerDraggedList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameMotionGestureListener.jclinitDone then
            GDGameMotionGestureListener.jclinitDone <- true
            GDGameMotionGestureListener.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDGameMotionGestureListener() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.commonStrings <- CommonStrings.getInstance()
        this.rectangleCollisionUtil <- RectangleCollisionUtil.getInstance()
        this.gameLayerDraggedList <- (new BasicArrayListD())
        ()
    
    new () as this =
        {  }
        then
            this.jfields_GDGameMotionGestureListener()
            this.jctor1()
    member this.jctor1() : unit =
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        ()
    
    abstract onEvent : eventObject: AllBinaryEventObject -> unit
    default this.onEvent(eventObject: AllBinaryEventObject) : unit =
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this)
        ()
    
    abstract onUpMotionGestureEvent : ev: MotionGestureEvent -> unit
    default this.onUpMotionGestureEvent(ev: MotionGestureEvent) : unit =
        this.onMotionGestureEvent(ev)
        ()
    
    abstract onDownMotionGestureEvent : ev: MotionGestureEvent -> unit
    default this.onDownMotionGestureEvent(ev: MotionGestureEvent) : unit =
        this.onMotionGestureEvent(ev)
        ()
    
    abstract onLeftMotionGestureEvent : ev: MotionGestureEvent -> unit
    default this.onLeftMotionGestureEvent(ev: MotionGestureEvent) : unit =
        this.onMotionGestureEvent(ev)
        ()
    
    abstract onRightMotionGestureEvent : ev: MotionGestureEvent -> unit
    default this.onRightMotionGestureEvent(ev: MotionGestureEvent) : unit =
        this.onMotionGestureEvent(ev)
        ()
    
    abstract onDiagonalDownRightMotionGestureEvent : ev: MotionGestureEvent -> unit
    default this.onDiagonalDownRightMotionGestureEvent(ev: MotionGestureEvent) : unit =
        this.onMotionGestureEvent(ev)
        ()
    
    abstract onDiagonalDownLeftMotionGestureEvent : ev: MotionGestureEvent -> unit
    default this.onDiagonalDownLeftMotionGestureEvent(ev: MotionGestureEvent) : unit =
        this.onMotionGestureEvent(ev)
        ()
    
    abstract onDiagonalUpRightMotionGestureEvent : ev: MotionGestureEvent -> unit
    default this.onDiagonalUpRightMotionGestureEvent(ev: MotionGestureEvent) : unit =
        this.onMotionGestureEvent(ev)
        ()
    
    abstract onDiagonalUpLeftMotionGestureEvent : ev: MotionGestureEvent -> unit
    default this.onDiagonalUpLeftMotionGestureEvent(ev: MotionGestureEvent) : unit =
        this.onMotionGestureEvent(ev)
        ()
    
    abstract onScrolledMotionGestureEvent : motionGestureEvent: MotionGestureEvent -> unit
    default this.onScrolledMotionGestureEvent(motionGestureEvent: MotionGestureEvent) : unit =
        ()
    
    abstract onPressedMotionGestureEvent : ev: MotionGestureEvent -> unit
    default this.onPressedMotionGestureEvent(ev: MotionGestureEvent) : unit =
        let mutable jflow = 0
        let mutable abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance()
        let mutable allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        let mutable point : GPoint = ev.getCurrentPoint()
        let mutable size : int = allBinaryGameLayerManager.getSize()
        let mutable draggableGameLayer : CollidableDestroyableDamageableLayer = null
        let mutable index : int = 0
        while jflow = 0 && (index < size) do
            if not (((box (allBinaryGameLayerManager.getLayerAt(index)) :? CollidableDestroyableDamageableLayer))) then
                jflow <- 200001
            if jflow = 0 then
                draggableGameLayer <- (box (allBinaryGameLayerManager.getLayerAt(index)) :?> CollidableDestroyableDamageableLayer)
                if this.gameLayerDraggedList.size() = 0 then
                    if draggableGameLayer.isDraggable then
                        if this.rectangleCollisionUtil.isInside(draggableGameLayer.getXP(), draggableGameLayer.getYP(), draggableGameLayer.getX2(), draggableGameLayer.getY2(), point.getX(), point.getY()) then
                            draggableGameLayer.isDropped <- false
                            draggableGameLayer.isDragged <- true
                            ignore (this.gameLayerDraggedList.add(draggableGameLayer))
            if jflow = 200001 then jflow <- 0
            if jflow = 0 then index <- index + 1
        if jflow = 100001 then jflow <- 0
    
    abstract released : ev: MotionGestureEvent -> unit
    default this.released(ev: MotionGestureEvent) : unit =
        try
            let mutable size : int = this.gameLayerDraggedList.size()
            let mutable draggableGameLayer : CollidableDestroyableDamageableLayer = null
            let mutable index : int = 0
            while index < size do
                draggableGameLayer <- (box (this.gameLayerDraggedList.get(index)) :?> CollidableDestroyableDamageableLayer)
                draggableGameLayer.isDragged <- false
                draggableGameLayer.isDropped <- true
                index <- index + 1
            this.gameLayerDraggedList.clear()
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                let mutable stringBuffer : StringMaker = (new StringMaker())
                ignore (stringBuffer.append(this.commonStrings.EXCEPTION_LABEL))
                ignore (stringBuffer.append(StringUtil.getInstance().toString(ev.getMotionGesture())))
                this.logUtil.put(stringBuffer.ToString(), this, "release", e)
            | _ -> reraise ()
    
    abstract onMotionGestureEvent : ev: MotionGestureEvent -> unit
    default this.onMotionGestureEvent(ev: MotionGestureEvent) : unit =
        try
            let mutable motionGestureInput : MotionGestureInput = ev.getMotionGesture()
            if (JR.same(motionGestureInput, TouchMotionGestureFactory.getInstance().PRESSED)) then
                this.onPressedMotionGestureEvent(ev)
            elif (JR.same(motionGestureInput, TouchMotionGestureFactory.getInstance().RELEASED)) then
                this.released(ev)
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                let mutable stringBuffer : StringMaker = (new StringMaker())
                ignore (stringBuffer.append(this.commonStrings.EXCEPTION_LABEL))
                ignore (stringBuffer.append(StringUtil.getInstance().toString(ev.getMotionGesture())))
                this.logUtil.put(stringBuffer.ToString(), this, "onMotionGestureEvent", e)
            | _ -> reraise ()
    interface MotionGestureEventListener with
        member this.onPressedMotionGestureEvent(jp0: MotionGestureEvent) : unit = this.onPressedMotionGestureEvent(jp0)
        member this.onUpMotionGestureEvent(jp0: MotionGestureEvent) : unit = this.onUpMotionGestureEvent(jp0)
        member this.onDownMotionGestureEvent(jp0: MotionGestureEvent) : unit = this.onDownMotionGestureEvent(jp0)
        member this.onLeftMotionGestureEvent(jp0: MotionGestureEvent) : unit = this.onLeftMotionGestureEvent(jp0)
        member this.onRightMotionGestureEvent(jp0: MotionGestureEvent) : unit = this.onRightMotionGestureEvent(jp0)
        member this.onDiagonalDownRightMotionGestureEvent(jp0: MotionGestureEvent) : unit = this.onDiagonalDownRightMotionGestureEvent(jp0)
        member this.onDiagonalDownLeftMotionGestureEvent(jp0: MotionGestureEvent) : unit = this.onDiagonalDownLeftMotionGestureEvent(jp0)
        member this.onDiagonalUpRightMotionGestureEvent(jp0: MotionGestureEvent) : unit = this.onDiagonalUpRightMotionGestureEvent(jp0)
        member this.onDiagonalUpLeftMotionGestureEvent(jp0: MotionGestureEvent) : unit = this.onDiagonalUpLeftMotionGestureEvent(jp0)
        member this.released(jp0: MotionGestureEvent) : unit = this.released(jp0)
    interface BaseMotionGestureEventListener with
        member this.onMotionGestureEvent(jp0: MotionGestureEvent) : unit = this.onMotionGestureEvent(jp0)
        member this.onScrolledMotionGestureEvent(jp0: MotionGestureEvent) : unit = this.onScrolledMotionGestureEvent(jp0)
    interface EventListenerInterface with
        member this.onEvent(jp0: AllBinaryEventObject) : unit = this.onEvent(jp0)


