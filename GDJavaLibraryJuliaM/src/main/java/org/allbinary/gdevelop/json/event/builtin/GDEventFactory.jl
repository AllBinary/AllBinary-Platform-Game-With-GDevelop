#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.gdevelop.json.event.GDEvent
# java-import org.json.JSONObject

mutable struct GDEventFactory <: JObject
    GDEventFactory() = new()
end

const GDEventFactory_instanceValue = Ref{Any}(nothing)
const GDEventFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDEventFactory})
    initializeJavaClass(GDEventFactory)
    if !GDEventFactory_instanceSet[]
        GDEventFactory_instanceSet[] = true
        GDEventFactory_instanceValue[] = AllBinary.newGDEventFactory()
    end
    GDEventFactory_instanceValue[]
end
function staticSet_instance(::Type{GDEventFactory}, value)
    initializeJavaClass(GDEventFactory)
    GDEventFactory_instanceSet[] = true
    GDEventFactory_instanceValue[] = value
end
const GDEventFactory_javaInit = JClassInit()
function initializeJavaClass(::Type{GDEventFactory})
    GDEventFactory_javaInit.state[] == 2 && return nothing
    jInitialize!(GDEventFactory_javaInit, GDEventFactory) do
        GDEventFactory_instanceValue[] = nothing
        GDEventFactory_instanceSet[] = true
        GDEventFactory_instanceValue[] = AllBinary.newGDEventFactory()
    end
    nothing
end


function initFieldsGDEventFactory(this::GDEventFactory)
    nothing
end

function initGDEventFactory(this::GDEventFactory)
    initFieldsGDEventFactory(this)
end

function newGDEventFactory()
    initializeJavaClass(GDEventFactory)
    this = GDEventFactory()
    initGDEventFactory(this)
    this
end


function getInstance(::Type{GDEventFactory})
        initializeJavaClass(GDEventFactory)
        return staticGet_instance(GDEventFactory)
end


function create(this::GDEventFactory, jsonObject::jOverloadType(:JSONObject))
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        local eventTypeFactory = AllBinary.getInstance(GDEventTypeFactory)
        local type_ = AllBinary.getString(jsonObject, gdProjectStrings.TYPE)
        if ("BuiltinCommonInstructions::JsCode" == type_)
            return AllBinary.newGDEvent(type_, jsonObject)
        end
        type_ = AllBinary.get(eventTypeFactory, type_)
        if type_ == eventTypeFactory.COMMENT
            return AllBinary.newGDCommentEvent(type_, jsonObject)
        elseif type_ == eventTypeFactory.FOR_EACH
            return AllBinary.newGDForEachEvent(type_, jsonObject)
        elseif type_ == eventTypeFactory.FOR_EACH_CHILD
            return AllBinary.newGDForEachChildVariableEvent(type_, jsonObject)
        elseif type_ == eventTypeFactory.GROUP
            return AllBinary.newGDGroupEvent(type_, jsonObject)
        elseif type_ == eventTypeFactory.LINK
            return AllBinary.newGDLinkEvent(type_, jsonObject)
        elseif type_ == eventTypeFactory.REPEAT
            return AllBinary.newGDRepeatEvent(type_, jsonObject)
        elseif type_ == eventTypeFactory.STANDARD
            return AllBinary.newGDStandardEvent(type_, jsonObject)
        elseif type_ == eventTypeFactory.WHILE
            return AllBinary.newGDWhileEvent(type_, jsonObject)
        end
        return staticGet_NULL_GDEVENT(GDEvent)
end

