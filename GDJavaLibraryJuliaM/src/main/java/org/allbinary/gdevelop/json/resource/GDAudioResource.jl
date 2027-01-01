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
mutable struct GDAudioResource <: JObject
    preloadAsSound::Bool
    preloadAsMusic::Bool
    GDAudioResource() = new(false, false)
end


function initFieldsGDAudioResource(this::GDAudioResource)
    
    
    nothing
end


function initGDAudioResource(this::GDAudioResource, kind, jsonObject::jOverloadType(:JSONObject))
        jInitBase(:GDResource, this, kind, jsonObject)
        initFieldsGDAudioResource(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        this.preloadAsSound = AllBinary.has(jsonObject, gdProjectStrings.PRELOAD_AS_SOUND) && AllBinary.getBoolean(jsonObject, gdProjectStrings.PRELOAD_AS_SOUND)
        this.preloadAsMusic = AllBinary.has(jsonObject, gdProjectStrings.PRELOAD_AS_MUSIC) && AllBinary.getBoolean(jsonObject, gdProjectStrings.PRELOAD_AS_MUSIC)
        nothing
end

function newGDAudioResource(kind, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDAudioResource)
    this = GDAudioResource()
    initGDAudioResource(this, kind, jsonObject)
    this
end

