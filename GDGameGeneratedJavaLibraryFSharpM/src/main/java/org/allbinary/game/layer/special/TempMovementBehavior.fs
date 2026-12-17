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
type TempMovementBehavior =
    [<DefaultValue(false)>] static val mutable private jcell_NULL_TEMP_MOVEMENT_BEHAVIOR : TempMovementBehavior
    static member NULL_TEMP_MOVEMENT_BEHAVIOR with get() : TempMovementBehavior = (TempMovementBehavior.jclinit(); TempMovementBehavior.jcell_NULL_TEMP_MOVEMENT_BEHAVIOR) and set (jvalue: TempMovementBehavior) = (TempMovementBehavior.jclinit(); TempMovementBehavior.jcell_NULL_TEMP_MOVEMENT_BEHAVIOR <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not TempMovementBehavior.jclinitDone then
            TempMovementBehavior.jclinitDone <- true
            TempMovementBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        TempMovementBehavior.jcell_NULL_TEMP_MOVEMENT_BEHAVIOR <- (new TempMovementBehavior())
        ()
    new () =
        {  }


