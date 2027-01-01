#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONObject

mutable struct GDContent <: JObject
    tilemapJsonFile::Any
    tilesetJsonFile::Any
    tilemapAtlasImage::Any
    displayMode::Any
    layerIndex::Int32
    levelIndex::Int32
    animationSpeedScale::Any
    animationFps::Any
    directionList::Any
    GDContent() = new(nothing, nothing, nothing, nothing, Int32(0), Int32(0), nothing, nothing, nothing)
end


function initFieldsGDContent(this::GDContent)
    
    
    
    
    
    
    
    
    this.directionList = AllBinary.newBasicArrayListD()
    nothing
end


function initGDContent(this::GDContent, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDContent(this)
        local projectStrings = AllBinary.getInstance(GDProjectStrings)
        this.tilemapJsonFile = AllBinary.getString(jsonObject, projectStrings.TILEMAP_JSON_FILE)
        this.tilesetJsonFile = AllBinary.getString(jsonObject, projectStrings.TILESET_JSON_FILE)
        this.tilemapAtlasImage = AllBinary.getString(jsonObject, projectStrings.TILEMAP_ATLAS_IMAGE)
        this.displayMode = AllBinary.getString(jsonObject, projectStrings.DISPLAY_MODE)
        this.layerIndex = AllBinary.getInt(jsonObject, projectStrings.LAYER_INDEX)
        local levelIndex::Int32 = (0 % Int32)
        if AllBinary.has(jsonObject, projectStrings.LEVEL_INDEX)
            levelIndex = AllBinary.getInt(jsonObject, projectStrings.LEVEL_INDEX)
        end
        this.levelIndex = levelIndex
        this.animationSpeedScale = AllBinary.valueOf(Double, AllBinary.getDouble(jsonObject, projectStrings.ANIMATION_SPEED_SCALE))
        this.animationFps = AllBinary.valueOf(Double, AllBinary.getDouble(jsonObject, projectStrings.ANIMATION_FPS))
        nothing
end

function newGDContent(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDContent)
    this = GDContent()
    initGDContent(this, jsonObject)
    this
end

