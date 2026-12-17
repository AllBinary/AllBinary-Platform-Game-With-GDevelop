namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDEvent =
    [<DefaultValue(false)>] val mutable type_ : string
    [<DefaultValue(false)>] static val mutable private jcell_NULL_GDEVENT : GDEvent
    static member NULL_GDEVENT with get() : GDEvent = (GDEvent.jclinit(); GDEvent.jcell_NULL_GDEVENT) and set (jvalue: GDEvent) = (GDEvent.jclinit(); GDEvent.jcell_NULL_GDEVENT <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDEvent.jclinitDone then
            GDEvent.jclinitDone <- true
            GDEvent.jclinitBody()
    static member private jclinitBody() : unit =
        GDEvent.jcell_NULL_GDEVENT <- (new GDEvent(StringUtil.getInstance().NULL_STRING, JSONObject.NULL_JSONOBJECT))
        ()
    
    new (type_: string, jsonObject: JSONObject) as this =
        {  }
        then
            this.jctor1(type_, jsonObject)
    member this.jctor1(type_: string, jsonObject: JSONObject) : unit =
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.type_ <- type_
        ()


