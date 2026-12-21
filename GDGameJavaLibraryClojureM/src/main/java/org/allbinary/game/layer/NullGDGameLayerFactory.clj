;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(ns NullGDGameLayerFactory)

(JR/register 'NullGDGameLayerFactory 'GDGameLayerFactory '[])

(def jsv_NULL_GD_GAME_LAYER_FACTORY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_NULL_GD_GAME_LAYER_FACTORY [] (JR/ensure-init jclinit-state jclinit) @jsv_NULL_GD_GAME_LAYER_FACTORY)
(defn jstatic_set_NULL_GD_GAME_LAYER_FACTORY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NULL_GD_GAME_LAYER_FACTORY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_NULL_GD_GAME_LAYER_FACTORY (NullGDGameLayerFactory/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jinit_0 [this]
  (let []
        (GDGameLayerFactory/jinit_10 this (JR/invoke (JR/scall 'BasicArrayListUtil :jm_getInstance_0) :jm_getImmutableInstance_0) (JR/invoke (JR/scall 'BasicArrayListUtil :jm_getInstance_0) :jm_getImmutableInstance_0) (JR/fget (JR/scall 'GroupFactory :jm_getInstance_0) :NULL_GROUP_ARRAY) (JR/invoke (JR/scall 'BasicArrayListUtil :jm_getInstance_0) :jm_getImmutableInstance_0) (JR/afrom "Object" 1 [(JR/scall 'NullRotationAnimationFactory :jm_getFactoryInstance_0)]) (JR/afrom "Object" 1 [(JR/scall 'NullRotationAnimationFactory :jm_getFactoryInstance_0)]) (JR/sget 'RectangleFactory "SINGLETON") (JR/sget 'RectangleFactory "ARRAY_OF_ARRAYS") (JR/scall 'GDRotationBehaviorFactory :jm_getInstance_0) false) (jinitfields this))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'NullGDGameLayerFactory)] (jinit_0 o) o))

    
(defn jm_create_1 [this p_gdObject]
  (let [ l_gdObject p_gdObject]
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))
(JR/signature 'NullGDGameLayerFactory :jm_create_1 "Lorg/allbinary/game/layout/GDObject;" 'jm_create_1)



