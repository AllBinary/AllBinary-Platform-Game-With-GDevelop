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

(ns GDNodeUtil)

(JR/register 'GDNodeUtil nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDNodeUtil/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :NULL_GDNODE nil)
  (JR/fdefault this :gdNodesList nil)
    (JR/fset this :NULL_GDNODE (GDNode/jnew_1 java.lang.Integer/MIN_VALUE))
    (JR/fset this :gdNodesList (BasicArrayListD/jnew_0))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDNodeUtil)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDNodeUtil/jstatic_instance)))

    
(defn jm_getOrCreateInstance_1 [this p_index]
  (let [ l_index p_index]
        (JR/jwhile false false (> l_index (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :gdNodesList) :jm_size_0) 1)))
            (JR/invoke (JR/fget this :gdNodesList) :jm_add_1 (GDNodes/jnew_0)))
        (JR/invoke (JR/fget this :gdNodesList) :jm_get_1 l_index)))
(JR/signature 'GDNodeUtil :jm_getOrCreateInstance_1 "I" 'jm_getOrCreateInstance_1)



