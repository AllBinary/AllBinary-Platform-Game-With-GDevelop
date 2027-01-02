namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
type GDStructure =
    [<DefaultValue(false)>] val mutable Size : int
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDStructure
    static member instance with get() : GDStructure = (GDStructure.jclinit(); GDStructure.jcell_instance) and set (jvalue: GDStructure) = (GDStructure.jclinit(); GDStructure.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDStructure.jclinitDone then GDStructure.jclinitRun()
    static member private jclinitRun() : unit =
        GDStructure.jclinitDone <- true
        try GDStructure.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDStructure.jcell_instance <- (new GDStructure())
        ()
    new () as this =
        GDStructure.jclinit()
        {  }
        then
            this.jfields_GDStructure()
    member this.jfields_GDStructure() : unit =
        this.Size <- -1
        ()
    
    static member getInstance() : GDStructure =
        GDStructure.jclinit()
        GDStructure.instance
    
    abstract getJSONType : unit -> int
    default this.getJSONType() : int =
        raise ((new JRuntimeException()))
    
    abstract toJSONAsString : unit -> string
    default this.toJSONAsString() : string =
        raise ((new JRuntimeException()))


