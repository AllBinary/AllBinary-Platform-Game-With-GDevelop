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

(ns GDAnimationBehaviorBase)

(JR/register 'GDAnimationBehaviorBase nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDAnimationBehaviorBase/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDAnimationBehaviorBase)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDAnimationBehaviorBase/jstatic_instance)))

    
(defn jm_init_2 [this p_gdObject p_animationInterfaceFactoryInterfaceArray]
  (let [ l_gdObject p_gdObject l_animationInterfaceFactoryInterfaceArray p_animationInterfaceFactoryInterfaceArray l_size (volatile! nil) l_initIndexedAnimationInterfaceArray (volatile! nil) l_commonStrings (volatile! nil) l_e (volatile! nil) l_index (volatile! nil)]
        (vreset! l_size (JR/alen l_animationInterfaceFactoryInterfaceArray))
        (vreset! l_initIndexedAnimationInterfaceArray (JR/anew "Object" 1 @l_size))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (try (do
                (JR/aset* @l_initIndexedAnimationInterfaceArray @l_index (JR/invoke (JR/aget* l_animationInterfaceFactoryInterfaceArray @l_index) :jm_getInstance_1 (JR/invoke l_gdObject :jm_hashCode_0))))
                (catch Throwable jt (let [je (JR/caught jt)] (cond
                    (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
                (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append_1 (JR/to-string-of (JR/aget* l_animationInterfaceFactoryInterfaceArray @l_index))) :jm_append_1 " index: ") :jm_appendint_1 @l_index)) this (JR/fget @l_commonStrings :CONSTRUCTOR) @l_e)
                (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/to-string-of l_gdObject) this (JR/fget @l_commonStrings :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
        @l_initIndexedAnimationInterfaceArray))
(JR/signature 'GDAnimationBehaviorBase :jm_init_2 "Lorg/allbinary/game/layout/GDObject;[Lorg/allbinary/animation/AnimationInterfaceFactoryInterface;" 'jm_init_2)

    
(defn jm_setAnimationArray_1 [this p_rotationAnimationInterfaceArray]
  (let [ l_rotationAnimationInterfaceArray p_rotationAnimationInterfaceArray]
        nil))
(JR/signature 'GDAnimationBehaviorBase :jm_setAnimationArray_1 "[Lorg/allbinary/animation/IndexedAnimation;" 'jm_setAnimationArray_1)

    
(defn jm_hasFocus_0 [this]
  (let []
        false))

    
(defn jm_setFocus_1 [this p_focused]
  (let [ l_focused p_focused]
        nil))
(JR/signature 'GDAnimationBehaviorBase :jm_setFocus_1 "Z" 'jm_setFocus_1)

    
(defn jm_add_1 [this p_gameLayer]
  (let [ l_gameLayer p_gameLayer]
        nil))
(JR/signature 'GDAnimationBehaviorBase :jm_add_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_add_1)

    
(defn jm_set_2 [this p_gameLayer p_gdObject]
  (let [ l_gameLayer p_gameLayer l_gdObject p_gdObject]
        nil))
(JR/signature 'GDAnimationBehaviorBase :jm_set_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layout/GDObject;" 'jm_set_2)

    
(defn jm_setRotation_2 [this p_gameLayer p_angleAdjustment]
  (let [ l_gameLayer p_gameLayer l_angleAdjustment p_angleAdjustment]
        nil))
(JR/signature 'GDAnimationBehaviorBase :jm_setRotation_2 "Lorg/allbinary/game/layer/GDGameLayer;S" 'jm_setRotation_2)

    
(defn jm_animate_3 [this p_gdObject p_initIndexedAnimationInterfaceArray p_timeDelta]
  (let [ l_gdObject p_gdObject l_initIndexedAnimationInterfaceArray p_initIndexedAnimationInterfaceArray l_timeDelta p_timeDelta]
        nil))
(JR/signature 'GDAnimationBehaviorBase :jm_animate_3 "Lorg/allbinary/game/layout/GDObject;[Lorg/allbinary/animation/IndexedAnimation;J" 'jm_animate_3)

    
(defn jm_toString_2 [this p_gdObject p_stringBuffer]
  (let [ l_gdObject p_gdObject l_stringBuffer p_stringBuffer]
        nil))
(JR/signature 'GDAnimationBehaviorBase :jm_toString_2 "Lorg/allbinary/game/layout/GDObject;Lorg/allbinary/logic/string/StringMaker;" 'jm_toString_2)



