;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event

(ns GDExpression)

(JR/register 'GDExpression nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :plainString nil)
  this)

    
(defn jinit_1 [this p_plainString]
  (let [ l_plainString p_plainString]
    nil (jinitfields this)
        (JR/fset this :plainString l_plainString))
  this)

(defn jnew_1 [p_plainString ]
  (let [o (JR/alloc 'GDExpression)] (jinit_1 o p_plainString) o))

    
(defn jm_toString_0 [this]
  (let []
        (JR/fget this :plainString)))



