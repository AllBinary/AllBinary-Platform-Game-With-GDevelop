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
mutable struct GDJsonResource <: JObject
    disablePreload::Bool
    GDJsonResource() = new(false)
end


function initFieldsGDJsonResource(this::GDJsonResource)
    
    nothing
end


function initGDJsonResource(this::GDJsonResource, kind, jsonObject::jOverloadType(:JSONObject))
        jInitBase(:GDResource, this, kind, jsonObject)
        initFieldsGDJsonResource(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        this.disablePreload = AllBinary.getBoolean(jsonObject, gdProjectStrings.DISABLE_PRELOAD)
        nothing
end

function newGDJsonResource(kind, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDJsonResource)
    this = GDJsonResource()
    initGDJsonResource(this, kind, jsonObject)
    this
end

