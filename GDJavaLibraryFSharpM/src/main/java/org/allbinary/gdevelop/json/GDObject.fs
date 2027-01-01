namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDObject =
    [<DefaultValue(false)>] val mutable jsonObject : JSONObject
    [<DefaultValue(false)>] val mutable type_ : string
    [<DefaultValue(false)>] val mutable name : string
    [<DefaultValue(false)>] val mutable tags : string
    [<DefaultValue(false)>] val mutable variableList : BasicArrayList
    [<DefaultValue(false)>] val mutable effectsList : BasicArrayList
    [<DefaultValue(false)>] val mutable behaviorContentList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDObject.jclinitDone then
            GDObject.jclinitDone <- true
            GDObject.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDObject() : unit =
        this.variableList <- (new BasicArrayListD())
        this.effectsList <- (new BasicArrayListD())
        this.behaviorContentList <- (new BasicArrayListD())
        ()
    
    new (type_: string, jsonObject: JSONObject) as this =
        {  }
        then
            this.jfields_GDObject()
            this.jctor1(type_, jsonObject)
    member this.jctor1(type_: string, jsonObject: JSONObject) : unit =
        this.jsonObject <- jsonObject
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        this.type_ <- type_
        this.name <- jsonObject.getString(gdProjectStrings.NAME)
        if jsonObject.has(gdProjectStrings.TAGS) then
            this.tags <- jsonObject.getString(gdProjectStrings.TAGS)
        else
            this.tags <- StringUtil.getInstance().EMPTY_STRING
        let mutable variableJSONArray : JSONArray = (if jsonObject.has(gdProjectStrings.VARIABLES) then jsonObject.getJSONArray(gdProjectStrings.VARIABLES) else (new JSONArray()))
        let mutable size : int = variableJSONArray.length()
        let mutable index : int = 0
        while index < size do
            ignore (this.variableList.add((new GDVariable(variableJSONArray.getJSONObject(index)))))
            index <- index + 1
        if jsonObject.has(gdProjectStrings.EFFECTS) then
            let mutable effectsJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.EFFECTS)
            size <- effectsJSONArray.length()
            let mutable index : int = 0
            while index < size do
                ignore (this.effectsList.add((new GDEffect(effectsJSONArray.getJSONObject(index)))))
                index <- index + 1
        let mutable behaviorsJSONArray : JSONArray = (if jsonObject.has(gdProjectStrings.BEHAVIORS) then jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS) else (new JSONArray()))
        size <- behaviorsJSONArray.length()
        let mutable index : int = 0
        while index < size do
            ignore (this.behaviorContentList.add((new GDBehavior(behaviorsJSONArray.getJSONObject(index)))))
            index <- index + 1
        ()


