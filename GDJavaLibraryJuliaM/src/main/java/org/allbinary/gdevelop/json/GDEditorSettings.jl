#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
# java-import org.json.JSONObject

mutable struct GDEditorSettings <: JObject
    GDEditorSettings() = new()
end


function initFieldsGDEditorSettings(this::GDEditorSettings)
    nothing
end


function initGDEditorSettings(this::GDEditorSettings, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDEditorSettings(this)
        nothing
        nothing
end

function newGDEditorSettings(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDEditorSettings)
    this = GDEditorSettings()
    initGDEditorSettings(this, jsonObject)
    this
end

