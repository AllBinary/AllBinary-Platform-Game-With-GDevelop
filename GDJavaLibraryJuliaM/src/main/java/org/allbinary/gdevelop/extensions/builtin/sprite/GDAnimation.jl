#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONArray
# java-import org.json.JSONObject

mutable struct GDAnimation <: JObject
    name::Any
    useMultipleDirections::Bool
    directionList::Any
    GDAnimation() = new(nothing, false, nothing)
end


function initFieldsGDAnimation(this::GDAnimation)
    
    
    this.directionList = AllBinary.newBasicArrayListD()
    nothing
end


function initGDAnimation(this::GDAnimation, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDAnimation(this)
        local projectStrings = AllBinary.getInstance(GDProjectStrings)
        this.name = AllBinary.getString(jsonObject, projectStrings.NAME)
        this.useMultipleDirections = AllBinary.getBoolean(jsonObject, projectStrings.USE_MULTIPLE_DIRECTIONS)
        local jsonArray = AllBinary.getJSONArray(jsonObject, projectStrings.DIRECTIONS)
        local size::Int32 = AllBinary.length(jsonArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.add(this.directionList, AllBinary.newGDDirection(AllBinary.getJSONObject(jsonArray, index)))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

function newGDAnimation(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDAnimation)
    this = GDAnimation()
    initGDAnimation(this, jsonObject)
    this
end

