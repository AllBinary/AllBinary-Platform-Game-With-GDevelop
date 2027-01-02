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
type GDGameLayerStrings =
    [<DefaultValue(false)>] val mutable ADD_FORCE_AL : string
    [<DefaultValue(false)>] val mutable LENGTH : string
    [<DefaultValue(false)>] val mutable MULTIPLE_TIMES : string
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDGameLayerStrings
    static member instance with get() : GDGameLayerStrings = (GDGameLayerStrings.jclinit(); GDGameLayerStrings.jcell_instance) and set (jvalue: GDGameLayerStrings) = (GDGameLayerStrings.jclinit(); GDGameLayerStrings.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameLayerStrings.jclinitDone then GDGameLayerStrings.jclinitRun()
    static member private jclinitRun() : unit =
        GDGameLayerStrings.jclinitDone <- true
        try GDGameLayerStrings.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDGameLayerStrings.jcell_instance <- (new GDGameLayerStrings())
        ()
    new () as this =
        GDGameLayerStrings.jclinit()
        {  }
        then
            this.jfields_GDGameLayerStrings()
    member this.jfields_GDGameLayerStrings() : unit =
        this.ADD_FORCE_AL <- "AddForceUsingPolarCoordinates"
        this.LENGTH <- "length: "
        this.MULTIPLE_TIMES <- "Attempting to add to cache more than 1 time: "
        ()
    
    static member getInstance() : GDGameLayerStrings =
        GDGameLayerStrings.jclinit()
        GDGameLayerStrings.instance


