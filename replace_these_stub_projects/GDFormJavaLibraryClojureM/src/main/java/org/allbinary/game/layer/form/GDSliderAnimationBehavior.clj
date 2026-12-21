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
;; package org.allbinary.game.layer.form

(ns GDSliderAnimationBehavior)

(JR/register 'GDSliderAnimationBehavior 'GDItemAnimationBehavior '[GDGameLayerItemStateListener])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jinit_0 [this]
  (let []
    (GDItemAnimationBehavior/jinit_0 this) (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDSliderAnimationBehavior)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_gdObject p_animationInterfaceFactoryInterfaceArray]
  (let [ l_gdObject p_gdObject l_animationInterfaceFactoryInterfaceArray p_animationInterfaceFactoryInterfaceArray]
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))
(JR/signature 'GDSliderAnimationBehavior :jm_init_2 "Lorg/allbinary/game/layout/GDObject;[Lorg/allbinary/animation/AnimationInterfaceFactoryInterface;" 'jm_init_2)

    
(defn jm_setAnimationArray_1 [this p_animationArray]
  (let [ l_animationArray p_animationArray]
        nil))
(JR/signature 'GDSliderAnimationBehavior :jm_setAnimationArray_1 "[Lorg/allbinary/animation/IndexedAnimation;" 'jm_setAnimationArray_1)

    
(defn jm_setValue_1 [this p_value]
  (let [ l_value p_value]
        nil))
(JR/signature 'GDSliderAnimationBehavior :jm_setValue_1 "I" 'jm_setValue_1)

    
(defn jm_add_1 [this p_gameLayer]
  (let [ l_gameLayer p_gameLayer]
        nil))
(JR/signature 'GDSliderAnimationBehavior :jm_add_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_add_1)

    
(defn jm_itemStateChanged_1 [this p_gameLayerAsItem]
  (let [ l_gameLayerAsItem p_gameLayerAsItem]
        nil))
(JR/signature 'GDSliderAnimationBehavior :jm_itemStateChanged_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_itemStateChanged_1)

    
(defn jm_Value_0 [this]
  (let []
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))



