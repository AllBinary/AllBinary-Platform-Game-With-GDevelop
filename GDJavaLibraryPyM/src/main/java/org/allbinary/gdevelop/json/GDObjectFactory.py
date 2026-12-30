# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDObjectFactory:
    instance: GDObjectFactory = None

    def _init_fields(self) -> None:
        self.SPRITE: str = "Sprite"
        self.TILE_MAP: str = "TileMap::TileMap"
        self.PARTICLE_SYSTEM_PARTICLE_EMITTER: str = "ParticleSystem::ParticleEmitter"

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> GDObjectFactory:
        return GDObjectFactory.instance
    

    def create(self, jsonObject: JSONObject) -> GDObject:
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.allbinary.gdevelop.json.GDObject import GDObject
        from org.allbinary.gdevelop.extensions.builtin.sprite.GDParticleSystemParticleEmitterObject import GDParticleSystemParticleEmitterObject
        from org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject import GDSpriteObject
        from org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject import GDTileMapObject
        from org.json.JSONObject import JSONObject
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        type_: str = jsonObject.getString(gdProjectStrings.TYPE)
        if java_compare_to(type_, self.SPRITE) == 0:
            return GDSpriteObject(self.SPRITE, jsonObject)
        elif java_compare_to(type_, self.PARTICLE_SYSTEM_PARTICLE_EMITTER) == 0:
            return GDParticleSystemParticleEmitterObject(self.PARTICLE_SYSTEM_PARTICLE_EMITTER, jsonObject)
        elif java_compare_to(type_, self.TILE_MAP) == 0:
            return GDTileMapObject(self.TILE_MAP, jsonObject)
        else:
            return GDObject(type_, jsonObject)
# from org.allbinary.gdevelop.extensions.builtin.sprite.GDParticleSystemParticleEmitterObject import GDParticleSystemParticleEmitterObject
# from org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject import GDSpriteObject
# from org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject import GDTileMapObject
# from org.json.JSONObject import JSONObject


def _GDObjectFactory_instance() -> object:
    return GDObjectFactory()

lazy_static(GDObjectFactory, "instance", _GDObjectFactory_instance)

