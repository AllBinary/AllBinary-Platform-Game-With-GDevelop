#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
# java-import org.allbinary.gdevelop.extensions.builtin.sprite.GDParticleSystemParticleEmitterObject
# java-import org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject
# java-import org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject
# java-import org.json.JSONObject

mutable struct GDObjectFactory <: JObject
    SPRITE_pGDObjectFactory::Any
    TILE_MAP_pGDObjectFactory::Any
    PARTICLE_SYSTEM_PARTICLE_EMITTER_pGDObjectFactory::Any
    GDObjectFactory() = new(nothing, nothing, nothing)
end

const GDObjectFactory_instanceValue = Ref{Any}(nothing)
const GDObjectFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDObjectFactory})
    if !GDObjectFactory_instanceSet[]
        GDObjectFactory_instanceSet[] = true
        GDObjectFactory_instanceValue[] = AllBinary.newGDObjectFactory()
    end
    GDObjectFactory_instanceValue[]
end
function staticSet_instance(::Type{GDObjectFactory}, value)
    GDObjectFactory_instanceSet[] = true
    GDObjectFactory_instanceValue[] = value
end

function initFieldsGDObjectFactory(this::GDObjectFactory)
    this.SPRITE_pGDObjectFactory = "Sprite"
    this.TILE_MAP_pGDObjectFactory = "TileMap::TileMap"
    this.PARTICLE_SYSTEM_PARTICLE_EMITTER_pGDObjectFactory = "ParticleSystem::ParticleEmitter"
    nothing
end

function initGDObjectFactory(this::GDObjectFactory)
    initFieldsGDObjectFactory(this)
end

function newGDObjectFactory()
    this = GDObjectFactory()
    initGDObjectFactory(this)
    this
end


function getInstance(::Type{GDObjectFactory})
        return staticGet_instance(GDObjectFactory)
end


function create(this::GDObjectFactory, jsonObject::jOverloadType(:JSONObject))
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        local type_ = AllBinary.getString(jsonObject, gdProjectStrings.TYPE)
        if jCompareTo(type_, this.SPRITE_pGDObjectFactory) == (0 % Int32)
            return AllBinary.newGDSpriteObject(this.SPRITE_pGDObjectFactory, jsonObject)
        elseif jCompareTo(type_, this.PARTICLE_SYSTEM_PARTICLE_EMITTER_pGDObjectFactory) == (0 % Int32)
            return AllBinary.newGDParticleSystemParticleEmitterObject(this.PARTICLE_SYSTEM_PARTICLE_EMITTER_pGDObjectFactory, jsonObject)
        elseif jCompareTo(type_, this.TILE_MAP_pGDObjectFactory) == (0 % Int32)
            return AllBinary.newGDTileMapObject(this.TILE_MAP_pGDObjectFactory, jsonObject)
        else
            return AllBinary.newGDObject(type_, jsonObject)
        end
end

