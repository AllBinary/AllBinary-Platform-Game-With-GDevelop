/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

import "../../../../allbinary_java" for JObject, JException, JR

class GDObjectFactory is JObject {
  javaClassName { "org.allbinary.gdevelop.json.GDObjectFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDObjectFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  SPRITE { _SPRITE }
  SPRITE=(value) { _SPRITE = value }
  TILE_MAP { _TILE_MAP }
  TILE_MAP=(value) { _TILE_MAP = value }
  PARTICLE_SYSTEM_PARTICLE_EMITTER { _PARTICLE_SYSTEM_PARTICLE_EMITTER }
  PARTICLE_SYSTEM_PARTICLE_EMITTER=(value) { _PARTICLE_SYSTEM_PARTICLE_EMITTER = value }

  initZeroes_GDObjectFactory() {
    _SPRITE = null
    _TILE_MAP = null
    _PARTICLE_SYSTEM_PARTICLE_EMITTER = null
  }
  initFields_GDObjectFactory() {
        _SPRITE = "Sprite"
        _TILE_MAP = "TileMap::TileMap"
        _PARTICLE_SYSTEM_PARTICLE_EMITTER = "ParticleSystem::ParticleEmitter"
  }

  construct new() {
    initZeroes_GDObjectFactory()
    super()
    initFields_GDObjectFactory()
  }
    

    static getInstance() {
        return GDObjectFactory.instance
    }
    

    create(jsonObject) {
        var gdProjectStrings = GDProjectStrings.getInstance()
        var type = jsonObject.getString(gdProjectStrings.TYPE)
        if ((JR.compareTo(type, _SPRITE) == 0)) {
            return GDSpriteObject.new(_SPRITE, jsonObject)
        } else if ((JR.compareTo(type, _PARTICLE_SYSTEM_PARTICLE_EMITTER) == 0)) {
            return GDParticleSystemParticleEmitterObject.new(_PARTICLE_SYSTEM_PARTICLE_EMITTER, jsonObject)
        } else if ((JR.compareTo(type, _TILE_MAP) == 0)) {
            return GDTileMapObject.new(_TILE_MAP, jsonObject)
        } else {
            return GDObject.new(type, jsonObject)
        }
    }
}

import "../../../../org/allbinary/gdevelop/extensions/builtin/sprite/GDParticleSystemParticleEmitterObject" for GDParticleSystemParticleEmitterObject
import "../../../../org/allbinary/gdevelop/extensions/builtin/sprite/GDSpriteObject" for GDSpriteObject
import "../../../../org/allbinary/gdevelop/extensions/builtin/sprite/GDTileMapObject" for GDTileMapObject
import "./GDProjectStrings" for GDProjectStrings
import "./GDObject" for GDObject

