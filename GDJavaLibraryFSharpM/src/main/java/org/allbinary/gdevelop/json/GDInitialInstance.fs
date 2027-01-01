namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDInitialInstance =
    [<DefaultValue(false)>] val mutable numberPropertiesMap : ABHashMap
    [<DefaultValue(false)>] val mutable stringPropertiesMap : ABHashMap
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable x : float
    [<DefaultValue(false)>] val mutable y : float
    [<DefaultValue(false)>] val mutable angle : float
    [<DefaultValue(false)>] val mutable zOrder : int
    [<DefaultValue(false)>] val mutable layer : string
    [<DefaultValue(false)>] val mutable personalizedSize : bool
    [<DefaultValue(false)>] val mutable width : float
    [<DefaultValue(false)>] val mutable height : float
    [<DefaultValue(false)>] val mutable initialVariableList : BasicArrayList
    [<DefaultValue(false)>] val mutable persistentUuid : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDInitialInstance.jclinitDone then
            GDInitialInstance.jclinitDone <- true
            GDInitialInstance.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDInitialInstance() : unit =
        this.numberPropertiesMap <- (new ABHashMap())
        this.stringPropertiesMap <- (new ABHashMap())
        this.initialVariableList <- (new BasicArrayListD())
        ()
    
    new (jsonObject: JSONObject) as this =
        {  }
        then
            this.jfields_GDInitialInstance()
            this.jctor1(jsonObject)
    member this.jctor1(jsonObject: JSONObject) : unit =
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.name <- jsonObject.getString(gdProjectStrings.NAME)
        this.x <- jsonObject.getDouble(gdProjectStrings.X)
        this.y <- jsonObject.getDouble(gdProjectStrings.Y)
        this.angle <- jsonObject.getDouble(gdProjectStrings.ANGLE)
        this.zOrder <- jsonObject.getInt(gdProjectStrings.Z_ORDER)
        this.personalizedSize <- jsonObject.getBoolean(gdProjectStrings.CUSTOM_SIZE)
        this.layer <- jsonObject.getString(gdProjectStrings.LAYER)
        this.width <- (if this.personalizedSize || jsonObject.has(gdProjectStrings.WIDTH) then jsonObject.getDouble(gdProjectStrings.WIDTH) else float (0))
        this.height <- (if this.personalizedSize || jsonObject.has(gdProjectStrings.HEIGHT) then jsonObject.getDouble(gdProjectStrings.HEIGHT) else float (0))
        this.persistentUuid <- (if jsonObject.has(gdProjectStrings.PERSISTED_UUID) then jsonObject.getString(gdProjectStrings.PERSISTED_UUID) else "")
        let mutable numberPropertiesJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.NUMBER_PROPERTIES)
        let mutable size : int = numberPropertiesJSONArray.length()
        let mutable nextJSONObject : JSONObject = null
        let mutable name : string = null
        let mutable valueAsDouble : Double = null
        let mutable index : int = 0
        while index < size do
            nextJSONObject <- numberPropertiesJSONArray.getJSONObject(index)
            name <- nextJSONObject.getString(gdProjectStrings.NAME)
            valueAsDouble <- nextJSONObject.getDouble(gdProjectStrings.VALUE)
            ignore (this.numberPropertiesMap.put(name, valueAsDouble))
            index <- index + 1
        let mutable stringPropertiesJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.STRING_PROPERTIES)
        size <- stringPropertiesJSONArray.length()
        let mutable value : string = null
        let mutable index : int = 0
        while index < size do
            nextJSONObject <- stringPropertiesJSONArray.getJSONObject(index)
            name <- nextJSONObject.getString(gdProjectStrings.NAME)
            value <- nextJSONObject.getString(gdProjectStrings.VALUE)
            ignore (this.stringPropertiesMap.put(name, value))
            index <- index + 1
        let mutable variableJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.INITIAL_VARIABLE)
        size <- variableJSONArray.length()
        let mutable index : int = 0
        while index < size do
            ignore (this.initialVariableList.add((new GDVariable(variableJSONArray.getJSONObject(index)))))
            index <- index + 1
        ()


