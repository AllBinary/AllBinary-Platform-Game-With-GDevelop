;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event

(ns GDEvent)

(JR/register 'GDEvent nil '[])

(def jsv_NULL_GDEVENT (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_NULL_GDEVENT [] (JR/ensure-init jclinit-state jclinit) @jsv_NULL_GDEVENT)
(defn jstatic_set_NULL_GDEVENT [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NULL_GDEVENT v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_NULL_GDEVENT (GDEvent/jnew_2 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :NULL_STRING) (JR/sget 'JSONObject "NULL_JSONOBJECT")))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :type nil)
  this)

    
(defn jinit_2 [this p_type p_jsonObject]
  (let [ l_type p_type l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :type l_type))
  this)

(defn jnew_2 [p_type p_jsonObject ]
  (let [o (JR/alloc 'GDEvent)] (jinit_2 o p_type p_jsonObject) o))



