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

(ns GDTwodBehavior2)

(JR/register 'GDTwodBehavior2 'GDTwodBehavior '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :rotationRemainder 0.0)
  this)

    
(defn jinit_1 [this p_animationBehavior]
  (let [ l_animationBehavior p_animationBehavior]
        (GDTwodBehavior/jinit_1 this l_animationBehavior) (jinitfields this))
  this)

(defn jnew_1 [p_animationBehavior ]
  (let [o (JR/alloc 'GDTwodBehavior2)] (jinit_1 o p_animationBehavior) o))



