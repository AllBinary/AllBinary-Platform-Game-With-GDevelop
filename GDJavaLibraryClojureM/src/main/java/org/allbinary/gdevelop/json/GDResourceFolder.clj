;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(ns GDResourceFolder)

(JR/register 'GDResourceFolder nil '[])

(def jsv_RESOURCES (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_RESOURCES [] (JR/ensure-init jclinit-state jclinit) @jsv_RESOURCES)
(defn jstatic_set_RESOURCES [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_RESOURCES v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_RESOURCES "Resources: ")
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :name nil)
  (JR/fdefault this :resourceList nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :resourceList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil) l_jsonArray (volatile! nil) l_size (volatile! nil) l_nextJSONObject (volatile! nil) l_index (volatile! nil) l_commonStrings (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :name (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :NAME)))
        (vreset! l_jsonArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :RESOURCES)))
        (vreset! l_size (JR/invoke @l_jsonArray :jm_length_0))
        (vreset! l_nextJSONObject nil)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_nextJSONObject (JR/invoke @l_jsonArray :jm_getJSONObject_1 @l_index))
            (JR/invoke (JR/fget this :resourceList) :jm_add_1 (JR/invoke @l_nextJSONObject :jm_getString_1 (JR/fget @l_gdProjectStrings :NAME)))))
        (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (str (JR/s (GDResourceFolder/jstatic_RESOURCES)) (JR/s (JR/invoke (JR/fget this :resourceList) :jm_size_0))) this (JR/fget @l_commonStrings :CONSTRUCTOR)))
  this)

(defn jnew_1 [p_jsonObject ]
  (let [o (JR/alloc 'GDResourceFolder)] (jinit_1 o p_jsonObject) o))



