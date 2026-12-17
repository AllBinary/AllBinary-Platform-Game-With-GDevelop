namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDForEachEvent =
    inherit GDStandardEvent
    [<DefaultValue(false)>] val mutable objectsToPickExpression : GDExpression
    [<DefaultValue(false)>] val mutable objectsToPickSelected : bool
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDForEachEvent.jclinitDone then
            GDForEachEvent.jclinitDone <- true
            GDForEachEvent.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (type_: string, jsonObject: JSONObject) as this =
        { inherit GDStandardEvent(type_, jsonObject) }
        then
            this.jctor1(type_, jsonObject)
    member this.jctor1(type_: string, jsonObject: JSONObject) : unit =
        ()
        this.objectsToPickExpression <- (new GDExpression(StringUtil.getInstance().EMPTY_STRING))
        this.objectsToPickSelected <- false
        ()


