namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
type GDObjectStrings =
    [<DefaultValue(false)>] val mutable GDOBJECT : string
    [<DefaultValue(false)>] val mutable NAME : string
    [<DefaultValue(false)>] val mutable GD_GAME_LAYER_WAS_NULL : string
    [<DefaultValue(false)>] val mutable CALLING_GDNODE : string
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDObjectStrings
    static member instance with get() : GDObjectStrings = (GDObjectStrings.jclinit(); GDObjectStrings.jcell_instance) and set (jvalue: GDObjectStrings) = (GDObjectStrings.jclinit(); GDObjectStrings.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDObjectStrings.jclinitDone then GDObjectStrings.jclinitRun()
    static member private jclinitRun() : unit =
        GDObjectStrings.jclinitDone <- true
        try GDObjectStrings.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDObjectStrings.jcell_instance <- (new GDObjectStrings())
        ()
    new () as this =
        GDObjectStrings.jclinit()
        {  }
        then
            this.jfields_GDObjectStrings()
    member this.jfields_GDObjectStrings() : unit =
        this.GDOBJECT <- "GDObject"
        this.NAME <- "name"
        this.GD_GAME_LAYER_WAS_NULL <- "GDGameLayer was null"
        this.CALLING_GDNODE <- " calling GDNode: "
        ()
    
    static member getInstance() : GDObjectStrings =
        GDObjectStrings.jclinit()
        GDObjectStrings.instance


