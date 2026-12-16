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

mutable struct GDSprite <: JObject
    hasCustomCollisionMask::Bool
    imageAsString::Any
    pointList::Any
    originPoint::Any
    centerPoint::Any
    polygon2dList::Any
    GDSprite() = new(false, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGDSprite(this::GDSprite)
    
    
    this.pointList = AllBinary.newBasicArrayListD()
    
    
    this.polygon2dList = AllBinary.newBasicArrayListD()
    nothing
end


function initGDSprite(this::GDSprite, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDSprite(this)
        local projectStrings = AllBinary.getInstance(GDProjectStrings)
        this.hasCustomCollisionMask = AllBinary.getBoolean(jsonObject, projectStrings.HAS_CUSTOM_COLLISION_MASK)
        this.imageAsString = AllBinary.getString(jsonObject, projectStrings.IMAGE)
        local jsonArray = AllBinary.getJSONArray(jsonObject, projectStrings.POINTS)
        local size::Int32 = AllBinary.length(jsonArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.add(this.pointList, AllBinary.newGDPoint(AllBinary.getJSONObject(jsonArray, index)))
            finally
                index += Int32(1)
            end
            end
        end
        this.originPoint = AllBinary.newGDPoint(AllBinary.getJSONObject(jsonObject, projectStrings.ORIGIN_POINTS))
        this.centerPoint = AllBinary.newGDPoint(AllBinary.getJSONObject(jsonObject, projectStrings.CENTER_POINTS))
        local polygon2dJSONArray = AllBinary.getJSONArray(jsonObject, projectStrings.CUSTOM_COLLISION_MASK)
        local size2::Int32 = AllBinary.length(polygon2dJSONArray)
        let
            index = (0 % Int32)
            while index < size2
            try
            AllBinary.add(this.polygon2dList, AllBinary.newGDPolygon2d(AllBinary.getJSONArray(polygon2dJSONArray, index)))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

function newGDSprite(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDSprite)
    this = GDSprite()
    initGDSprite(this, jsonObject)
    this
end

