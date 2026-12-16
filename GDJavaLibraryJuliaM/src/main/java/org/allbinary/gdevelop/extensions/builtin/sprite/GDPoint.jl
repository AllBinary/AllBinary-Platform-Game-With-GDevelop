#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.json.JSONObject

mutable struct GDPoint <: JObject
    logUtil::Any
    name::Any
    automatic::Bool
    x::Int32
    y::Int32
    GDPoint() = new(nothing, nothing, false, Int32(0), Int32(0))
end


function initFieldsGDPoint(this::GDPoint)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    
    
    nothing
end


function initGDPoint(this::GDPoint, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDPoint(this)
        local projectStrings = AllBinary.getInstance(GDProjectStrings)
        this.name = AllBinary.getString(jsonObject, projectStrings.NAME)
        local automatic::Bool = false
        if AllBinary.has(jsonObject, projectStrings.AUTOMATIC)
            automatic = AllBinary.getBoolean(jsonObject, projectStrings.AUTOMATIC)
        end
        this.automatic = automatic
        this.x = AllBinary.getInt(jsonObject, projectStrings.X)
        this.y = AllBinary.getInt(jsonObject, projectStrings.Y)
        nothing
end

function newGDPoint(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDPoint)
    this = GDPoint()
    initGDPoint(this, jsonObject)
    this
end

