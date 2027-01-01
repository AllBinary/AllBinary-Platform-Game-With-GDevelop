#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONArray
# java-import org.json.JSONObject

mutable struct GDObject <: JObject
    jsonObject::Any
    type_::Any
    name::Any
    tags::Any
    variableList::Any
    effectsList::Any
    behaviorContentList::Any
    GDObject() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGDObject(this::GDObject)
    
    
    
    
    this.variableList = AllBinary.newBasicArrayListD()
    this.effectsList = AllBinary.newBasicArrayListD()
    this.behaviorContentList = AllBinary.newBasicArrayListD()
    nothing
end


function initGDObject(this::GDObject, type_, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDObject(this)
        this.jsonObject = jsonObject
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        this.type_ = type_
        this.name = AllBinary.getString(jsonObject, gdProjectStrings.NAME)
        if AllBinary.has(jsonObject, gdProjectStrings.TAGS)
            this.tags = AllBinary.getString(jsonObject, gdProjectStrings.TAGS)
        else
            this.tags = AllBinary.getInstance(StringUtil).EMPTY_STRING
        end
        local variableJSONArray = (AllBinary.has(jsonObject, gdProjectStrings.VARIABLES) ? AllBinary.getJSONArray(jsonObject, gdProjectStrings.VARIABLES) : AllBinary.newJSONArray())
        local size::Int32 = AllBinary.length(variableJSONArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            AllBinary.add(this.variableList, AllBinary.newGDVariable(AllBinary.getJSONObject(variableJSONArray, index)))
                index += Int32(1)
            end
        end
        if AllBinary.has(jsonObject, gdProjectStrings.EFFECTS)
            local effectsJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.EFFECTS)
            size = AllBinary.length(effectsJSONArray)
            let
                index = (0 % Int32)
                while index < size
                AllBinary.add(this.effectsList, AllBinary.newGDEffect(AllBinary.getJSONObject(effectsJSONArray, index)))
                    index += Int32(1)
                end
            end
        end
        local behaviorsJSONArray = (AllBinary.has(jsonObject, gdProjectStrings.BEHAVIORS) ? AllBinary.getJSONArray(jsonObject, gdProjectStrings.BEHAVIORS) : AllBinary.newJSONArray())
        size = AllBinary.length(behaviorsJSONArray)
        let
            index = (0 % Int32)
            while index < size
            AllBinary.add(this.behaviorContentList, AllBinary.newGDBehavior(AllBinary.getJSONObject(behaviorsJSONArray, index)))
                index += Int32(1)
            end
        end
        nothing
end

function newGDObject(type_, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDObject)
    this = GDObject()
    initGDObject(this, type_, jsonObject)
    this
end

