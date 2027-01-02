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
type GDStrings =
    [<DefaultValue(false)>] val mutable CANVAS_NEW : string
    [<DefaultValue(false)>] val mutable SCENE_NEW : string
    [<DefaultValue(false)>] val mutable LONG_RUNNING_WHILE_LOOP : string
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDStrings
    static member instance with get() : GDStrings = (GDStrings.jclinit(); GDStrings.jcell_instance) and set (jvalue: GDStrings) = (GDStrings.jclinit(); GDStrings.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDStrings.jclinitDone then GDStrings.jclinitRun()
    static member private jclinitRun() : unit =
        GDStrings.jclinitDone <- true
        try GDStrings.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDStrings.jcell_instance <- (new GDStrings())
        ()
    new () as this =
        GDStrings.jclinit()
        {  }
        then
            this.jfields_GDStrings()
    member this.jfields_GDStrings() : unit =
        this.CANVAS_NEW <- "Canvas is to new to process this action: "
        this.SCENE_NEW <- "Scene is to new to process this action: "
        this.LONG_RUNNING_WHILE_LOOP <- " Long Running While Loop: "
        ()
    
    static member getInstance() : GDStrings =
        GDStrings.jclinit()
        GDStrings.instance


