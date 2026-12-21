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

(ns ResetRotationAnimationBehavior)

(JR/register 'ResetRotationAnimationBehavior 'ResetAnimationBehavior '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (ResetRotationAnimationBehavior/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :frameUtil nil)
    (JR/fset this :frameUtil (JR/scall 'FrameUtil :jm_getInstance_0))
  this)

(defn jinit_0 [this]
  (ResetAnimationBehavior/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'ResetRotationAnimationBehavior)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (ResetRotationAnimationBehavior/jstatic_instance)))

    
(defn jm_resetAnimation_2 [this p_indexedAnimationInterfaceArray p_animationIndex]
  (let [ l_indexedAnimationInterfaceArray p_indexedAnimationInterfaceArray l_animationIndex p_animationIndex]
        (JR/invoke (JR/aget* l_indexedAnimationInterfaceArray l_animationIndex) :jm_setFrame_1 (JR/invoke (JR/fget this :frameUtil) :jm_getFrameForAngle_2 (JR/i16 0) 1))))
(JR/signature 'ResetRotationAnimationBehavior :jm_resetAnimation_2 "[Lorg/allbinary/animation/IndexedAnimation;I" 'jm_resetAnimation_2)



