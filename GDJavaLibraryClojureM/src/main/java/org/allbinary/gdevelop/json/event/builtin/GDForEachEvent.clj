;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event.builtin

(ns GDForEachEvent)

(JR/register 'GDForEachEvent 'GDStandardEvent '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :objectsToPickExpression nil)
  (JR/fdefault this :objectsToPickSelected false)
  this)

    
(defn jinit_2 [this p_type p_jsonObject]
  (let [ l_type p_type l_jsonObject p_jsonObject]
        (GDStandardEvent/jinit_2 this l_type l_jsonObject) (jinitfields this)
        (JR/fset this :objectsToPickExpression (GDExpression/jnew_1 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING)))
        (JR/fset this :objectsToPickSelected false))
  this)

(defn jnew_2 [p_type p_jsonObject ]
  (let [o (JR/alloc 'GDForEachEvent)] (jinit_2 o p_type p_jsonObject) o))



