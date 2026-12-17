namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDStandardEvent =
    inherit GDEvent
    [<DefaultValue(false)>] val mutable conditionList : BasicArrayList
    [<DefaultValue(false)>] val mutable actionList : BasicArrayList
    [<DefaultValue(false)>] val mutable eventList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDStandardEvent.jclinitDone then
            GDStandardEvent.jclinitDone <- true
            GDStandardEvent.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDStandardEvent() : unit =
        this.conditionList <- (new BasicArrayListD())
        this.actionList <- (new BasicArrayListD())
        this.eventList <- (new BasicArrayListD())
        ()
    
    new (type_: string, jsonObject: JSONObject) as this =
        { inherit GDEvent(type_, jsonObject) }
        then
            this.jfields_GDStandardEvent()
            this.jctor1(type_, jsonObject)
    member this.jctor1(type_: string, jsonObject: JSONObject) : unit =
        ()
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        let mutable eventFactory : GDEventFactory = GDEventFactory.getInstance()
        let mutable conditionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.CONDITIIONS)
        let mutable size : int = conditionJSONArray.length()
        let mutable nextJSONObject : JSONObject = null
        let mutable index : int = 0
        while index < size do
            nextJSONObject <- conditionJSONArray.getJSONObject(index)
            ignore (this.conditionList.add((new GDInstruction(nextJSONObject))))
            index <- index + 1
        let mutable actionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.ACTIONS)
        size <- actionJSONArray.length()
        let mutable index : int = 0
        while index < size do
            nextJSONObject <- actionJSONArray.getJSONObject(index)
            ignore (this.actionList.add((new GDInstruction(nextJSONObject))))
            index <- index + 1
        if jsonObject.has(gdProjectStrings.EVENTS) then
            let mutable eventJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS)
            size <- eventJSONArray.length()
            let mutable index : int = 0
            while index < size do
                nextJSONObject <- eventJSONArray.getJSONObject(index)
                ignore (this.eventList.add(eventFactory.create(nextJSONObject)))
                index <- index + 1
        ()


