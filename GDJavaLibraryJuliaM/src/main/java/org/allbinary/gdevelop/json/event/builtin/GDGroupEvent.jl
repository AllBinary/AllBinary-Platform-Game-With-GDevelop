#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.gdevelop.json.event.GDEvent
# java-import org.allbinary.gdevelop.json.event.GDExpression
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONArray
# java-import org.json.JSONObject

# extends GDEvent: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGroupEvent <: JObject
    name::Any
    source::Any
    creationTime::Int32
    colorR::Int32
    colorG::Int32
    colorB::Int32
    parametersExpressionList::Any
    eventList::Any
    GDGroupEvent() = new(nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0), nothing, nothing)
end


function initFieldsGDGroupEvent(this::GDGroupEvent)
    
    
    
    
    
    
    this.parametersExpressionList = AllBinary.newBasicArrayListD()
    this.eventList = AllBinary.newBasicArrayListD()
    nothing
end


function initGDGroupEvent(this::GDGroupEvent, type_, jsonObject::jOverloadType(:JSONObject))
        jInitBase(:GDEvent, this, type_, jsonObject)
        initFieldsGDGroupEvent(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        local eventFactory = AllBinary.getInstance(GDEventFactory)
        this.name = AllBinary.getString(jsonObject, gdProjectStrings.NAME)
        this.source = AllBinary.getString(jsonObject, gdProjectStrings.SOURCE)
        this.creationTime = AllBinary.getInt(jsonObject, gdProjectStrings.CREATION_TIME)
        this.colorR = AllBinary.getInt(jsonObject, gdProjectStrings.COLOR_R)
        this.colorG = AllBinary.getInt(jsonObject, gdProjectStrings.COLOR_G)
        this.colorB = AllBinary.getInt(jsonObject, gdProjectStrings.COLOR_B)
        local expressionJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.PARAMETERS)
        local size::Int32 = AllBinary.length(expressionJSONArray)
        local nextJSONObject = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.add(this.parametersExpressionList, AllBinary.newGDExpression(AllBinary.getString(expressionJSONArray, index)))
            finally
                index += Int32(1)
            end
            end
        end
        local eventJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.EVENTS)
        size = AllBinary.length(eventJSONArray)
        let
            index = (0 % Int32)
            while index < size
            try
            nextJSONObject = AllBinary.getJSONObject(eventJSONArray, index)
            AllBinary.add(this.eventList, AllBinary.create(eventFactory, nextJSONObject))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

function newGDGroupEvent(type_, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDGroupEvent)
    this = GDGroupEvent()
    initGDGroupEvent(this, type_, jsonObject)
    this
end

