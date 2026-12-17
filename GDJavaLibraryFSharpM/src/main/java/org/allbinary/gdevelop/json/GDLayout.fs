namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDLayout =
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable basicColor : BasicColor
    [<DefaultValue(false)>] val mutable title : string
    [<DefaultValue(false)>] val mutable standardSortMethod : bool
    [<DefaultValue(false)>] val mutable stopSoundsOnStartup : bool
    [<DefaultValue(false)>] val mutable disableInputWhenNotFocused : bool
    [<DefaultValue(false)>] val mutable objectList : BasicArrayList
    [<DefaultValue(false)>] val mutable initialInstanceList : BasicArrayList
    [<DefaultValue(false)>] val mutable layerList : BasicArrayList
    [<DefaultValue(false)>] val mutable variableList : BasicArrayList
    [<DefaultValue(false)>] val mutable behaviorContentList : BasicArrayList
    [<DefaultValue(false)>] val mutable eventList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDLayout.jclinitDone then
            GDLayout.jclinitDone <- true
            GDLayout.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDLayout() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.objectList <- (new BasicArrayListD())
        this.initialInstanceList <- (new BasicArrayListD())
        this.layerList <- (new BasicArrayListD())
        this.variableList <- (new BasicArrayListD())
        this.behaviorContentList <- (new BasicArrayListD())
        this.eventList <- (new BasicArrayListD())
        ()
    
    new (jsonObject: JSONObject) as this =
        {  }
        then
            this.jfields_GDLayout()
            this.jctor1(jsonObject)
    member this.jctor1(jsonObject: JSONObject) : unit =
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.name <- jsonObject.getString(gdProjectStrings.NAME)
        this.basicColor <- BasicColorFactory.getInstance().createInstanceARGB(BasicColorUtil.getInstance().ALPHA, jsonObject.getInt(gdProjectStrings.R), jsonObject.getInt(gdProjectStrings.G_V), jsonObject.getInt(gdProjectStrings.B), this.name)
        if jsonObject.has(gdProjectStrings.TITLE) then
            this.title <- jsonObject.getString(gdProjectStrings.TITLE)
        else
            this.title <- StringUtil.getInstance().EMPTY_STRING
        this.standardSortMethod <- jsonObject.getBoolean(gdProjectStrings.STANDARD_SORT_METHOD)
        this.stopSoundsOnStartup <- jsonObject.getBoolean(gdProjectStrings.STOP_SOUNDS_ON_STARTUP)
        this.disableInputWhenNotFocused <- jsonObject.getBoolean(gdProjectStrings.DISABLE_INPUT_WHEN_NOT_FOCUSED)
        let mutable objectFactory : GDObjectFactory = GDObjectFactory.getInstance()
        let mutable objectJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.OBJECTS)
        let mutable size : int = objectJSONArray.length()
        let mutable nextJSONObject : JSONObject = null
        let mutable index : int = 0
        while index < size do
            nextJSONObject <- objectJSONArray.getJSONObject(index)
            ignore (this.objectList.add(objectFactory.create(nextJSONObject)))
            index <- index + 1
        let mutable initialInstancesJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES)
        size <- initialInstancesJSONArray.length()
        let mutable index : int = 0
        while index < size do
            nextJSONObject <- initialInstancesJSONArray.getJSONObject(index)
            ignore (this.initialInstanceList.add((new GDInitialInstance(nextJSONObject))))
            index <- index + 1
        let mutable variableJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.VARIABLES)
        size <- variableJSONArray.length()
        let mutable index : int = 0
        while index < size do
            ignore (this.variableList.add((new GDVariable(variableJSONArray.getJSONObject(index)))))
            index <- index + 1
        let mutable layersJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.LAYERS)
        size <- layersJSONArray.length()
        let mutable index : int = 0
        while index < size do
            nextJSONObject <- layersJSONArray.getJSONObject(index)
            ignore (this.layerList.add((new GDLayer(nextJSONObject))))
            index <- index + 1
        let mutable behaviorsJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS_SHARED_DATA)
        size <- behaviorsJSONArray.length()
        let mutable index : int = 0
        while index < size do
            nextJSONObject <- behaviorsJSONArray.getJSONObject(index)
            ignore (this.behaviorContentList.add((new GDBehavior(nextJSONObject))))
            index <- index + 1
        let mutable eventFactory : GDEventFactory = GDEventFactory.getInstance()
        let mutable eventJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS)
        size <- eventJSONArray.length()
        let mutable event_ : GDEvent = null
        let mutable index : int = 0
        while index < size do
            event_ <- eventFactory.create(eventJSONArray.getJSONObject(index))
            if not (JR.same(event_, GDEvent.NULL_GDEVENT)) then
                ignore (this.eventList.add(event_))
            else
                let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, (new JException()))
            index <- index + 1
        ()


