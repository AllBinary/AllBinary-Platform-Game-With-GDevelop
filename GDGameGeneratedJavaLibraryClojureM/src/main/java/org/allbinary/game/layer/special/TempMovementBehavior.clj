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

(ns TempMovementBehavior)

(JR/register 'TempMovementBehavior nil '[])

(def jsv_NULL_TEMP_MOVEMENT_BEHAVIOR (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_NULL_TEMP_MOVEMENT_BEHAVIOR [] (JR/ensure-init jclinit-state jclinit) @jsv_NULL_TEMP_MOVEMENT_BEHAVIOR)
(defn jstatic_set_NULL_TEMP_MOVEMENT_BEHAVIOR [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NULL_TEMP_MOVEMENT_BEHAVIOR v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_NULL_TEMP_MOVEMENT_BEHAVIOR (TempMovementBehavior/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'TempMovementBehavior)] (jinit_0 o) o))



