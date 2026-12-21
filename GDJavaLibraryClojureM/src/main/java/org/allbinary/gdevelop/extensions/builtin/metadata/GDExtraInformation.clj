;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.metadata

(ns GDExtraInformation)

(JR/register 'GDExtraInformation nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :type nil)
    (JR/fset this :type (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :NULL_STRING))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDExtraInformation)] (jinit_0 o) o))

    
(defn jm_setManipulatedType_1 [this p_type]
  (let [ l_type p_type]
        (JR/fset this :type l_type)))
(JR/signature 'GDExtraInformation :jm_setManipulatedType_1 "Ljava/lang/String;" 'jm_setManipulatedType_1)



