#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONArray
# java-import org.json.JSONObject

mutable struct GDDirection <: JObject
    logUtil::Any
    looping::Bool
    timeBetweenFrames::Int32
    spriteList::Any
    GDDirection() = new(nothing, false, Int32(0), nothing)
end


function initFieldsGDDirection(this::GDDirection)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    this.spriteList = AllBinary.newBasicArrayListD()
    nothing
end


function initGDDirection(this::GDDirection, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDDirection(this)
        local projectStrings = AllBinary.getInstance(GDProjectStrings)
        this.looping = AllBinary.getBoolean(jsonObject, projectStrings.LOOPING)
        this.timeBetweenFrames = AllBinary.getInt(jsonObject, projectStrings.TIME_BETWEEN_FRAMES)
        local jsonArray = AllBinary.getJSONArray(jsonObject, projectStrings.SPRITES)
        local size::Int32 = AllBinary.length(jsonArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.add(this.spriteList, AllBinary.newGDSprite(AllBinary.getJSONObject(jsonArray, index)))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

function newGDDirection(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDDirection)
    this = GDDirection()
    initGDDirection(this, jsonObject)
    this
end

