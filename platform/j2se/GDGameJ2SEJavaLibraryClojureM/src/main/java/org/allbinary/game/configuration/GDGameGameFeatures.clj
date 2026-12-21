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
;; package org.allbinary.game.configuration

(ns GDGameGameFeatures)

(JR/register 'GDGameGameFeatures nil '[InitInterface])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :GRAPHICS_OPTIONS nil)
    (JR/fset this :GRAPHICS_OPTIONS "Graphics Options")
  this)

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDGameGameFeatures)] (jinit_0 o) o))

    
(defn jm_init_0 [this]
  (let [ l_sensorFeatureFactory (volatile! nil) l_gameFeatureFactory (volatile! nil) l_gameConfigurationSingleton (volatile! nil) l_gameConfigurationCentral (volatile! nil) l_multipleList (volatile! nil)]
        (vreset! l_sensorFeatureFactory (JR/scall 'SensorFeatureFactory :jm_getInstance_0))
        (vreset! l_gameFeatureFactory (JR/scall 'GameFeatureFactory :jm_getInstance_0))
        (vreset! l_gameConfigurationSingleton (JR/scall 'GameConfigurationSingleton :jm_getInstance_0))
        (vreset! l_gameConfigurationCentral (JR/scall 'GameConfigurationCentral :jm_getInstance_0))
        (JR/invoke @l_gameConfigurationSingleton :jm_add_1 (JR/fget @l_gameConfigurationCentral :VIBRATION))
        (JR/invoke @l_gameConfigurationSingleton :jm_add_1 (JR/fget @l_gameConfigurationCentral :ORIENTATION))
        (JR/invoke @l_gameConfigurationSingleton :jm_add_1 (JR/fget @l_gameConfigurationCentral :SPEED))
        (vreset! l_multipleList (BasicArrayListD/jnew_0))
        (JR/invoke @l_multipleList :jm_add_1 (JR/fget @l_gameFeatureFactory :SOUND))
        (JR/invoke @l_multipleList :jm_add_1 (JR/fget @l_gameFeatureFactory :SCREEN_SHAKE))
        (JR/invoke (JR/scall 'GameFeatureChoiceGroups :jm_getMultipleInstance_0) :jm_add_2 (JR/fget this :GRAPHICS_OPTIONS) @l_multipleList)))



