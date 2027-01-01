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
type GDFormInputProcessor =
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDFormInputProcessor
    static member instance with get() : GDFormInputProcessor = (GDFormInputProcessor.jclinit(); GDFormInputProcessor.jcell_instance) and set (jvalue: GDFormInputProcessor) = (GDFormInputProcessor.jclinit(); GDFormInputProcessor.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_gdForm : GDForm
    static member gdForm with get() : GDForm = (GDFormInputProcessor.jclinit(); GDFormInputProcessor.jcell_gdForm) and set (jvalue: GDForm) = (GDFormInputProcessor.jclinit(); GDFormInputProcessor.jcell_gdForm <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDFormInputProcessor.jclinitDone then GDFormInputProcessor.jclinitRun()
    static member private jclinitRun() : unit =
        GDFormInputProcessor.jclinitDone <- true
        try GDFormInputProcessor.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDFormInputProcessor.jcell_instance <- (new GDFormInputProcessor())
        GDFormInputProcessor.jcell_gdForm <- (new GDForm())
        ()
    new () =
        GDFormInputProcessor.jclinit()
        {  }
    
    static member getInstance() : GDFormInputProcessor =
        GDFormInputProcessor.jclinit()
        GDFormInputProcessor.instance
    
    abstract append : gdFormInput: GDFormInput -> unit
    default this.append(gdFormInput: GDFormInput) : unit =
        ()
    
    abstract open_ : unit -> unit
    default this.open_() : unit =
        ()
    
    abstract close : unit -> unit
    default this.close() : unit =
        ()
    
    abstract reset : unit -> unit
    default this.reset() : unit =
        ()


