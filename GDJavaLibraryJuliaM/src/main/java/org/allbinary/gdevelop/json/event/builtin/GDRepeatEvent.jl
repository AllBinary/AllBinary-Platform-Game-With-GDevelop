#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.gdevelop.json.event.GDExpression
# java-import org.json.JSONObject

# extends GDStandardEvent: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDRepeatEvent <: JObject
    repeatNumberExpression::Any
    repeatNumberExpressionSelected::Bool
    GDRepeatEvent() = new(nothing, false)
end


function initFieldsGDRepeatEvent(this::GDRepeatEvent)
    
    this.repeatNumberExpressionSelected = false
    nothing
end


function initGDRepeatEvent(this::GDRepeatEvent, type_, jsonObject::jOverloadType(:JSONObject))
        jInitBase(:GDStandardEvent, this, type_, jsonObject)
        initFieldsGDRepeatEvent(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        this.repeatNumberExpression = AllBinary.newGDExpression(AllBinary.getString(jsonObject, gdProjectStrings.REPEAT_EXPRESSION))
        nothing
end

function newGDRepeatEvent(type_, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDRepeatEvent)
    this = GDRepeatEvent()
    initGDRepeatEvent(this, type_, jsonObject)
    this
end

