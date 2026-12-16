#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.logic.string.StringUtil
# java-import org.json.JSONObject

mutable struct GDEvent <: JObject
    type_::Any
    GDEvent() = new(nothing)
end

const GDEvent_NULL_GDEVENTValue = Ref{Any}(nothing)
const GDEvent_NULL_GDEVENTSet = Ref(false)
function staticGet_NULL_GDEVENT(::Type{GDEvent})
    if !GDEvent_NULL_GDEVENTSet[]
        GDEvent_NULL_GDEVENTSet[] = true
        GDEvent_NULL_GDEVENTValue[] = AllBinary.newGDEvent(AllBinary.getInstance(StringUtil).NULL_STRING, staticGet_NULL_JSONOBJECT(JSONObject))
    end
    GDEvent_NULL_GDEVENTValue[]
end
function staticSet_NULL_GDEVENT(::Type{GDEvent}, value)
    GDEvent_NULL_GDEVENTSet[] = true
    GDEvent_NULL_GDEVENTValue[] = value
end

function initFieldsGDEvent(this::GDEvent)
    
    nothing
end


function initGDEvent(this::GDEvent, type_, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDEvent(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        this.type_ = type_
        nothing
end

function newGDEvent(type_, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDEvent)
    this = GDEvent()
    initGDEvent(this, type_, jsonObject)
    this
end

