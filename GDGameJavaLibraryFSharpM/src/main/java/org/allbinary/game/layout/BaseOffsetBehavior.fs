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
type BaseOffsetBehavior =
    [<DefaultValue(false)>] static val mutable private jcell_instance : BaseOffsetBehavior
    static member instance with get() : BaseOffsetBehavior = (BaseOffsetBehavior.jclinit(); BaseOffsetBehavior.jcell_instance) and set (jvalue: BaseOffsetBehavior) = (BaseOffsetBehavior.jclinit(); BaseOffsetBehavior.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not BaseOffsetBehavior.jclinitDone then BaseOffsetBehavior.jclinitRun()
    static member private jclinitRun() : unit =
        BaseOffsetBehavior.jclinitDone <- true
        try BaseOffsetBehavior.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        BaseOffsetBehavior.jcell_instance <- (new BaseOffsetBehavior())
        ()
    new () =
        BaseOffsetBehavior.jclinit()
        {  }
    
    static member getInstance() : BaseOffsetBehavior =
        BaseOffsetBehavior.jclinit()
        BaseOffsetBehavior.instance
    
    abstract PointX : value: int -> int
    default this.PointX(value: int) : int =
        0
    
    abstract PointY : value: int -> int
    default this.PointY(value: int) : int =
        0


