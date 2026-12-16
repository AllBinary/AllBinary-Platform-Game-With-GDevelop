#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.gdevelop.json.event.GDExpression
# java-import org.allbinary.gdevelop.json.event.GDInstruction
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONObject
# java-import org.json.JSONArray

# extends GDStandardEvent: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDWhileEvent <: JObject
    whileConditionInstructionList::Any
    infiniteLoopWarning::Bool
    justCreatedByTheUser::Bool
    GDWhileEvent() = new(nothing, false, false)
end


function initFieldsGDWhileEvent(this::GDWhileEvent)
    this.whileConditionInstructionList = AllBinary.newBasicArrayListD()
    
    
    nothing
end


function initGDWhileEvent(this::GDWhileEvent, type_, jsonObject::jOverloadType(:JSONObject))
        jInitBase(:GDStandardEvent, this, type_, jsonObject)
        initFieldsGDWhileEvent(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        this.justCreatedByTheUser = false
        this.infiniteLoopWarning = AllBinary.getBoolean(jsonObject, gdProjectStrings.INFINITE_LOOP_WARNING)
        local whileConditionJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.WHILE_CONDITIONS)
        local size::Int32 = AllBinary.length(whileConditionJSONArray)
        local nextJSONObject = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            nextJSONObject = AllBinary.getJSONObject(whileConditionJSONArray, index)
            AllBinary.add(this.whileConditionInstructionList, AllBinary.newGDInstruction(nextJSONObject))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

function newGDWhileEvent(type_, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDWhileEvent)
    this = GDWhileEvent()
    initGDWhileEvent(this, type_, jsonObject)
    this
end

