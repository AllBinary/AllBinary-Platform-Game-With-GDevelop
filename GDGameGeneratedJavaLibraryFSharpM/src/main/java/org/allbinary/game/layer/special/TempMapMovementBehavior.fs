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
type TempMapMovementBehavior =
    inherit TempMovementBehavior
    [<DefaultValue(false)>] static val mutable private jcell_instance : TempMapMovementBehavior
    static member instance with get() : TempMapMovementBehavior = (TempMapMovementBehavior.jclinit(); TempMapMovementBehavior.jcell_instance) and set (jvalue: TempMapMovementBehavior) = (TempMapMovementBehavior.jclinit(); TempMapMovementBehavior.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not TempMapMovementBehavior.jclinitDone then
            TempMapMovementBehavior.jclinitDone <- true
            TempMapMovementBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        TempMapMovementBehavior.jcell_instance <- (new TempMapMovementBehavior())
        ()
    new () =
        { inherit TempMovementBehavior() }
    
    static member getInstance() : TempMapMovementBehavior =
        TempMapMovementBehavior.instance


