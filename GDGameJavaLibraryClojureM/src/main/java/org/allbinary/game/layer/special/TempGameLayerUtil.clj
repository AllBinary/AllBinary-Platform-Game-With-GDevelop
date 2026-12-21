;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.game.layer.special

(ns TempGameLayerUtil)

(JR/register 'TempGameLayerUtil nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (TempGameLayerUtil/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :gameLayerArray nil)
    (JR/fset this :gameLayerArray (JR/anew "Object" 1 5))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'TempGameLayerUtil)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (TempGameLayerUtil/jstatic_instance)))

    
(defn jm_clear_0 [this]
  (let [ l_index (volatile! nil)]
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index 5) (do (JR/vinc l_index 1 :int false))
            (JR/aset* (JR/fget this :gameLayerArray) @l_index nil)))))

    
(defn jm_clear2_0 [this]
  (let []
        (JR/invoke this :jm_clear_0)))



