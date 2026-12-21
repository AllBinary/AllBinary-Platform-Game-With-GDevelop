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
;; package org.allbinary.game.gd.input

(ns GDGameGameInputMappingFactory)

(JR/register 'GDGameGameInputMappingFactory nil '[])

(def jsv_SINGLETON (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_SINGLETON [] (JR/ensure-init jclinit-state jclinit) @jsv_SINGLETON)
(defn jstatic_set_SINGLETON [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_SINGLETON v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_SINGLETON (GDGameGameInputMappingFactory/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :gameInputMappingArray nil)
    (JR/fset this :gameInputMappingArray (JR/anew "Object" 1 7))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDGameGameInputMappingFactory/jstatic_SINGLETON)))

    
(defn jinit_0 [this]
  (let [ l_gameKeyFactory (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_gameKeyFactory (JR/scall 'GameKeyFactory :jm_getInstance_0))
        (JR/aset* (JR/fget this :gameInputMappingArray) 0 (GameInputMapping/jnew_2 "Fire" (JR/fget @l_gameKeyFactory :KEY_NUM1)))
        (JR/aset* (JR/fget this :gameInputMappingArray) 1 (GameInputMapping/jnew_2 "Up" (JR/fget @l_gameKeyFactory :UP)))
        (JR/aset* (JR/fget this :gameInputMappingArray) 2 (GameInputMapping/jnew_2 "Left" (JR/fget @l_gameKeyFactory :LEFT)))
        (JR/aset* (JR/fget this :gameInputMappingArray) 3 (GameInputMapping/jnew_2 "Right" (JR/fget @l_gameKeyFactory :RIGHT)))
        (JR/aset* (JR/fget this :gameInputMappingArray) 4 (GameInputMapping/jnew_2 "Down" (JR/fget @l_gameKeyFactory :DOWN)))
        (JR/aset* (JR/fget this :gameInputMappingArray) 5 (GameInputMapping/jnew_2 "Zoom Out" (JR/fget @l_gameKeyFactory :KEY_NUM3)))
        (JR/aset* (JR/fget this :gameInputMappingArray) 6 (GameInputMapping/jnew_2 "Zoom In" (JR/fget @l_gameKeyFactory :KEY_NUM0))))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDGameGameInputMappingFactory)] (jinit_0 o) o))

    
(defn jm_get_0 [this]
  (let []
        (JR/fget this :gameInputMappingArray)))



