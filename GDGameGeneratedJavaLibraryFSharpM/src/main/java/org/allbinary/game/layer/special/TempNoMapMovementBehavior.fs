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
type TempNoMapMovementBehavior =
    inherit TempMovementBehavior
    [<DefaultValue(false)>] static val mutable private jcell_instance : TempNoMapMovementBehavior
    static member instance with get() : TempNoMapMovementBehavior = (TempNoMapMovementBehavior.jclinit(); TempNoMapMovementBehavior.jcell_instance) and set (jvalue: TempNoMapMovementBehavior) = (TempNoMapMovementBehavior.jclinit(); TempNoMapMovementBehavior.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not TempNoMapMovementBehavior.jclinitDone then
            TempNoMapMovementBehavior.jclinitDone <- true
            TempNoMapMovementBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        TempNoMapMovementBehavior.jcell_instance <- (new TempNoMapMovementBehavior())
        ()
    new () =
        { inherit TempMovementBehavior() }
    
    static member getInstance() : TempNoMapMovementBehavior =
        TempNoMapMovementBehavior.instance


