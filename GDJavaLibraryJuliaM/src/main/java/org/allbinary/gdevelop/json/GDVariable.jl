#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.ABHashMap
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONArray
# java-import org.json.JSONObject

mutable struct GDVariable <: JObject
    type_::Any
    string::Any
    value::Float64
    boolValue::Bool
    childVariableMap::Any
    childVariableList::Any
    GDVariable() = new(nothing, nothing, 0.0, false, nothing, nothing)
end


function initFieldsGDVariable(this::GDVariable)
    
    
    
    
    this.childVariableMap = AllBinary.newABHashMap()
    this.childVariableList = AllBinary.newBasicArrayListD()
    nothing
end


function initGDVariable(this::GDVariable, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDVariable(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        local typeFactory = AllBinary.getInstance(GDTypeFactory)
        this.type_ = AllBinary.get(typeFactory, AllBinary.getString(jsonObject, gdProjectStrings.TYPE))
        local string = nothing
        local value::Float64 = 0.0
        local boolValue::Bool = false
        if AllBinary.isPrimitive(typeFactory, this.type_)
            if this.type_ == typeFactory.STRING
                string = AllBinary.getString(jsonObject, gdProjectStrings.VALUE)
                value = 0.0
                boolValue = false
            elseif this.type_ == typeFactory.NUMBER
                string = AllBinary.getInstance(StringUtil).EMPTY_STRING
                value = AllBinary.getDouble(jsonObject, gdProjectStrings.VALUE)
                boolValue = false
            elseif this.type_ == typeFactory.BOOLEAN
                string = AllBinary.getInstance(StringUtil).EMPTY_STRING
                value = 0.0
                boolValue = AllBinary.getBoolean(jsonObject, gdProjectStrings.VALUE)
            else
                string = AllBinary.getInstance(StringUtil).EMPTY_STRING
                value = 0.0
                boolValue = false
            end
        else
            string = AllBinary.getInstance(StringUtil).EMPTY_STRING
            value = 0.0
            boolValue = false
            if AllBinary.has(jsonObject, gdProjectStrings.CHILDREN)
                local variableJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.CHILDREN)
                local size::Int32 = AllBinary.length(variableJSONArray)
                local childJSONObject = nothing
                let
                    local index::Int32 = (0 % Int32)
                    while index < size
                    try
                    childJSONObject = AllBinary.getJSONObject(variableJSONArray, index)
                    if this.type_ == typeFactory.STRUCTURE
                        AllBinary.put(this.childVariableMap, AllBinary.getString(childJSONObject, gdProjectStrings.NAME), AllBinary.newGDVariable(childJSONObject))
                    elseif this.type_ == typeFactory.ARRAY
                        AllBinary.add(this.childVariableList, AllBinary.newGDVariable(childJSONObject))
                    end
                    finally
                        index += Int32(1)
                    end
                    end
                end
            end
        end
        this.string = string
        this.value = value
        this.boolValue = boolValue
        nothing
end

function newGDVariable(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDVariable)
    this = GDVariable()
    initGDVariable(this, jsonObject)
    this
end

