#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
# java-import org.json.JSONArray
# java-import org.json.JSONObject

mutable struct GDIdeLayout <: JObject
    editorSettings::Any
    objectsGroups::Any
    GDIdeLayout() = new(nothing, nothing)
end


function initFieldsGDIdeLayout(this::GDIdeLayout)
    
    
    nothing
end


function initGDIdeLayout(this::GDIdeLayout, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDIdeLayout(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        this.editorSettings = AllBinary.newGDEditorSettings(AllBinary.getJSONObject(jsonObject, gdProjectStrings.EDITOR_SETTINGS))
        this.objectsGroups = AllBinary.getJSONArray(jsonObject, gdProjectStrings.OBJECT_GROUPS)
        nothing
end

function newGDIdeLayout(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDIdeLayout)
    this = GDIdeLayout()
    initGDIdeLayout(this, jsonObject)
    this
end

