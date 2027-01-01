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
type GDNode =
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable commonStrings : CommonStrings
    [<DefaultValue(false)>] val mutable nodeStatsFactory : BaseGDNodeStats
    [<DefaultValue(false)>] val mutable currentRunnable : Runnable
    [<DefaultValue(false)>] val mutable matchedForElse : bool
    [<DefaultValue(false)>] val mutable name : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDNode.jclinitDone then
            GDNode.jclinitDone <- true
            GDNode.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDNode() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.commonStrings <- CommonStrings.getInstance()
        this.nodeStatsFactory <- GDNodeStatsFactory.getInstance()
        this.currentRunnable <- NullRunnable.getInstance()
        ()
    
    new (name: int) as this =
        {  }
        then
            this.jfields_GDNode()
            this.jctor1(name)
    member this.jctor1(name: int) : unit =
        this.name <- name
        this.init()
        ()
    
    abstract init : unit -> unit
    default this.init() : unit =
        ()
    
    abstract reset : unit -> unit
    default this.reset() : unit =
        this.currentRunnable <- NullRunnable.getInstance()
    
    abstract process_ : unit -> bool
    default this.process_() : bool =
        true
    
    abstract processExtensionParams : objecArray: obj[] * intArray: int[] * longArray: int64[] * floatArray: float32[] -> bool
    default this.processExtensionParams(objecArray: obj[], intArray: int[], longArray: int64[], floatArray: float32[]) : bool =
        true
    
    abstract processStats : unit -> unit
    default this.processStats() : unit =
        this.nodeStatsFactory.push(2, this.name)
        ()
    
    abstract processStatsE : unit -> unit
    default this.processStatsE() : unit =
        this.nodeStatsFactory.push(3, this.name)
        ()
    
    abstract processReleased : unit -> bool
    default this.processReleased() : bool =
        this.processReleasedStats()
        true
    
    abstract processReleasedStats : unit -> unit
    default this.processReleasedStats() : unit =
        this.nodeStatsFactory.push(4, this.name)
        ()
    
    abstract processGameKey : gameKeyEvent: GameKeyEvent -> bool
    default this.processGameKey(gameKeyEvent: GameKeyEvent) : bool =
        false
    
    abstract processReleased : gameKeyEvent: GameKeyEvent -> bool
    default this.processReleased(gameKeyEvent: GameKeyEvent) : bool =
        false
    
    abstract processKeyAsInteger : keyAsInteger: Integer -> bool
    default this.processKeyAsInteger(keyAsInteger: Integer) : bool =
        false
    
    abstract processReleased : keyAsInteger: Integer -> bool
    default this.processReleased(keyAsInteger: Integer) : bool =
        false
    
    abstract processMotion : motionGestureEvent: MotionGestureEvent * lastMotionGestureInput: MotionGestureInput -> bool
    default this.processMotion(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        false
    
    abstract processScrolling : motionGestureEvent: MotionGestureEvent * lastMotionGestureInput: MotionGestureInput -> bool
    default this.processScrolling(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : bool =
        false
    
    abstract processMotionStats : motionGestureEvent: MotionGestureEvent -> unit
    default this.processMotionStats(motionGestureEvent: MotionGestureEvent) : unit =
        this.nodeStatsFactory.push(5, this.name)
        ()
    
    abstract processIndex : index: int -> bool
    default this.processIndex(index: int) : bool =
        false
    
    abstract processIndexStats : index: int -> unit
    default this.processIndexStats(index: int) : unit =
        this.nodeStatsFactory.push(6, this.name)
        ()
    
    abstract processEnd : unit -> unit
    default this.processEnd() : unit =
        ()
    
    abstract processIndexEnd : index: int * createIndex: int -> unit
    default this.processIndexEnd(index: int, createIndex: int) : unit =
        ()
    
    abstract processEndStats : unit -> unit
    default this.processEndStats() : unit =
        this.nodeStatsFactory.push(7, this.name)
        ()
    
    abstract processCreate : unit -> bool
    default this.processCreate() : bool =
        if true then
            raise ((new JRuntimeException()))
        true
    
    abstract processCreateWithGDObject : gdObject: GDObject -> bool
    default this.processCreateWithGDObject(gdObject: GDObject) : bool =
        if true then
            raise ((new JRuntimeException()))
        true
    
    abstract processCreateByName : gdObject: GDObject * createString: string * createIndex: int -> bool
    default this.processCreateByName(gdObject: GDObject, createString: string, createIndex: int) : bool =
        if true then
            raise ((new JRuntimeException()))
        true
    
    abstract processCreateGD : gameLayerArray: GDGameLayer[] -> bool
    default this.processCreateGD(gameLayerArray: GDGameLayer[]) : bool =
        if true then
            raise ((new JRuntimeException()))
        true
    
    abstract processCreateStats : gdObject: GDObject -> unit
    default this.processCreateStats(gdObject: GDObject) : unit =
        this.nodeStatsFactory.push(10, this.name)
        ()
    
    abstract processReleasedStats : gdObject: GDObject -> unit
    default this.processReleasedStats(gdObject: GDObject) : unit =
        this.nodeStatsFactory.push(11, this.name)
        ()
    
    abstract processGD : gameLayerArray: GDGameLayer[] -> bool
    default this.processGD(gameLayerArray: GDGameLayer[]) : bool =
        this.processGDStats(gameLayerArray)
        false
    
    abstract processGDStats : gameLayerArray: GDGameLayer[] -> unit
    default this.processGDStats(gameLayerArray: GDGameLayer[]) : unit =
        this.nodeStatsFactory.push(14, this.name)
        ()
    
    abstract processGDGameLayer : gameLayer: GDGameLayer * x: int * y: int -> unit
    default this.processGDGameLayer(gameLayer: GDGameLayer, x: int, y: int) : unit =
        raise ((new JRuntimeException()))
    
    abstract processGDObject : gdObject: GDObject * x: int * y: int -> unit
    default this.processGDObject(gdObject: GDObject, x: int, y: int) : unit =
        raise ((new JRuntimeException()))
    
    abstract processSub : unit -> unit
    default this.processSub() : unit =
        raise ((new JRuntimeException()))
    
    abstract processMotionSub : motionGestureEvent: MotionGestureEvent * lastMotionGestureInput: MotionGestureInput -> unit
    default this.processMotionSub(motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) : unit =
        raise ((new JRuntimeException()))
    
    abstract processArraySub : gameLayerArray: GDGameLayer[] -> unit
    default this.processArraySub(gameLayerArray: GDGameLayer[]) : unit =
        raise ((new JRuntimeException()))
    
    abstract processC : unit -> bool
    default this.processC() : bool =
        raise ((new JRuntimeException()))
    
    abstract getReturnValue : unit -> obj
    default this.getReturnValue() : obj =
        box (NullUtil.getInstance().NULL_OBJECT)
    
    abstract getName : unit -> int64
    default this.getName() : int64 =
        int64 (this.name)


