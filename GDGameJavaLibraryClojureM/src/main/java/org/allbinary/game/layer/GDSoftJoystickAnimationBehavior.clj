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

(ns GDSoftJoystickAnimationBehavior)

(JR/register 'GDSoftJoystickAnimationBehavior 'GDAnimationBehaviorBase '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :touchMotionGestureFactory nil)
  (JR/fdefault this :initialX 0)
  (JR/fdefault this :initialY 0)
    (JR/fset this :touchMotionGestureFactory (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0))
  this)

(defn jinit_0 [this]
  (GDAnimationBehaviorBase/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDSoftJoystickAnimationBehavior)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_gdObject p_animationInterfaceFactoryInterfaceArray]
  (let [ l_gdObject p_gdObject l_animationInterfaceFactoryInterfaceArray p_animationInterfaceFactoryInterfaceArray l_indexedAnimationArray (volatile! nil) l_simultaneousCompoundIndexedAnimation (volatile! nil) l_animation (volatile! nil)]
        (vreset! l_indexedAnimationArray (JR/invoke-super 'GDAnimationBehaviorBase this :jm_init_2 l_gdObject l_animationInterfaceFactoryInterfaceArray))
        (vreset! l_simultaneousCompoundIndexedAnimation (JR/aget* @l_indexedAnimationArray 0))
        (vreset! l_animation (JR/aget* (JR/invoke @l_simultaneousCompoundIndexedAnimation :jm_getAnimationInterfaceArray_0) 1))
        (if (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_isFingerControls_0)
            (do
            (JR/invoke @l_animation :jm_setDx_1 (JR/ishr (JR/fget l_gdObject :width) 2))
            (JR/invoke @l_animation :jm_setDy_1 (JR/ishr (JR/fget l_gdObject :height) 2))))
        (JR/fset this :initialX (JR/invoke @l_animation :jm_getDx_0))
        (JR/fset this :initialY (JR/invoke @l_animation :jm_getDy_0))
        @l_indexedAnimationArray))
(JR/signature 'GDSoftJoystickAnimationBehavior :jm_init_2 "Lorg/allbinary/game/layout/GDObject;[Lorg/allbinary/animation/AnimationInterfaceFactoryInterface;" 'jm_init_2)

    
(defn jm_set_2 [this p_gameLayer p_gdObject]
  (let [ l_gameLayer p_gameLayer l_gdObject p_gdObject l_simultaneousCompoundIndexedAnimation (volatile! nil) l_animation (volatile! nil) l_softJoystickInterface (volatile! nil) l_point (volatile! nil)]
        (vreset! l_simultaneousCompoundIndexedAnimation (JR/aget* (JR/invoke l_gameLayer :jm_getIndexedAnimationInterfaceArray_0) 0))
        (vreset! l_animation (JR/aget* (JR/invoke @l_simultaneousCompoundIndexedAnimation :jm_getAnimationInterfaceArray_0) 1))
        (vreset! l_softJoystickInterface l_gdObject)
        (vreset! l_point (JR/invoke @l_softJoystickInterface :jm_getPoint_0))
        (if (JR/eq @l_point (JR/fget (JR/scall 'PointFactory :jm_getInstance_0) :ZERO_ZERO))
            (do
            (JR/invoke @l_animation :jm_setDx_1 (JR/fget this :initialX))
            (JR/invoke @l_animation :jm_setDy_1 (JR/fget this :initialY)))
            (do
            (JR/invoke @l_animation :jm_setDx_1 (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract (JR/invoke @l_point :jm_getX_0) (JR/invoke l_gameLayer :jm_getXP_0))) (JR/ishr (JR/invoke l_gameLayer :jm_getWidth_0) 2))))
            (JR/invoke @l_animation :jm_setDy_1 (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract (JR/invoke @l_point :jm_getY_0) (JR/invoke l_gameLayer :jm_getYP_0))) (JR/ishr (JR/invoke l_gameLayer :jm_getHeight_0) 2))))))))
(JR/signature 'GDSoftJoystickAnimationBehavior :jm_set_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layout/GDObject;" 'jm_set_2)



