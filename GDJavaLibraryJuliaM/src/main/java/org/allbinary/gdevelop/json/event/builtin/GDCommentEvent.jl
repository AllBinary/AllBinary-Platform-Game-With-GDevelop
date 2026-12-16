#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.gdevelop.json.event.GDEvent
# java-import org.allbinary.logic.string.StringUtil
# java-import org.json.JSONObject

# extends GDEvent: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDCommentEvent <: JObject
    r::Int32
    g::Int32
    b::Int32
    textR::Int32
    textG::Int32
    textB::Int32
    comment1::Any
    comment2::Any
    GDCommentEvent() = new(Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), nothing, nothing)
end


function initFieldsGDCommentEvent(this::GDCommentEvent)
    
    
    
    
    
    
    
    
    nothing
end


function initGDCommentEvent(this::GDCommentEvent, type_, jsonObject::jOverloadType(:JSONObject))
        jInitBase(:GDEvent, this, type_, jsonObject)
        initFieldsGDCommentEvent(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        local colorJSONObject = AllBinary.getJSONObject(jsonObject, gdProjectStrings.COLOR)
        this.r = AllBinary.getInt(colorJSONObject, gdProjectStrings.R)
        this.g = AllBinary.getInt(colorJSONObject, gdProjectStrings.G)
        this.b = AllBinary.getInt(colorJSONObject, gdProjectStrings.B)
        this.textR = AllBinary.getInt(colorJSONObject, gdProjectStrings.TEXT_R)
        this.textG = AllBinary.getInt(colorJSONObject, gdProjectStrings.TEXT_G)
        this.textB = AllBinary.getInt(colorJSONObject, gdProjectStrings.TEXT_B)
        this.comment1 = AllBinary.getString(jsonObject, gdProjectStrings.COMMENT)
        if AllBinary.has(jsonObject, gdProjectStrings.COMMENT2)
            this.comment2 = AllBinary.getString(jsonObject, gdProjectStrings.COMMENT2)
        else
            this.comment2 = AllBinary.getInstance(StringUtil).NULL_STRING
        end
        nothing
end

function newGDCommentEvent(type_, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDCommentEvent)
    this = GDCommentEvent()
    initGDCommentEvent(this, type_, jsonObject)
    this
end

