#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.color.BasicColorUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONArray
# java-import org.json.JSONObject

mutable struct GDLayer <: JObject
    name::Any
    isVisible::Bool
    isLightingLayer::Bool
    followBaseLayerCamera::Bool
    ambientLightBasicColor::Any
    cameraList::Any
    effectsList::Any
    GDLayer() = new(nothing, false, false, false, nothing, nothing, nothing)
end


function initFieldsGDLayer(this::GDLayer)
    
    
    
    
    
    this.cameraList = AllBinary.newBasicArrayListD()
    this.effectsList = AllBinary.newBasicArrayListD()
    nothing
end


function initGDLayer(this::GDLayer, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDLayer(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        local name = nothing
        if AllBinary.has(jsonObject, gdProjectStrings.NAME)
            name = AllBinary.getString(jsonObject, gdProjectStrings.NAME)
        else
            name = AllBinary.toHexString(Integer, AllBinary.hashCode(this))
        end
        this.name = name
        local isVisible::Bool = false
        if AllBinary.has(jsonObject, gdProjectStrings.VISIBILITY)
            isVisible = AllBinary.getBoolean(jsonObject, gdProjectStrings.VISIBILITY)
        else
            isVisible = false
        end
        this.isVisible = isVisible
        local isLightingLayer::Bool = false
        if AllBinary.has(jsonObject, gdProjectStrings.VISIBILITY)
            isLightingLayer = AllBinary.getBoolean(jsonObject, gdProjectStrings.IS_LIGHTING_LAYER)
        else
            isLightingLayer = false
        end
        this.isLightingLayer = isLightingLayer
        local followBaseLayerCamera::Bool = false
        if AllBinary.has(jsonObject, gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)
            followBaseLayerCamera = AllBinary.getBoolean(jsonObject, gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)
        else
            followBaseLayerCamera = false
        end
        this.followBaseLayerCamera = followBaseLayerCamera
        local ambientLightBasicColor = nothing
        if AllBinary.has(jsonObject, gdProjectStrings.AMBIENT_LIGHT_COLOR_R)
            ambientLightBasicColor = AllBinary.createInstanceARGB(AllBinary.getInstance(BasicColorFactory), AllBinary.getInstance(BasicColorUtil).ALPHA, AllBinary.getInt(jsonObject, gdProjectStrings.AMBIENT_LIGHT_COLOR_R), AllBinary.getInt(jsonObject, gdProjectStrings.AMBIENT_LIGHT_COLOR_G), AllBinary.getInt(jsonObject, gdProjectStrings.AMBIENT_LIGHT_COLOR_B), this.name)
        else
            ambientLightBasicColor = AllBinary.getInstance(BasicColorFactory).BLACK
        end
        this.ambientLightBasicColor = ambientLightBasicColor
        if AllBinary.has(jsonObject, gdProjectStrings.CAMERAS)
            local camerasJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.CAMERAS)
            local size::Int32 = AllBinary.length(camerasJSONArray)
            local nextJSONObject = nothing
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                nextJSONObject = AllBinary.getJSONObject(camerasJSONArray, index)
                AllBinary.add(this.cameraList, AllBinary.newGDLayer(nextJSONObject))
                finally
                    index += Int32(1)
                end
                end
            end
        end
        nothing
end

function newGDLayer(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDLayer)
    this = GDLayer()
    initGDLayer(this, jsonObject)
    this
end

