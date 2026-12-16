#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource
# java-import org.json.JSONObject

# extends GDResource: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDBitmapFontResource <: JObject
    GDBitmapFontResource() = new()
end


function initFieldsGDBitmapFontResource(this::GDBitmapFontResource)
    nothing
end


function initGDBitmapFontResource(this::GDBitmapFontResource, kind, jsonObject::jOverloadType(:JSONObject))
        jInitBase(:GDResource, this, kind, jsonObject)
        nothing
end

function newGDBitmapFontResource(kind, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDBitmapFontResource)
    this = GDBitmapFontResource()
    initGDBitmapFontResource(this, kind, jsonObject)
    this
end

