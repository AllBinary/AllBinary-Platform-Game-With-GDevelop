#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONArray
# java-import org.json.JSONObject

mutable struct GDPolygon2d <: JObject
    pointList::Any
    GDPolygon2d() = new(nothing)
end


function initFieldsGDPolygon2d(this::GDPolygon2d)
    this.pointList = AllBinary.newBasicArrayListD()
    nothing
end


function initGDPolygon2d(this::GDPolygon2d, jsonArray::jOverloadType(:JSONArray))
        initFieldsGDPolygon2d(this)
        local pointFactory = AllBinary.getInstance(PointFactory)
        local projectStrings = AllBinary.getInstance(GDProjectStrings)
        local size::Int32 = AllBinary.length(jsonArray)
        local jsonObject = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            jsonObject = AllBinary.getJSONObject(jsonArray, index)
            AllBinary.add(this.pointList, AllBinary.createXY(pointFactory, AllBinary.getInt(jsonObject, projectStrings.X), AllBinary.getInt(jsonObject, projectStrings.Y)))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

function newGDPolygon2d(jsonArray::jOverloadType(:JSONArray))
    initializeJavaClass(GDPolygon2d)
    this = GDPolygon2d()
    initGDPolygon2d(this, jsonArray)
    this
end

