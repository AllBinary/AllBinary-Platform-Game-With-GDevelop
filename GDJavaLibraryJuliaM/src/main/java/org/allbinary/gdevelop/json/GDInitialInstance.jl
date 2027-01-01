#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
# java-import org.allbinary.util.ABHashMap
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONArray
# java-import org.json.JSONObject

mutable struct GDInitialInstance <: JObject
    numberPropertiesMap::Any
    stringPropertiesMap::Any
    name::Any
    x::Float64
    y::Float64
    angle::Float64
    zOrder::Int32
    layer::Any
    personalizedSize::Bool
    width::Float64
    height::Float64
    initialVariableList::Any
    persistentUuid::Any
    GDInitialInstance() = new(nothing, nothing, nothing, 0.0, 0.0, 0.0, Int32(0), nothing, false, 0.0, 0.0, nothing, nothing)
end


function initFieldsGDInitialInstance(this::GDInitialInstance)
    this.numberPropertiesMap = AllBinary.newABHashMap()
    this.stringPropertiesMap = AllBinary.newABHashMap()
    
    
    
    
    
    
    
    
    
    this.initialVariableList = AllBinary.newBasicArrayListD()
    
    nothing
end


function initGDInitialInstance(this::GDInitialInstance, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDInitialInstance(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        this.name = AllBinary.getString(jsonObject, gdProjectStrings.NAME)
        this.x = AllBinary.getDouble(jsonObject, gdProjectStrings.X)
        this.y = AllBinary.getDouble(jsonObject, gdProjectStrings.Y)
        this.angle = AllBinary.getDouble(jsonObject, gdProjectStrings.ANGLE)
        this.zOrder = AllBinary.getInt(jsonObject, gdProjectStrings.Z_ORDER)
        this.personalizedSize = AllBinary.getBoolean(jsonObject, gdProjectStrings.CUSTOM_SIZE)
        this.layer = AllBinary.getString(jsonObject, gdProjectStrings.LAYER)
        this.width = (this.personalizedSize || AllBinary.has(jsonObject, gdProjectStrings.WIDTH) ? AllBinary.getDouble(jsonObject, gdProjectStrings.WIDTH) : (0 % Int32))
        this.height = (this.personalizedSize || AllBinary.has(jsonObject, gdProjectStrings.HEIGHT) ? AllBinary.getDouble(jsonObject, gdProjectStrings.HEIGHT) : (0 % Int32))
        this.persistentUuid = (AllBinary.has(jsonObject, gdProjectStrings.PERSISTED_UUID) ? AllBinary.getString(jsonObject, gdProjectStrings.PERSISTED_UUID) : "")
        local numberPropertiesJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.NUMBER_PROPERTIES)
        local size::Int32 = AllBinary.length(numberPropertiesJSONArray)
        local nextJSONObject = nothing
        local name = nothing
        local valueAsDouble = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            nextJSONObject = AllBinary.getJSONObject(numberPropertiesJSONArray, index)
            name = AllBinary.getString(nextJSONObject, gdProjectStrings.NAME)
            valueAsDouble = AllBinary.getDouble(nextJSONObject, gdProjectStrings.VALUE)
            AllBinary.put(this.numberPropertiesMap, name, valueAsDouble)
                index += Int32(1)
            end
        end
        local stringPropertiesJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.STRING_PROPERTIES)
        size = AllBinary.length(stringPropertiesJSONArray)
        local value = nothing
        let
            index = (0 % Int32)
            while index < size
            nextJSONObject = AllBinary.getJSONObject(stringPropertiesJSONArray, index)
            name = AllBinary.getString(nextJSONObject, gdProjectStrings.NAME)
            value = AllBinary.getString(nextJSONObject, gdProjectStrings.VALUE)
            AllBinary.put(this.stringPropertiesMap, name, value)
                index += Int32(1)
            end
        end
        local variableJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.INITIAL_VARIABLE)
        size = AllBinary.length(variableJSONArray)
        let
            index = (0 % Int32)
            while index < size
            AllBinary.add(this.initialVariableList, AllBinary.newGDVariable(AllBinary.getJSONObject(variableJSONArray, index)))
                index += Int32(1)
            end
        end
        nothing
end

function newGDInitialInstance(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDInitialInstance)
    this = GDInitialInstance()
    initGDInitialInstance(this, jsonObject)
    this
end

