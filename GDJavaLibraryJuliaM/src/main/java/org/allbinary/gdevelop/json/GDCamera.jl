#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
# java-import org.json.JSONObject

mutable struct GDCamera <: JObject
    defaultSize::Bool
    defaultViewport::Bool
    x1::Float64
    y1::Float64
    x2::Float64
    y2::Float64
    width::Float64
    height::Float64
    GDCamera() = new(false, false, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0)
end


function initFieldsGDCamera(this::GDCamera)
    
    
    
    
    
    
    
    
    nothing
end


function initGDCamera(this::GDCamera, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDCamera(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        this.defaultSize = AllBinary.getBoolean(jsonObject, gdProjectStrings.DEFAULT_SIZE)
        this.defaultViewport = AllBinary.getBoolean(jsonObject, gdProjectStrings.DEFAULT_VIEWPORT)
        this.width = AllBinary.getDouble(jsonObject, gdProjectStrings.WIDTH)
        this.height = AllBinary.getDouble(jsonObject, gdProjectStrings.HEIGHT)
        this.x1 = AllBinary.getDouble(jsonObject, gdProjectStrings.VIEWPORT_LEFT)
        this.y1 = AllBinary.getDouble(jsonObject, gdProjectStrings.VIEWPORT_TOP)
        this.x2 = AllBinary.getDouble(jsonObject, gdProjectStrings.VIEWPORT_RIGHT)
        this.y2 = AllBinary.getDouble(jsonObject, gdProjectStrings.VIEWPORT_BOTTOM)
        nothing
end

function newGDCamera(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDCamera)
    this = GDCamera()
    initGDCamera(this, jsonObject)
    this
end

