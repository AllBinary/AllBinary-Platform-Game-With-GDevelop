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

(ns GDTwodBehavior)

(JR/register 'GDTwodBehavior nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :animationBehavior nil)
  (JR/fdefault this :rotationRemainder 0.0)
  this)

    
(defn jinit_1 [this p_animationBehavior]
  (let [ l_animationBehavior p_animationBehavior]
    nil (jinitfields this)
        (JR/fset this :animationBehavior l_animationBehavior))
  this)

(defn jnew_1 [p_animationBehavior ]
  (let [o (JR/alloc 'GDTwodBehavior)] (jinit_1 o p_animationBehavior) o))

    
(defn jm_process_2 [this p_gdObject p_rotationAnimation]
  (let [ l_gdObject p_gdObject l_rotationAnimation p_rotationAnimation]
        nil))
(JR/signature 'GDTwodBehavior :jm_process_2 "Lorg/allbinary/game/layout/GDObject;Lorg/allbinary/animation/RotationAnimation;" 'jm_process_2)

    
(defn jm_reset_2 [this p_gameLayer p_gdObject]
  (let [ l_gameLayer p_gameLayer l_gdObject p_gdObject]
        (JR/fset this :rotationRemainder 0.0)
        (JR/invoke (JR/fget this :animationBehavior) :jm_set_2 l_gameLayer l_gdObject)))
(JR/signature 'GDTwodBehavior :jm_reset_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layout/GDObject;" 'jm_reset_2)

    
(defn jm_updateRotation_2 [this p_gameLayer p_timeDelta]
  (let [ l_gameLayer p_gameLayer l_timeDelta p_timeDelta l_gdObject (volatile! nil) l_newPortion (volatile! nil) l_angleAdjustment (volatile! nil) l_adjustedAngle2 (volatile! nil)]
        (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
        (vreset! l_newPortion (/ (double (* (JR/fget @l_gdObject :rotationP) (JR/f32 l_timeDelta))) 1000.0))
        (JR/fset this :rotationRemainder (JR/add (JR/fget this :rotationRemainder) @l_newPortion))
        (vreset! l_angleAdjustment (JR/i16 (JR/d2i (JR/fget this :rotationRemainder))))
        (if (not (== @l_angleAdjustment 0))
            (do
            (vreset! l_adjustedAngle2 (unchecked-int (unchecked-add (JR/fget @l_gdObject :angleP) @l_angleAdjustment)))
            (JR/jwhile false false (> @l_adjustedAngle2 359)
                (vreset! l_adjustedAngle2 (unchecked-int (unchecked-subtract @l_adjustedAngle2 360))))
            (JR/jwhile false false (< @l_adjustedAngle2 0)
                (vreset! l_adjustedAngle2 (unchecked-int (unchecked-add @l_adjustedAngle2 360))))
            (JR/invoke @l_gdObject :jm_setAngle_1 (JR/i16 @l_adjustedAngle2))
            (JR/fset @l_gdObject :angleP (JR/i16 @l_adjustedAngle2))
            (JR/invoke (JR/invoke this :jm_getAnimationBehavior_0) :jm_setRotation_2 l_gameLayer @l_angleAdjustment)
            (JR/fset this :rotationRemainder (- (JR/fget this :rotationRemainder) (JR/f32 @l_angleAdjustment))))
            (do
            nil))))
(JR/signature 'GDTwodBehavior :jm_updateRotation_2 "Lorg/allbinary/game/layer/GDGameLayer;J" 'jm_updateRotation_2)

    
(defn jm_getAnimationBehavior_0 [this]
  (let []
        (JR/fget this :animationBehavior)))



