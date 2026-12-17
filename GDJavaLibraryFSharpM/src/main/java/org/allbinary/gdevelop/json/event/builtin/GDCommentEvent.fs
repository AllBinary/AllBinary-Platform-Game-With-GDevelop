namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDCommentEvent =
    inherit GDEvent
    [<DefaultValue(false)>] val mutable r : int
    [<DefaultValue(false)>] val mutable g : int
    [<DefaultValue(false)>] val mutable b : int
    [<DefaultValue(false)>] val mutable textR : int
    [<DefaultValue(false)>] val mutable textG : int
    [<DefaultValue(false)>] val mutable textB : int
    [<DefaultValue(false)>] val mutable comment1 : string
    [<DefaultValue(false)>] val mutable comment2 : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDCommentEvent.jclinitDone then
            GDCommentEvent.jclinitDone <- true
            GDCommentEvent.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (type_: string, jsonObject: JSONObject) as this =
        { inherit GDEvent(type_, jsonObject) }
        then
            this.jctor1(type_, jsonObject)
    member this.jctor1(type_: string, jsonObject: JSONObject) : unit =
        ()
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        let mutable colorJSONObject : JSONObject = jsonObject.getJSONObject(gdProjectStrings.COLOR)
        this.r <- colorJSONObject.getInt(gdProjectStrings.R)
        this.g <- colorJSONObject.getInt(gdProjectStrings.G)
        this.b <- colorJSONObject.getInt(gdProjectStrings.B)
        this.textR <- colorJSONObject.getInt(gdProjectStrings.TEXT_R)
        this.textG <- colorJSONObject.getInt(gdProjectStrings.TEXT_G)
        this.textB <- colorJSONObject.getInt(gdProjectStrings.TEXT_B)
        this.comment1 <- jsonObject.getString(gdProjectStrings.COMMENT)
        if jsonObject.has(gdProjectStrings.COMMENT2) then
            this.comment2 <- jsonObject.getString(gdProjectStrings.COMMENT2)
        else
            this.comment2 <- StringUtil.getInstance().NULL_STRING
        ()


