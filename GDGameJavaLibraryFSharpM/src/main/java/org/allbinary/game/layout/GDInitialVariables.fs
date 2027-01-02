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
type GDInitialVariables =
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDInitialVariables
    static member instance with get() : GDInitialVariables = (GDInitialVariables.jclinit(); GDInitialVariables.jcell_instance) and set (jvalue: GDInitialVariables) = (GDInitialVariables.jclinit(); GDInitialVariables.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDInitialVariables.jclinitDone then GDInitialVariables.jclinitRun()
    static member private jclinitRun() : unit =
        GDInitialVariables.jclinitDone <- true
        try GDInitialVariables.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDInitialVariables.jcell_instance <- (new GDInitialVariables())
        ()
    new () =
        GDInitialVariables.jclinit()
        {  }
    
    static member getInstance() : GDInitialVariables =
        GDInitialVariables.jclinit()
        GDInitialVariables.instance
    
    abstract reset : unit -> unit
    default this.reset() : unit =
        ()


