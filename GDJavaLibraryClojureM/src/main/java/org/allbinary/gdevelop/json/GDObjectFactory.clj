;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(ns GDObjectFactory)

(JR/register 'GDObjectFactory nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDObjectFactory/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :SPRITE nil)
  (JR/fdefault this :TILE_MAP nil)
  (JR/fdefault this :PARTICLE_SYSTEM_PARTICLE_EMITTER nil)
    (JR/fset this :SPRITE "Sprite")
    (JR/fset this :TILE_MAP "TileMap::TileMap")
    (JR/fset this :PARTICLE_SYSTEM_PARTICLE_EMITTER "ParticleSystem::ParticleEmitter")
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDObjectFactory)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDObjectFactory/jstatic_instance)))

    
(defn jm_create_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil) l_type (volatile! nil)]
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (vreset! l_type (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :TYPE)))
        (if (JR/eq (JR/invoke @l_type :jm_compareTo_1 (JR/fget this :SPRITE)) 0)
            (do
            (GDSpriteObject/jnew_2 (JR/fget this :SPRITE) l_jsonObject))
            (if (JR/eq (JR/invoke @l_type :jm_compareTo_1 (JR/fget this :PARTICLE_SYSTEM_PARTICLE_EMITTER)) 0)
            (do
            (GDParticleSystemParticleEmitterObject/jnew_2 (JR/fget this :PARTICLE_SYSTEM_PARTICLE_EMITTER) l_jsonObject))
            (if (JR/eq (JR/invoke @l_type :jm_compareTo_1 (JR/fget this :TILE_MAP)) 0)
            (do
            (GDTileMapObject/jnew_2 (JR/fget this :TILE_MAP) l_jsonObject))
            (do
            (GDObject/jnew_2 @l_type l_jsonObject)))))))
(JR/signature 'GDObjectFactory :jm_create_1 "Lorg/json/JSONObject;" 'jm_create_1)



