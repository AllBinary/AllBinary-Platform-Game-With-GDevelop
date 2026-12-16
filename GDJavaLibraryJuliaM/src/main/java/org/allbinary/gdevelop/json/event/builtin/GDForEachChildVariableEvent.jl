#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.gdevelop.json.event.GDEvent
# java-import org.allbinary.util.BasicArrayList
# java-import org.json.JSONArray
# java-import org.json.JSONObject

# extends GDStandardEvent: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDForEachChildVariableEvent <: JObject
    valueIteratorVariableName::Any
    keyIteratorVariableName::Any
    iterableVariableName::Any
    GDForEachChildVariableEvent() = new(nothing, nothing, nothing)
end


function initFieldsGDForEachChildVariableEvent(this::GDForEachChildVariableEvent)
    
    
    
    nothing
end


function initGDForEachChildVariableEvent(this::GDForEachChildVariableEvent, type_, jsonObject::jOverloadType(:JSONObject))
        jInitBase(:GDStandardEvent, this, type_, jsonObject)
        initFieldsGDForEachChildVariableEvent(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        this.valueIteratorVariableName = AllBinary.getString(jsonObject, gdProjectStrings.VALUE_ITERATOR_VARIABLE_NAME)
        this.keyIteratorVariableName = AllBinary.getString(jsonObject, gdProjectStrings.KEY_ITERATOR_VARIABLE_NAME)
        this.iterableVariableName = AllBinary.getString(jsonObject, gdProjectStrings.ITERABLE_VARIABLE_NAME)
        nothing
end

function newGDForEachChildVariableEvent(type_, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDForEachChildVariableEvent)
    this = GDForEachChildVariableEvent()
    initGDForEachChildVariableEvent(this, type_, jsonObject)
    this
end

