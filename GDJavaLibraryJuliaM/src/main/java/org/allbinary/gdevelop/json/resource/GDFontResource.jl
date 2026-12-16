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
mutable struct GDFontResource <: JObject
    GDFontResource() = new()
end


function initFieldsGDFontResource(this::GDFontResource)
    nothing
end


function initGDFontResource(this::GDFontResource, kind, jsonObject::jOverloadType(:JSONObject))
        jInitBase(:GDResource, this, kind, jsonObject)
        nothing
end

function newGDFontResource(kind, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDFontResource)
    this = GDFontResource()
    initGDFontResource(this, kind, jsonObject)
    this
end

