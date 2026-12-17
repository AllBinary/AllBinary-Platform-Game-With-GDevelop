namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDResource =
    [<DefaultValue(false)>] val mutable kind : string
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable metadata : string
    [<DefaultValue(false)>] val mutable originName : string
    [<DefaultValue(false)>] val mutable originIdentifier : string
    [<DefaultValue(false)>] val mutable userAdded : bool
    [<DefaultValue(false)>] val mutable fileAsString : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDResource.jclinitDone then
            GDResource.jclinitDone <- true
            GDResource.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (kind: string, jsonObject: JSONObject) as this =
        {  }
        then
            this.jctor1(kind, jsonObject)
    member this.jctor1(kind: string, jsonObject: JSONObject) : unit =
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.kind <- kind
        this.name <- jsonObject.getString(gdProjectStrings.NAME)
        this.metadata <- jsonObject.getString(gdProjectStrings.METADATA)
        this.userAdded <- jsonObject.getBoolean(gdProjectStrings.USER_ADDED)
        if jsonObject.has(gdProjectStrings.ORIGIN) then
            let mutable originJSONObject : JSONObject = jsonObject.getJSONObject(gdProjectStrings.ORIGIN)
            this.originName <- originJSONObject.getString(gdProjectStrings.NAME)
            this.originIdentifier <- originJSONObject.getString(gdProjectStrings.IDENTIFIER)
        else
            this.originName <- StringUtil.getInstance().NULL_STRING
            this.originIdentifier <- StringUtil.getInstance().NULL_STRING
        this.fileAsString <- jsonObject.getString(gdProjectStrings.FILE)
        ()


