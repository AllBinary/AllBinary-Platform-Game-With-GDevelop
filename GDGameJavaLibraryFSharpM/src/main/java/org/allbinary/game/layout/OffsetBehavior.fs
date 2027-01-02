namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
type OffsetBehavior =
    inherit BaseOffsetBehavior
    [<DefaultValue(false)>] static val mutable private jcell_instance : OffsetBehavior
    static member instance with get() : OffsetBehavior = (OffsetBehavior.jclinit(); OffsetBehavior.jcell_instance) and set (jvalue: OffsetBehavior) = (OffsetBehavior.jclinit(); OffsetBehavior.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not OffsetBehavior.jclinitDone then OffsetBehavior.jclinitRun()
    static member private jclinitRun() : unit =
        OffsetBehavior.jclinitDone <- true
        try OffsetBehavior.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        OffsetBehavior.jcell_instance <- (new OffsetBehavior())
        ()
    new () =
        OffsetBehavior.jclinit()
        { inherit BaseOffsetBehavior() }
    
    static member getInstance() : OffsetBehavior =
        OffsetBehavior.jclinit()
        OffsetBehavior.instance
    
    override this.PointX(value: int) : int =
        value
    
    override this.PointY(value: int) : int =
        value


