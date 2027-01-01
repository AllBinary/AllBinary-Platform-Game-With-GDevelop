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
type GDVariableNameUtil =
    [<DefaultValue(false)>] val mutable NOT_FOUND : obj
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDVariableNameUtil
    static member instance with get() : GDVariableNameUtil = (GDVariableNameUtil.jclinit(); GDVariableNameUtil.jcell_instance) and set (jvalue: GDVariableNameUtil) = (GDVariableNameUtil.jclinit(); GDVariableNameUtil.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDVariableNameUtil.jclinitDone then GDVariableNameUtil.jclinitRun()
    static member private jclinitRun() : unit =
        GDVariableNameUtil.jclinitDone <- true
        try GDVariableNameUtil.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDVariableNameUtil.jcell_instance <- (new GDVariableNameUtil())
        ()
    member this.jfields_GDVariableNameUtil() : unit =
        this.NOT_FOUND <- NullUtil.getInstance().NULL_OBJECT
        ()
    
    static member getInstance() : GDVariableNameUtil =
        GDVariableNameUtil.jclinit()
        GDVariableNameUtil.instance
    
    new () as this =
        GDVariableNameUtil.jclinit()
        {  }
        then
            this.jfields_GDVariableNameUtil()
    
    abstract convert : old: int * value: obj -> int
    default this.convert(old: int, value: obj) : int =
        (if (box (value) :? Number) then ((box (value) :?> Number)).intValue() else old)
    
    abstract convert : old: int64 * value: obj -> int64
    default this.convert(old: int64, value: obj) : int64 =
        (if (box (value) :? Number) then ((box (value) :?> Number)).longValue() else old)
    
    abstract convert : old: float32 * value: obj -> float32
    default this.convert(old: float32, value: obj) : float32 =
        (if (box (value) :? Number) then ((box (value) :?> Number)).floatValue() else old)
    
    abstract convert : old: float * value: obj -> float
    default this.convert(old: float, value: obj) : float =
        (if (box (value) :? Number) then ((box (value) :?> Number)).doubleValue() else old)
    
    abstract convert : old: bool * value: obj -> bool
    default this.convert(old: bool, value: obj) : bool =
        (if (box (value) :? Boolean) then ((box (value) :?> Boolean)).booleanValue() else old)
    
    abstract arrayValue : current: obj * value: obj -> obj
    default this.arrayValue(current: obj, value: obj) : obj =
        let mutable jflow = 0
        let mutable jret : obj = Unchecked.defaultof<obj>
        if (not (JR.same(value, null))) && ((JR.same(JR.getClass(current), JR.getClass(value)))) then
            jret <- (box (value))
            jflow <- 1
        if jflow = 0 then
            jret <- current
            jflow <- 1
        jret
    
    abstract convert : old: string * value: obj -> string
    default this.convert(old: string, value: obj) : string =
        value.ToString()


