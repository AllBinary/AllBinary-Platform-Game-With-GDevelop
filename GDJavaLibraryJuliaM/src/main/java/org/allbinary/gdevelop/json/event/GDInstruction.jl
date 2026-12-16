#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONArray
# java-import org.json.JSONObject

mutable struct GDInstruction <: JObject
    typeValue::Any
    parametersExpressionList::Any
    GDInstruction() = new(nothing, nothing)
end


function initFieldsGDInstruction(this::GDInstruction)
    
    this.parametersExpressionList = AllBinary.newBasicArrayListD()
    nothing
end


function initGDInstruction(this::GDInstruction, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDInstruction(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        local typeJSONObject = AllBinary.getJSONObject(jsonObject, gdProjectStrings.TYPE)
        this.typeValue = AllBinary.getString(typeJSONObject, gdProjectStrings.VALUE)
        local expressionJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.PARAMETERS)
        local size::Int32 = AllBinary.length(expressionJSONArray)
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
        nothing
end

function newGDInstruction(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDInstruction)
    this = GDInstruction()
    initGDInstruction(this, jsonObject)
    this
end

