;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.project

(ns GDProjectBehavior)

(JR/register 'GDProjectBehavior nil '[])

(def jsv_NULL_GDBEHAVIOR (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_NULL_GDBEHAVIOR [] (JR/ensure-init jclinit-state jclinit) @jsv_NULL_GDBEHAVIOR)
(defn jstatic_set_NULL_GDBEHAVIOR [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NULL_GDBEHAVIOR v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_NULL_GDBEHAVIOR (GDProjectBehavior/jnew_1 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :NULL_STRING)))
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
  (let [o (JR/alloc 'GDProjectBehavior)] (jinit_1 o p_type) o))



