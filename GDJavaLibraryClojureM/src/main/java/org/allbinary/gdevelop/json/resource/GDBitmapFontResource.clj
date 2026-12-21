;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.resource

(ns GDBitmapFontResource)

(JR/register 'GDBitmapFontResource 'GDResource '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jinit_2 [this p_kind p_jsonObject]
  (let [ l_kind p_kind l_jsonObject p_jsonObject]
        (GDResource/jinit_2 this l_kind l_jsonObject) (jinitfields this))
  this)

(defn jnew_2 [p_kind p_jsonObject ]
  (let [o (JR/alloc 'GDBitmapFontResource)] (jinit_2 o p_kind p_jsonObject) o))



