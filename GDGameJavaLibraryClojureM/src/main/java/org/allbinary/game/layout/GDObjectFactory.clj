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

(ns GDObjectFactory)

(JR/register 'GDObjectFactory nil '[])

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
  (let [o (JR/alloc 'GDObjectFactory)] (jinit_0 o) o))

    
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))
(JR/signature 'GDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)



