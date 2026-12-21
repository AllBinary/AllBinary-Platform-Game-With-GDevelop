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
;; package org.allbinary.game.combat.destroy

(ns GDDestroyableSimpleBehavior)

(JR/register 'GDDestroyableSimpleBehavior 'DestroyableSimpleBehavior '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
  this)

    
(defn jinit_1 [this p_ownerLayer]
  (let [ l_ownerLayer p_ownerLayer]
        (DestroyableSimpleBehavior/jinit_1 this l_ownerLayer) (jinitfields this))
  this)

(defn jnew_1 [p_ownerLayer ]
  (let [o (JR/alloc 'GDDestroyableSimpleBehavior)] (jinit_1 o p_ownerLayer) o))

    
(defn jm_setDestroyed_1 [this p_destroyed]
  (let [ l_destroyed p_destroyed]
        (JR/invoke-super 'DestroyableSimpleBehavior this :jm_setDestroyed_1 l_destroyed)))
(JR/signature 'GDDestroyableSimpleBehavior :jm_setDestroyed_1 "Z" 'jm_setDestroyed_1)



