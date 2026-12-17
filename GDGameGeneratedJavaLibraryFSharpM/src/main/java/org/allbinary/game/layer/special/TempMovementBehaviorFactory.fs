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
type TempMovementBehaviorFactory =
    [<DefaultValue(false)>] val mutable movementBehavior : TempMovementBehavior
    [<DefaultValue(false)>] static val mutable private jcell_instance : TempMovementBehaviorFactory
    static member instance with get() : TempMovementBehaviorFactory = (TempMovementBehaviorFactory.jclinit(); TempMovementBehaviorFactory.jcell_instance) and set (jvalue: TempMovementBehaviorFactory) = (TempMovementBehaviorFactory.jclinit(); TempMovementBehaviorFactory.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not TempMovementBehaviorFactory.jclinitDone then
            TempMovementBehaviorFactory.jclinitDone <- true
            TempMovementBehaviorFactory.jclinitBody()
    static member private jclinitBody() : unit =
        TempMovementBehaviorFactory.jcell_instance <- (new TempMovementBehaviorFactory())
        ()
    new () as this =
        {  }
        then
            this.jfields_TempMovementBehaviorFactory()
    member this.jfields_TempMovementBehaviorFactory() : unit =
        this.movementBehavior <- TempMovementBehavior.NULL_TEMP_MOVEMENT_BEHAVIOR
        ()
    
    static member getInstance() : TempMovementBehaviorFactory =
        TempMovementBehaviorFactory.instance


