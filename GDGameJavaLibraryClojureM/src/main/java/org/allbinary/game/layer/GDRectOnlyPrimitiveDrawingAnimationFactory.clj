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
;; package org.allbinary.game.layer

(ns GDRectOnlyPrimitiveDrawingAnimationFactory)

(JR/register 'GDRectOnlyPrimitiveDrawingAnimationFactory nil '[AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDRectOnlyPrimitiveDrawingAnimationFactory)] (jinit_0 o) o))

    
(defn jm_getInstance_1 [this p_instanceId]
  (let [ l_instanceId p_instanceId]
        (GDRectOnlyPrimitiveDrawing/jnew_0)))
(JR/signature 'GDRectOnlyPrimitiveDrawingAnimationFactory :jm_getInstance_1 "I" 'jm_getInstance_1)

    
(defn jm_getInstanceAnimation_1 [this p_animationInterface]
  (let [ l_animationInterface p_animationInterface]
        (GDRectOnlyPrimitiveDrawing/jnew_0)))
(JR/signature 'GDRectOnlyPrimitiveDrawingAnimationFactory :jm_getInstanceAnimation_1 "Lorg/allbinary/animation/Animation;" 'jm_getInstanceAnimation_1)

    
(defn jm_setInitialScale_1 [this p_scaleProperties]
  (let [ l_scaleProperties p_scaleProperties]
        nil))
(JR/signature 'GDRectOnlyPrimitiveDrawingAnimationFactory :jm_setInitialScale_1 "Lorg/allbinary/media/ScaleProperties;" 'jm_setInitialScale_1)



