namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDBehavior =
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable type_ : string
    [<DefaultValue(false)>] val mutable jsonObject : JSONObject
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDBehavior.jclinitDone then
            GDBehavior.jclinitDone <- true
            GDBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (jsonObject: JSONObject) as this =
        {  }
        then
            this.jctor1(jsonObject)
    member this.jctor1(jsonObject: JSONObject) : unit =
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.type_ <- jsonObject.getString(gdProjectStrings.TYPE)
        this.name <- jsonObject.getString(gdProjectStrings.NAME)
        this.jsonObject <- jsonObject
        ()


