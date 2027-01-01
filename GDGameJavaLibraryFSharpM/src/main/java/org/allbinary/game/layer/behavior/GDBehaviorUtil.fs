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
type GDBehaviorUtil =
    [<DefaultValue(false)>] val mutable PATHFINDING_BEHAVIOR_INDEX : int
    [<DefaultValue(false)>] val mutable DRAGGABLE_BEHAVIOR_INDEX : int
    [<DefaultValue(false)>] val mutable PHYSICS2_BEHAVIOR_INDEX : int
    [<DefaultValue(false)>] val mutable TOPDOWNMOVEMENT_BEHAVIOR_INDEX : int
    [<DefaultValue(false)>] val mutable SPRITEPROJECTION_BEHAVIOR_INDEX : int
    [<DefaultValue(false)>] val mutable MAX : int
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDBehaviorUtil
    static member instance with get() : GDBehaviorUtil = (GDBehaviorUtil.jclinit(); GDBehaviorUtil.jcell_instance) and set (jvalue: GDBehaviorUtil) = (GDBehaviorUtil.jclinit(); GDBehaviorUtil.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDBehaviorUtil.jclinitDone then GDBehaviorUtil.jclinitRun()
    static member private jclinitRun() : unit =
        GDBehaviorUtil.jclinitDone <- true
        try GDBehaviorUtil.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDBehaviorUtil.jcell_instance <- (new GDBehaviorUtil())
        ()
    new () as this =
        GDBehaviorUtil.jclinit()
        {  }
        then
            this.jfields_GDBehaviorUtil()
    member this.jfields_GDBehaviorUtil() : unit =
        this.PATHFINDING_BEHAVIOR_INDEX <- 0
        this.DRAGGABLE_BEHAVIOR_INDEX <- 1
        this.PHYSICS2_BEHAVIOR_INDEX <- 2
        this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX <- this.PHYSICS2_BEHAVIOR_INDEX + 1
        this.SPRITEPROJECTION_BEHAVIOR_INDEX <- this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX + 1
        this.MAX <- this.SPRITEPROJECTION_BEHAVIOR_INDEX + 1
        ()
    
    static member getInstance_jstatic() : GDBehaviorUtil =
        GDBehaviorUtil.jclinit()
        GDBehaviorUtil.instance
    
    abstract getInstance : index: int -> GDBehavior
    default this.getInstance(index: int) : GDBehavior =
        let mutable jflow = 0
        let mutable jret : GDBehavior = Unchecked.defaultof<GDBehavior>
        if index = this.PATHFINDING_BEHAVIOR_INDEX then
            jret <- PathFindingBehavior.getInstance()
            jflow <- 1
        elif index = this.DRAGGABLE_BEHAVIOR_INDEX then
            jret <- DraggableBehavior.getInstance()
            jflow <- 1
        else
            raise ((new JRuntimeException()))
        jret


