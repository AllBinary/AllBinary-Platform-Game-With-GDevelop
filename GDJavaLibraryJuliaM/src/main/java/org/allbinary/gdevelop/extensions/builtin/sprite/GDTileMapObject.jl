#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite
# java-import org.allbinary.gdevelop.json.GDObject
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.json.JSONObject

# extends GDObject: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDTileMapObject <: JObject
    content_pGDTileMapObject::Any
    GDTileMapObject() = new(nothing)
end


function initFieldsGDTileMapObject(this::GDTileMapObject)
    
    nothing
end


function initGDTileMapObject(this::GDTileMapObject, type_, jsonObject::jOverloadType(:JSONObject))
        jInitBase(:GDObject, this, type_, jsonObject)
        initFieldsGDTileMapObject(this)
        local projectStrings = AllBinary.getInstance(GDProjectStrings)
        local contentJSONObject = AllBinary.getJSONObject(jsonObject, projectStrings.CONTENT)
        this.content_pGDTileMapObject = AllBinary.newGDContent(contentJSONObject)
        nothing
end

function newGDTileMapObject(type_, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDTileMapObject)
    this = GDTileMapObject()
    initGDTileMapObject(this, type_, jsonObject)
    this
end

