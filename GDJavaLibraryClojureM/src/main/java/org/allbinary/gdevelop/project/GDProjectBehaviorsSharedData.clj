;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.project

(ns GDProjectBehaviorsSharedData)

(JR/register 'GDProjectBehaviorsSharedData nil '[])

(def jsv_NULL_GDBEHAVIORSHAREDDATA (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_NULL_GDBEHAVIORSHAREDDATA [] (JR/ensure-init jclinit-state jclinit) @jsv_NULL_GDBEHAVIORSHAREDDATA)
(defn jstatic_set_NULL_GDBEHAVIORSHAREDDATA [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NULL_GDBEHAVIORSHAREDDATA v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_NULL_GDBEHAVIORSHAREDDATA (GDProjectBehaviorsSharedData/jnew_1 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :NULL_STRING)))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :type nil)
  this)

    
(defn jinit_1 [this p_type]
  (let [ l_type p_type]
    nil (jinitfields this)
        (JR/fset this :type l_type))
  this)

(defn jnew_1 [p_type ]
  (let [o (JR/alloc 'GDProjectBehaviorsSharedData)] (jinit_1 o p_type) o))



