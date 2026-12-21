;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.animation.compound

(ns ScrollBarAnimationInterfaceFactory)

(JR/register 'ScrollBarAnimationInterfaceFactory 'CompoundAnimationInterfaceFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :scaleProperties nil)
    (JR/fset this :scaleProperties (JR/sget 'ScaleProperties "instance"))
  this)

    
(defn jinit_4 [this p_basicAnimationInterfaceFactoryInterfaceArray p_width p_height p_animationBehaviorFactory]
  (let [ l_basicAnimationInterfaceFactoryInterfaceArray p_basicAnimationInterfaceFactoryInterfaceArray l_width p_width l_height p_height l_animationBehaviorFactory p_animationBehaviorFactory]
        (CompoundAnimationInterfaceFactory/jinit_2 this l_basicAnimationInterfaceFactoryInterfaceArray l_animationBehaviorFactory) (jinitfields this)
        (JR/fset this :width l_width)
        (JR/fset this :height l_height))
  this)

(defn jnew_4 [p_basicAnimationInterfaceFactoryInterfaceArray p_width p_height p_animationBehaviorFactory ]
  (let [o (JR/alloc 'ScrollBarAnimationInterfaceFactory)] (jinit_4 o p_basicAnimationInterfaceFactoryInterfaceArray p_width p_height p_animationBehaviorFactory) o))

    
(defn jm_createArray_1 [this p_size]
  (let [ l_size p_size]
        (JR/anew "Object" 1 l_size)))
(JR/signature 'ScrollBarAnimationInterfaceFactory :jm_createArray_1 "I" 'jm_createArray_1)

    
(defn jm_createAnimation_1 [this p_animationInterfaceArray]
  (let [ l_animationInterfaceArray p_animationInterfaceArray]
        (ScrollBarAnimation/jnew_4 l_animationInterfaceArray (JR/fget (JR/fget this :scaleProperties) :scaleWidth) (JR/fget (JR/fget this :scaleProperties) :scaleHeight) (JR/invoke (JR/fget this :animationBehaviorFactory) :jm_getOrCreateInstance_0))))
(JR/signature 'ScrollBarAnimationInterfaceFactory :jm_createAnimation_1 "[Lorg/allbinary/animation/Animation;" 'jm_createAnimation_1)

    
(defn jm_setInitialScale_1 [this p_scaleProperties]
  (let [ l_scaleProperties p_scaleProperties]
        (JR/fset this :scaleProperties l_scaleProperties)))
(JR/signature 'ScrollBarAnimationInterfaceFactory :jm_setInitialScale_1 "Lorg/allbinary/media/ScaleProperties;" 'jm_setInitialScale_1)



