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

(ns GDThreedBehavior)

(JR/register 'GDThreedBehavior 'GDTwodBehavior '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :rotationAnimationInterfaceArray nil)
  (JR/fdefault this :rotationRemainderZ 0.0)
  this)

    
(defn jinit_2 [this p_animationBehavior p_rotationAnimationInterfaceArray]
  (let [ l_animationBehavior p_animationBehavior l_rotationAnimationInterfaceArray p_rotationAnimationInterfaceArray]
        (GDTwodBehavior/jinit_1 this l_animationBehavior) (jinitfields this)
        (JR/fset this :rotationAnimationInterfaceArray l_rotationAnimationInterfaceArray))
  this)

(defn jnew_2 [p_animationBehavior p_rotationAnimationInterfaceArray ]
  (let [o (JR/alloc 'GDThreedBehavior)] (jinit_2 o p_animationBehavior p_rotationAnimationInterfaceArray) o))

    
(defn jm_reset_2 [this p_gameLayer p_gdObject]
  (let [ l_gameLayer p_gameLayer l_gdObject p_gdObject]
        (JR/invoke-super 'GDTwodBehavior this :jm_reset_2 l_gameLayer l_gdObject)
        (JR/fset this :rotationRemainderZ 0.0)))
(JR/signature 'GDThreedBehavior :jm_reset_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layout/GDObject;" 'jm_reset_2)

    
(defn jm_updateRotation_2 [this p_gameLayer p_timeDelta]
  (let [ l_gameLayer p_gameLayer l_timeDelta p_timeDelta l_gdObject (volatile! nil) l_newPortion (volatile! nil) l_angleAdjustment (volatile! nil)]
        (JR/invoke-super 'GDTwodBehavior this :jm_updateRotation_2 l_gameLayer l_timeDelta)
        (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
        (vreset! l_newPortion (/ (double (* (JR/fget @l_gdObject :rotationZP) (JR/f32 l_timeDelta))) 1000.0))
        (JR/fset this :rotationRemainderZ (JR/add (JR/fget this :rotationRemainderZ) @l_newPortion))
        (vreset! l_angleAdjustment (JR/i16 (JR/d2i (JR/fget this :rotationRemainderZ))))
        (if (not (== @l_angleAdjustment 0))
            (do
            (JR/fset @l_gdObject :angleP (JR/i16 (unchecked-int (unchecked-add (JR/fget @l_gdObject :angleP) @l_angleAdjustment))))
            (JR/invoke this :jm_setRotationZ_2 @l_gdObject @l_angleAdjustment)
            (JR/fset this :rotationRemainderZ (- (JR/fget this :rotationRemainderZ) (JR/f32 @l_angleAdjustment))))
            (do
            nil))))
(JR/signature 'GDThreedBehavior :jm_updateRotation_2 "Lorg/allbinary/game/layer/GDGameLayer;J" 'jm_updateRotation_2)

    
(defn jm_setRotationZ_2 [this p_gdObject p_angleAdjustment]
  (let [ l_gdObject p_gdObject l_angleAdjustment p_angleAdjustment l_rotationAnimation (volatile! nil) l_value (volatile! nil)]
        (vreset! l_rotationAnimation (JR/aget* (JR/fget this :rotationAnimationInterfaceArray) (JR/fget l_gdObject :animation)))
        (if (> l_angleAdjustment 0)
            (do
            (vreset! l_value l_angleAdjustment)
            (JR/jwhile false false (> @l_value 0)
                (JR/invoke @l_rotationAnimation :jm_nextRotationZ_0)
                (JR/vinc l_value -1 :short false)))
            (do
            (vreset! l_value l_angleAdjustment)
            (JR/jwhile false false (< @l_value 0)
                (JR/invoke @l_rotationAnimation :jm_previousRotationZ_0)
                (JR/vinc l_value 1 :short false))))))
(JR/signature 'GDThreedBehavior :jm_setRotationZ_2 "Lorg/allbinary/game/layout/GDObject;S" 'jm_setRotationZ_2)



