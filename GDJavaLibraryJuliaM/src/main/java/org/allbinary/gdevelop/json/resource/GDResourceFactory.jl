#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.json.JSONObject

mutable struct GDResourceFactory <: JObject
    logUtil::Any
    KIND::Any
    IMAGE::Any
    AUDIO::Any
    ATLAS::Any
    SPINE::Any
    MODEL_3D::Any
    FONT::Any
    VIDEO::Any
    JSON::Any
    BITMAP_FONT::Any
    TILE_MAP::Any
    TILE_SET::Any
    GDResourceFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const GDResourceFactory_instanceValue = Ref{Any}(nothing)
const GDResourceFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDResourceFactory})
    initializeJavaClass(GDResourceFactory)
    if !GDResourceFactory_instanceSet[]
        GDResourceFactory_instanceSet[] = true
        GDResourceFactory_instanceValue[] = AllBinary.newGDResourceFactory()
    end
    GDResourceFactory_instanceValue[]
end
function staticSet_instance(::Type{GDResourceFactory}, value)
    initializeJavaClass(GDResourceFactory)
    GDResourceFactory_instanceSet[] = true
    GDResourceFactory_instanceValue[] = value
end
const GDResourceFactory_javaInit = JClassInit()
function initializeJavaClass(::Type{GDResourceFactory})
    GDResourceFactory_javaInit.state[] == 2 && return nothing
    jInitialize!(GDResourceFactory_javaInit, GDResourceFactory) do
        GDResourceFactory_instanceValue[] = nothing
        GDResourceFactory_instanceSet[] = true
        GDResourceFactory_instanceValue[] = AllBinary.newGDResourceFactory()
    end
    nothing
end


function initFieldsGDResourceFactory(this::GDResourceFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.KIND = "kind"
    this.IMAGE = "image"
    this.AUDIO = "audio"
    this.ATLAS = "atlas"
    this.SPINE = "spine"
    this.MODEL_3D = "model3D"
    this.FONT = "font"
    this.VIDEO = "video"
    this.JSON = "json"
    this.BITMAP_FONT = "bitmapFont"
    this.TILE_MAP = "tilemap"
    this.TILE_SET = "tileset"
    nothing
end

function initGDResourceFactory(this::GDResourceFactory)
    initFieldsGDResourceFactory(this)
end

function newGDResourceFactory()
    initializeJavaClass(GDResourceFactory)
    this = GDResourceFactory()
    initGDResourceFactory(this)
    this
end


function getInstance(::Type{GDResourceFactory})
        initializeJavaClass(GDResourceFactory)
        return staticGet_instance(GDResourceFactory)
end


function get(this::GDResourceFactory, kind)
        if (this.ATLAS == kind)
            return this.ATLAS
        end
        if (this.SPINE == kind)
            return this.SPINE
        end
        if (this.MODEL_3D == kind)
            return this.MODEL_3D
        end
        if jCompareTo(kind, this.IMAGE) == (0 % Int32)
            return this.IMAGE
        elseif jCompareTo(kind, this.AUDIO) == (0 % Int32)
            return this.AUDIO
        elseif jCompareTo(kind, this.FONT) == (0 % Int32)
            return this.FONT
        elseif jCompareTo(kind, this.VIDEO) == (0 % Int32)
            return this.VIDEO
        elseif jCompareTo(kind, this.JSON) == (0 % Int32)
            return this.JSON
        elseif jCompareTo(kind, this.TILE_MAP) == (0 % Int32)
            return this.TILE_MAP
        elseif jCompareTo(kind, this.TILE_SET) == (0 % Int32)
            return this.TILE_SET
        elseif jCompareTo(kind, this.BITMAP_FONT) == (0 % Int32)
            return this.BITMAP_FONT
        else
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.putF(this.logUtil, kind, this, commonStrings.CONSTRUCTOR)
            throw(jNewException("RuntimeException", kind))
        end
end


function create(this::GDResourceFactory, jsonObject::jOverloadType(:JSONObject))
        local kind = AllBinary.get(this, AllBinary.getString(jsonObject, this.KIND))
        if kind == this.ATLAS || kind == this.SPINE || kind == this.MODEL_3D
            return AllBinary.newGDResource(kind, jsonObject)
        end
        if kind == this.IMAGE
            return AllBinary.newGDImageResource(kind, jsonObject)
        elseif kind == this.AUDIO
            return AllBinary.newGDAudioResource(kind, jsonObject)
        elseif kind == this.FONT
            return AllBinary.newGDFontResource(kind, jsonObject)
        elseif kind == this.VIDEO
            return AllBinary.newGDVideoResource(kind, jsonObject)
        elseif kind == this.JSON
            return AllBinary.newGDJsonResource(kind, jsonObject)
        elseif kind == this.TILE_MAP
            return AllBinary.newGDJsonResource(kind, jsonObject)
        elseif kind == this.TILE_SET
            return AllBinary.newGDJsonResource(kind, jsonObject)
        elseif kind == this.BITMAP_FONT
            return AllBinary.newGDBitmapFontResource(kind, jsonObject)
        else
            throw(jNewException("RuntimeException", kind))
        end
end

