#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.json.JSONObject

# extends GDResource: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDImageResource <: JObject
    smooth::Bool
    GDImageResource() = new(false)
end


function initFieldsGDImageResource(this::GDImageResource)
    
    nothing
end


function initGDImageResource(this::GDImageResource, kind, jsonObject::jOverloadType(:JSONObject))
        jInitBase(:GDResource, this, kind, jsonObject)
        initFieldsGDImageResource(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        this.smooth = AllBinary.optBoolean(jsonObject, gdProjectStrings.SMOOTHED, false)
        nothing
end

function newGDImageResource(kind, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDImageResource)
    this = GDImageResource()
    initGDImageResource(this, kind, jsonObject)
    this
end

