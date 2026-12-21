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
;; package org.allbinary.game.layout

(ns BaseGDNodeStats)

(JR/register 'BaseGDNodeStats nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'BaseGDNodeStats)] (jinit_0 o) o))

    
(defn jm_reset_0 [this]
  (let []
        nil))

    
(defn jm_push_2 [this p_index p_name]
  (let [ l_index p_index l_name p_name]
        nil))
(JR/signature 'BaseGDNodeStats :jm_push_2 "II" 'jm_push_2)

    
(defn jm_log_2 [this p_stringBuilder p_anyType]
  (let [ l_stringBuilder p_stringBuilder l_anyType p_anyType]
        nil))
(JR/signature 'BaseGDNodeStats :jm_log_2 "Lorg/allbinary/logic/string/StringMaker;Ljava/lang/Object;" 'jm_log_2)



