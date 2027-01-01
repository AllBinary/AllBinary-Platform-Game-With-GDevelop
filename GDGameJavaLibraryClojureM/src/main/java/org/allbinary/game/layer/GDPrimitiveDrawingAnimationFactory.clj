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

(ns GDPrimitiveDrawingAnimationFactory)

(JR/register 'GDPrimitiveDrawingAnimationFactory nil '[AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :clearBetweenFrames false)
  (JR/fdefault this :absolute false)
  (JR/fdefault this :filled false)
  (JR/fdefault this :outlineSize 0)
  (JR/fdefault this :outlineColor 0)
  (JR/fdefault this :fillColor 0)
  this)

    
(defn jinit_0 [this]
  (let []
        (jinit_5 this false true 1 0 (unchecked-int 0xffffff)))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDPrimitiveDrawingAnimationFactory)] (jinit_0 o) o))

    
(defn jinit_5 [this p_absolute p_filled p_outlineSize p_outlineColor p_fillColor]
  (let [ l_absolute p_absolute l_filled p_filled l_outlineSize p_outlineSize l_outlineColor p_outlineColor l_fillColor p_fillColor]
        (jinit_6 this l_absolute l_filled l_outlineSize l_outlineColor l_fillColor true))
  this)

(defn jnew_5 [p_absolute p_filled p_outlineSize p_outlineColor p_fillColor ]
  (let [o (JR/alloc 'GDPrimitiveDrawingAnimationFactory)] (jinit_5 o p_absolute p_filled p_outlineSize p_outlineColor p_fillColor) o))

    
(defn jinit_6 [this p_absolute p_filled p_outlineSize p_outlineColor p_fillColor p_clearBetweenFrames]
  (let [ l_absolute p_absolute l_filled p_filled l_outlineSize p_outlineSize l_outlineColor p_outlineColor l_fillColor p_fillColor l_clearBetweenFrames p_clearBetweenFrames]
    nil (jinitfields this)
        (JR/fset this :clearBetweenFrames l_clearBetweenFrames)
        (JR/fset this :absolute l_absolute)
        (JR/fset this :filled l_filled)
        (JR/fset this :outlineSize (max 0 l_outlineSize))
        (JR/fset this :outlineColor l_outlineColor)
        (JR/fset this :fillColor l_fillColor))
  this)

(defn jnew_6 [p_absolute p_filled p_outlineSize p_outlineColor p_fillColor p_clearBetweenFrames ]
  (let [o (JR/alloc 'GDPrimitiveDrawingAnimationFactory)] (jinit_6 o p_absolute p_filled p_outlineSize p_outlineColor p_fillColor p_clearBetweenFrames) o))

    
(defn jm_drawing_0 [this]
  (let [ l_drawing (volatile! nil)]
        (vreset! l_drawing (GDPrimitiveDrawing/jnew_0))
        (JR/fset @l_drawing :clearBetweenFrames (JR/fget this :clearBetweenFrames))
        (JR/fset @l_drawing :absolute (JR/fget this :absolute))
        (JR/fset @l_drawing :filled (JR/fget this :filled))
        (JR/fset @l_drawing :outlineSize (JR/fget this :outlineSize))
        (JR/invoke @l_drawing :jm_color_2 false (JR/fget this :outlineColor))
        (JR/invoke @l_drawing :jm_color_2 true (JR/fget this :fillColor))
        @l_drawing))

    
(defn jm_getInstance_1 [this p_instanceId]
  (let [ l_instanceId p_instanceId]
        (GDPrimitiveDrawingAnimationFactory/jm_drawing_0 this)))
(JR/signature 'GDPrimitiveDrawingAnimationFactory :jm_getInstance_1 "I" 'jm_getInstance_1)

    
(defn jm_getInstanceAnimation_1 [this p_animationInterface]
  (let [ l_animationInterface p_animationInterface]
        (GDPrimitiveDrawingAnimationFactory/jm_drawing_0 this)))
(JR/signature 'GDPrimitiveDrawingAnimationFactory :jm_getInstanceAnimation_1 "Lorg/allbinary/animation/Animation;" 'jm_getInstanceAnimation_1)

    
(defn jm_setInitialScale_1 [this p_scaleProperties]
  (let [ l_scaleProperties p_scaleProperties]
        nil))
(JR/signature 'GDPrimitiveDrawingAnimationFactory :jm_setInitialScale_1 "Lorg/allbinary/media/ScaleProperties;" 'jm_setInitialScale_1)



