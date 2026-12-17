namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 *)

[<AllowNullLiteral>]
type GDVariable =
    [<DefaultValue(false)>] val mutable type_ : string
    [<DefaultValue(false)>] val mutable string : string
    [<DefaultValue(false)>] val mutable value : float
    [<DefaultValue(false)>] val mutable boolValue : bool
    [<DefaultValue(false)>] val mutable childVariableMap : ABHashMap
    [<DefaultValue(false)>] val mutable childVariableList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDVariable.jclinitDone then
            GDVariable.jclinitDone <- true
            GDVariable.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDVariable() : unit =
        this.childVariableMap <- (new ABHashMap())
        this.childVariableList <- (new BasicArrayListD())
        ()
    
    new (jsonObject: JSONObject) as this =
        {  }
        then
            this.jfields_GDVariable()
            this.jctor1(jsonObject)
    member this.jctor1(jsonObject: JSONObject) : unit =
        let mutable gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        let mutable typeFactory : GDTypeFactory = GDTypeFactory.getInstance()
        this.type_ <- typeFactory.get(jsonObject.getString(gdProjectStrings.TYPE))
        let mutable string_ : string = null
        let mutable value : float = 0.0
        let mutable boolValue : bool = false
        if typeFactory.isPrimitive(this.type_) then
            if (JR.sameString(this.type_, typeFactory.STRING)) then
                string_ <- jsonObject.getString(gdProjectStrings.VALUE)
                value <- 0.0
                boolValue <- false
            elif (JR.sameString(this.type_, typeFactory.NUMBER)) then
                string_ <- StringUtil.getInstance().EMPTY_STRING
                value <- jsonObject.getDouble(gdProjectStrings.VALUE)
                boolValue <- false
            elif (JR.sameString(this.type_, typeFactory.BOOLEAN)) then
                string_ <- StringUtil.getInstance().EMPTY_STRING
                value <- 0.0
                boolValue <- jsonObject.getBoolean(gdProjectStrings.VALUE)
            else
                string_ <- StringUtil.getInstance().EMPTY_STRING
                value <- 0.0
                boolValue <- false
        else
            string_ <- StringUtil.getInstance().EMPTY_STRING
            value <- 0.0
            boolValue <- false
            if jsonObject.has(gdProjectStrings.CHILDREN) then
                let mutable variableJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.CHILDREN)
                let mutable size : int = variableJSONArray.length()
                let mutable childJSONObject : JSONObject = null
                let mutable index : int = 0
                while index < size do
                    childJSONObject <- variableJSONArray.getJSONObject(index)
                    if (JR.sameString(this.type_, typeFactory.STRUCTURE)) then
                        ignore (this.childVariableMap.put(childJSONObject.getString(gdProjectStrings.NAME), (new GDVariable(childJSONObject))))
                    elif (JR.sameString(this.type_, typeFactory.ARRAY)) then
                        ignore (this.childVariableList.add((new GDVariable(childJSONObject))))
                    index <- index + 1
        this.string <- string_
        this.value <- value
        this.boolValue <- boolValue
        ()


