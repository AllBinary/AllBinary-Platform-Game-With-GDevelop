# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDParticleSystemParticleEmitterObject/jnew_2 [& args] (JR/call jfile "../../../../org/allbinary/gdevelop/extensions/builtin/sprite/GDParticleSystemParticleEmitterObject" "jnew_2" args))
(defn- GDSpriteObject/jnew_2 [& args] (JR/call jfile "../../../../org/allbinary/gdevelop/extensions/builtin/sprite/GDSpriteObject" "jnew_2" args))
(defn- GDTileMapObject/jnew_2 [& args] (JR/call jfile "../../../../org/allbinary/gdevelop/extensions/builtin/sprite/GDTileMapObject" "jnew_2" args))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "./GDProjectStrings" "jm_getInstance" args))
(defn- GDObject/jnew_2 [& args] (JR/call jfile "./GDObject" "jnew_2" args))

# Java class GDObjectFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_create nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDObjectFactory" :jname "org.allbinary.gdevelop.json.GDObjectFactory" :f_SPRITE nil :f_TILE_MAP nil :f_PARTICLE_SYSTEM_PARTICLE_EMITTER nil} jproto))
    (put this :f_SPRITE "Sprite")
    (put this :f_TILE_MAP "TileMap::TileMap")
    (put this :f_PARTICLE_SYSTEM_PARTICLE_EMITTER "ParticleSystem::ParticleEmitter")
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_create (fn jm_create [this _jsonObject]
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (var _type (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_TYPE)))
        (if (= (JR/compareTo _type (this :f_SPRITE)) 0)
            (do
            (break (GDSpriteObject/jnew_2 (this :f_SPRITE) _jsonObject)))
            (if (= (JR/compareTo _type (this :f_PARTICLE_SYSTEM_PARTICLE_EMITTER)) 0)
            (do
            (break (GDParticleSystemParticleEmitterObject/jnew_2 (this :f_PARTICLE_SYSTEM_PARTICLE_EMITTER) _jsonObject)))
            (if (= (JR/compareTo _type (this :f_TILE_MAP)) 0)
            (do
            (break (GDTileMapObject/jnew_2 (this :f_TILE_MAP) _jsonObject)))
            (do
            (break (GDObject/jnew_2 _type _jsonObject))))))))

(set jproto @{:java-type "GDObjectFactory" :java-interfaces [] :jm_create jm_create :types_jm_create_1 ["Any" "JSONObject" ]  :jm_create_1 jm_create})


