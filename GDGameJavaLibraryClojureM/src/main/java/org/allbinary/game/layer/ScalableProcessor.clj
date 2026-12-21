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

(ns ScalableProcessor)

(JR/register 'ScalableProcessor 'ScalableBaseProcessor '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (ScalableProcessor/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (ScalableBaseProcessor/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'ScalableProcessor)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (ScalableProcessor/jstatic_instance)))

    
(defn jm_process_2 [this p_gameLayer p_initIndexedAnimationInterface]
  (let [ l_gameLayer p_gameLayer l_initIndexedAnimationInterface p_initIndexedAnimationInterface l_gdObject (volatile! nil)]
        (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
        (JR/invoke l_initIndexedAnimationInterface :jm_setScale_2 (JR/fget @l_gdObject :scaleX) (JR/fget @l_gdObject :scaleY))))
(JR/signature 'ScalableProcessor :jm_process_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/animation/IndexedAnimation;" 'jm_process_2)



