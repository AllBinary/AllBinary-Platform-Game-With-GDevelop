namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDJsonResource =
    inherit GDResource
    [<DefaultValue(false)>] val mutable disablePreload : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDJsonResource.jclinitDone then
            GDJsonResource.jclinitDone <- true
            GDJsonResource.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (kind: string, jsonObject: JSONObject) as this =
        { inherit GDResource(kind, jsonObject) }
        then
            this.jctor1(kind, jsonObject)
    member this.jctor1(kind: string, jsonObject: JSONObject) : unit =
        ()
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.disablePreload <- jsonObject.getBoolean(gdProjectStrings.DISABLE_PRELOAD)
        ()


