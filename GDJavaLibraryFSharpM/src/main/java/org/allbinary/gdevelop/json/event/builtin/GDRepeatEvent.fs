namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDRepeatEvent =
    inherit GDStandardEvent
    [<DefaultValue(false)>] val mutable repeatNumberExpression : GDExpression
    [<DefaultValue(false)>] val mutable repeatNumberExpressionSelected : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDRepeatEvent.jclinitDone then
            GDRepeatEvent.jclinitDone <- true
            GDRepeatEvent.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDRepeatEvent() : unit =
        this.repeatNumberExpressionSelected <- false
        ()
    
    new (type_: string, jsonObject: JSONObject) as this =
        { inherit GDStandardEvent(type_, jsonObject) }
        then
            this.jfields_GDRepeatEvent()
            this.jctor1(type_, jsonObject)
    member this.jctor1(type_: string, jsonObject: JSONObject) : unit =
        ()
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.repeatNumberExpression <- (new GDExpression(jsonObject.getString(gdProjectStrings.REPEAT_EXPRESSION)))
        ()


