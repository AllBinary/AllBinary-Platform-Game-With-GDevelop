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

(ns GDRotationBehavior)

(JR/register 'GDRotationBehavior 'GDAnimationBehaviorBase '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :frameUtil nil)
  (JR/fdefault this :rotationAnimationInterfaceArrayP nil)
    (JR/fset this :frameUtil (JR/scall 'FrameUtil :jm_getInstance_0))
    (JR/fset this :rotationAnimationInterfaceArrayP (JR/fget (JR/scall 'NullRotationAnimationFactory :jm_getFactoryInstance_0) :NULL_ROTATION_ANIMATION_ARRAY))
  this)

(defn jinit_0 [this]
  (GDAnimationBehaviorBase/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDRotationBehavior)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_gdObject p_animationInterfaceFactoryInterfaceArray]
  (let [ l_gdObject p_gdObject l_animationInterfaceFactoryInterfaceArray p_animationInterfaceFactoryInterfaceArray l_size (volatile! nil) l_initIndexedAnimationInterfaceArray (volatile! nil) l_commonStrings (volatile! nil) l_e (volatile! nil) l_index (volatile! nil)]
        (vreset! l_size (JR/alen l_animationInterfaceFactoryInterfaceArray))
        (vreset! l_initIndexedAnimationInterfaceArray (JR/anew "Object" 1 @l_size))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (try (do
                (JR/aset* @l_initIndexedAnimationInterfaceArray @l_index (JR/invoke (JR/aget* l_animationInterfaceFactoryInterfaceArray @l_index) :jm_getInstance_1 0)))
                (catch Throwable jt (let [je (JR/caught jt)] (cond
                    (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
                (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append_1 (JR/to-string-of (JR/aget* l_animationInterfaceFactoryInterfaceArray @l_index))) :jm_append_1 " index: ") :jm_appendint_1 @l_index)) this (JR/fget @l_commonStrings :CONSTRUCTOR) @l_e)
                (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/to-string-of l_gdObject) this (JR/fget @l_commonStrings :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
        (JR/fset this :rotationAnimationInterfaceArrayP @l_initIndexedAnimationInterfaceArray)
        @l_initIndexedAnimationInterfaceArray))
(JR/signature 'GDRotationBehavior :jm_init_2 "Lorg/allbinary/game/layout/GDObject;[Lorg/allbinary/animation/AnimationInterfaceFactoryInterface;" 'jm_init_2)

    
(defn jm_setAnimationArray_1 [this p_rotationAnimationInterfaceArray]
  (let [ l_rotationAnimationInterfaceArray p_rotationAnimationInterfaceArray]
        (JR/fset this :rotationAnimationInterfaceArrayP l_rotationAnimationInterfaceArray)))
(JR/signature 'GDRotationBehavior :jm_setAnimationArray_1 "[Lorg/allbinary/animation/IndexedAnimation;" 'jm_setAnimationArray_1)

    
(defn jm_getRotationAnimationInterfaceArray_0 [this]
  (let []
        (JR/fget this :rotationAnimationInterfaceArrayP)))

    
(defn jm_set_2 [this p_gameLayer p_gdObject]
  (let [ l_gameLayer p_gameLayer l_gdObject p_gdObject l_size (volatile! nil) l_index (volatile! nil)]
        (vreset! l_size (JR/alen (JR/fget this :rotationAnimationInterfaceArrayP)))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke (JR/aget* (JR/fget this :rotationAnimationInterfaceArrayP) @l_index) :jm_setFrame_1 (JR/invoke (JR/fget this :frameUtil) :jm_getFrameForAngle_2 (JR/i16 0) 1))))))
(JR/signature 'GDRotationBehavior :jm_set_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layout/GDObject;" 'jm_set_2)

    
(defn jm_setRotation_2 [this p_gameLayer p_angleAdjustment]
  (let [ l_gameLayer p_gameLayer l_angleAdjustment p_angleAdjustment l_gdObject (volatile! nil) l_rotationAnimation (volatile! nil) l_value (volatile! nil)]
        (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
        (vreset! l_rotationAnimation nil)
        (vreset! l_rotationAnimation (JR/aget* (JR/fget this :rotationAnimationInterfaceArrayP) (JR/fget @l_gdObject :animation)))
        (if (> l_angleAdjustment 0)
            (do
            (vreset! l_value l_angleAdjustment)
            (JR/jwhile false false (> @l_value 0)
                (JR/invoke @l_rotationAnimation :jm_nextRotation_0)
                (JR/vinc l_value -1 :short false)))
            (do
            (vreset! l_value l_angleAdjustment)
            (JR/jwhile false false (< @l_value 0)
                (JR/invoke @l_rotationAnimation :jm_previousRotation_0)
                (JR/vinc l_value 1 :short false))))))
(JR/signature 'GDRotationBehavior :jm_setRotation_2 "Lorg/allbinary/game/layer/GDGameLayer;S" 'jm_setRotation_2)

    
(defn jm_toString_2 [this p_gdObject p_stringBuffer]
  (let [ l_gdObject p_gdObject l_stringBuffer p_stringBuffer l_rotationAnimation (volatile! nil)]
        (vreset! l_rotationAnimation (JR/aget* (JR/fget this :rotationAnimationInterfaceArrayP) (JR/fget l_gdObject :animation)))
        (JR/invoke (JR/invoke l_stringBuffer :jm_append_1 (JR/fget (JR/scall 'GraphicsStrings :jm_getInstance_0) :ANGLE)) :jm_appendint_1 (JR/i32 (JR/invoke (JR/invoke @l_rotationAnimation :jm_getAngleInfoP_0) :jm_getAngle_0)))))
(JR/signature 'GDRotationBehavior :jm_toString_2 "Lorg/allbinary/game/layout/GDObject;Lorg/allbinary/logic/string/StringMaker;" 'jm_toString_2)



