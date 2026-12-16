#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
# java-import org.allbinary.gdevelop.json.event.GDExpression
# java-import org.allbinary.logic.string.StringUtil
# java-import org.json.JSONObject

# extends GDStandardEvent: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDForEachEvent <: JObject
    objectsToPickExpression::Any
    objectsToPickSelected::Bool
    GDForEachEvent() = new(nothing, false)
end


function initFieldsGDForEachEvent(this::GDForEachEvent)
    
    
    nothing
end


function initGDForEachEvent(this::GDForEachEvent, type_, jsonObject::jOverloadType(:JSONObject))
        jInitBase(:GDStandardEvent, this, type_, jsonObject)
        initFieldsGDForEachEvent(this)
        this.objectsToPickExpression = AllBinary.newGDExpression(AllBinary.getInstance(StringUtil).EMPTY_STRING)
        this.objectsToPickSelected = false
        nothing
end

function newGDForEachEvent(type_, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDForEachEvent)
    this = GDForEachEvent()
    initGDForEachEvent(this, type_, jsonObject)
    this
end

