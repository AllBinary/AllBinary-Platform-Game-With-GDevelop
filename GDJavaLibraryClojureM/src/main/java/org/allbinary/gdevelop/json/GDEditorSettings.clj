;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(ns GDEditorSettings)

(JR/register 'GDEditorSettings nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jinit_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject]
    nil (jinitfields this)
        nil)
  this)

(defn jnew_1 [p_jsonObject ]
  (let [o (JR/alloc 'GDEditorSettings)] (jinit_1 o p_jsonObject) o))



