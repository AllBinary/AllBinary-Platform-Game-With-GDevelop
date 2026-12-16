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
mutable struct GDVideoResource <: JObject
    GDVideoResource() = new()
end


function initFieldsGDVideoResource(this::GDVideoResource)
    nothing
end


function initGDVideoResource(this::GDVideoResource, kind, jsonObject::jOverloadType(:JSONObject))
        jInitBase(:GDResource, this, kind, jsonObject)
        nothing
end

function newGDVideoResource(kind, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDVideoResource)
    this = GDVideoResource()
    initGDVideoResource(this, kind, jsonObject)
    this
end

