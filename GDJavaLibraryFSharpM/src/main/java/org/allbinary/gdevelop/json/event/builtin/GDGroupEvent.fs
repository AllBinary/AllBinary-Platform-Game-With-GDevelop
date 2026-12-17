namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDGroupEvent =
    inherit GDEvent
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable source : string
    [<DefaultValue(false)>] val mutable creationTime : int
    [<DefaultValue(false)>] val mutable colorR : int
    [<DefaultValue(false)>] val mutable colorG : int
    [<DefaultValue(false)>] val mutable colorB : int
    [<DefaultValue(false)>] val mutable parametersExpressionList : BasicArrayList
    [<DefaultValue(false)>] val mutable eventList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGroupEvent.jclinitDone then
            GDGroupEvent.jclinitDone <- true
            GDGroupEvent.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDGroupEvent() : unit =
        this.parametersExpressionList <- (new BasicArrayListD())
        this.eventList <- (new BasicArrayListD())
        ()
    
    new (type_: string, jsonObject: JSONObject) as this =
        { inherit GDEvent(type_, jsonObject) }
        then
            this.jfields_GDGroupEvent()
            this.jctor1(type_, jsonObject)
    member this.jctor1(type_: string, jsonObject: JSONObject) : unit =
        ()
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        let mutable eventFactory : GDEventFactory = GDEventFactory.getInstance()
        this.name <- jsonObject.getString(gdProjectStrings.NAME)
        this.source <- jsonObject.getString(gdProjectStrings.SOURCE)
        this.creationTime <- jsonObject.getInt(gdProjectStrings.CREATION_TIME)
        this.colorR <- jsonObject.getInt(gdProjectStrings.COLOR_R)
        this.colorG <- jsonObject.getInt(gdProjectStrings.COLOR_G)
        this.colorB <- jsonObject.getInt(gdProjectStrings.COLOR_B)
        let mutable expressionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.PARAMETERS)
        let mutable size : int = expressionJSONArray.length()
        let mutable nextJSONObject : JSONObject = null
        let mutable index : int = 0
        while index < size do
            ignore (this.parametersExpressionList.add((new GDExpression(expressionJSONArray.getString(index)))))
            index <- index + 1
        let mutable eventJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS)
        size <- eventJSONArray.length()
        let mutable index : int = 0
        while index < size do
            nextJSONObject <- eventJSONArray.getJSONObject(index)
            ignore (this.eventList.add(eventFactory.create(nextJSONObject)))
            index <- index + 1
        ()


