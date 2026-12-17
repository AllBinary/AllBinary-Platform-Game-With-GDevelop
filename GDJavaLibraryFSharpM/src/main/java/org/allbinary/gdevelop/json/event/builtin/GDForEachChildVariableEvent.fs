namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDForEachChildVariableEvent =
    inherit GDStandardEvent
    [<DefaultValue(false)>] val mutable valueIteratorVariableName : string
    [<DefaultValue(false)>] val mutable keyIteratorVariableName : string
    [<DefaultValue(false)>] val mutable iterableVariableName : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDForEachChildVariableEvent.jclinitDone then
            GDForEachChildVariableEvent.jclinitDone <- true
            GDForEachChildVariableEvent.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (type_: string, jsonObject: JSONObject) as this =
        { inherit GDStandardEvent(type_, jsonObject) }
        then
            this.jctor1(type_, jsonObject)
    member this.jctor1(type_: string, jsonObject: JSONObject) : unit =
        ()
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.valueIteratorVariableName <- jsonObject.getString(gdProjectStrings.VALUE_ITERATOR_VARIABLE_NAME)
        this.keyIteratorVariableName <- jsonObject.getString(gdProjectStrings.KEY_ITERATOR_VARIABLE_NAME)
        this.iterableVariableName <- jsonObject.getString(gdProjectStrings.ITERABLE_VARIABLE_NAME)
        ()


