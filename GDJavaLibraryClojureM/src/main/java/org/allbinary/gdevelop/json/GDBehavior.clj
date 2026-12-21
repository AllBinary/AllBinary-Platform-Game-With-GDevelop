;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(ns GDBehavior)

(JR/register 'GDBehavior nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :name nil)
  (JR/fdefault this :type nil)
  (JR/fdefault this :jsonObject nil)
  this)

    
(defn jinit_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :type (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :TYPE)))
        (JR/fset this :name (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :NAME)))
        (JR/fset this :jsonObject l_jsonObject))
  this)

(defn jnew_1 [p_jsonObject ]
  (let [o (JR/alloc 'GDBehavior)] (jinit_1 o p_jsonObject) o))



