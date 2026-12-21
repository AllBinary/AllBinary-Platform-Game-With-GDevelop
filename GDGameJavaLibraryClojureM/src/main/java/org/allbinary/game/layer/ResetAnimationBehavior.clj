;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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

(ns ResetAnimationBehavior)

(JR/register 'ResetAnimationBehavior nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (ResetAnimationBehavior/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'ResetAnimationBehavior)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (ResetAnimationBehavior/jstatic_instance)))

    
(defn jm_resetAnimation_2 [this p_indexedAnimationInterfaceArray p_animationIndex]
  (let [ l_indexedAnimationInterfaceArray p_indexedAnimationInterfaceArray l_animationIndex p_animationIndex]
        (JR/invoke (JR/aget* l_indexedAnimationInterfaceArray l_animationIndex) :jm_setFrame_1 0)))
(JR/signature 'ResetAnimationBehavior :jm_resetAnimation_2 "[Lorg/allbinary/animation/IndexedAnimation;I" 'jm_resetAnimation_2)



