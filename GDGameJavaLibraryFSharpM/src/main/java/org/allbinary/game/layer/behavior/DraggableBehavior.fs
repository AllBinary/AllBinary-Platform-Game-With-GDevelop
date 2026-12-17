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
type DraggableBehavior =
    inherit GDBehavior
    [<DefaultValue(false)>] static val mutable private jcell_instance : DraggableBehavior
    static member instance with get() : DraggableBehavior = (DraggableBehavior.jclinit(); DraggableBehavior.jcell_instance) and set (jvalue: DraggableBehavior) = (DraggableBehavior.jclinit(); DraggableBehavior.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not DraggableBehavior.jclinitDone then
            DraggableBehavior.jclinitDone <- true
            DraggableBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        DraggableBehavior.jcell_instance <- (new DraggableBehavior())
        ()
    
    static member getInstance() : DraggableBehavior =
        DraggableBehavior.instance
    
    new () =
        { inherit GDBehavior() }
    
    override this.process_(gameLayerList: BasicArrayList, index: int, graphics: Graphics) : bool =
        false


