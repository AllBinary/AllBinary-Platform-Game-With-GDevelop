namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDIncludeConfigFactory =
    [<DefaultValue(false)>] val mutable INCLUDE_ALL : int
    [<DefaultValue(false)>] val mutable INCLUDE_EVENTS_GROUP : int
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDIncludeConfigFactory
    static member instance with get() : GDIncludeConfigFactory = (GDIncludeConfigFactory.jclinit(); GDIncludeConfigFactory.jcell_instance) and set (jvalue: GDIncludeConfigFactory) = (GDIncludeConfigFactory.jclinit(); GDIncludeConfigFactory.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDIncludeConfigFactory.jclinitDone then
            GDIncludeConfigFactory.jclinitDone <- true
            GDIncludeConfigFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GDIncludeConfigFactory.jcell_instance <- (new GDIncludeConfigFactory())
        ()
    new () as this =
        {  }
        then
            this.jfields_GDIncludeConfigFactory()
    member this.jfields_GDIncludeConfigFactory() : unit =
        this.INCLUDE_ALL <- 0
        this.INCLUDE_EVENTS_GROUP <- 1
        ()
    
    static member getInstance() : GDIncludeConfigFactory =
        GDIncludeConfigFactory.instance


