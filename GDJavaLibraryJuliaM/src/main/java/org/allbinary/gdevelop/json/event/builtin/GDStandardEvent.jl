#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.gdevelop.json.event.GDEvent
# java-import org.allbinary.gdevelop.json.event.GDInstruction
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONArray
# java-import org.json.JSONObject

# extends GDEvent: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDStandardEvent <: JObject
    conditionList::Any
    actionList::Any
    eventList::Any
    GDStandardEvent() = new(nothing, nothing, nothing)
end


function initFieldsGDStandardEvent(this::GDStandardEvent)
    this.conditionList = AllBinary.newBasicArrayListD()
    this.actionList = AllBinary.newBasicArrayListD()
    this.eventList = AllBinary.newBasicArrayListD()
    nothing
end


function initGDStandardEvent(this::GDStandardEvent, type_, jsonObject::jOverloadType(:JSONObject))
        jInitBase(:GDEvent, this, type_, jsonObject)
        initFieldsGDStandardEvent(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        local eventFactory = AllBinary.getInstance(GDEventFactory)
        local conditionJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.CONDITIIONS)
        local size::Int32 = AllBinary.length(conditionJSONArray)
        local nextJSONObject = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            nextJSONObject = AllBinary.getJSONObject(conditionJSONArray, index)
            AllBinary.add(this.conditionList, AllBinary.newGDInstruction(nextJSONObject))
            finally
                index += Int32(1)
            end
            end
        end
        local actionJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.ACTIONS)
        size = AllBinary.length(actionJSONArray)
        let
            index = (0 % Int32)
            while index < size
            try
            nextJSONObject = AllBinary.getJSONObject(actionJSONArray, index)
            AllBinary.add(this.actionList, AllBinary.newGDInstruction(nextJSONObject))
            finally
                index += Int32(1)
            end
            end
        end
        if AllBinary.has(jsonObject, gdProjectStrings.EVENTS)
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
        end
        nothing
end

function newGDStandardEvent(type_, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDStandardEvent)
    this = GDStandardEvent()
    initGDStandardEvent(this, type_, jsonObject)
    this
end

