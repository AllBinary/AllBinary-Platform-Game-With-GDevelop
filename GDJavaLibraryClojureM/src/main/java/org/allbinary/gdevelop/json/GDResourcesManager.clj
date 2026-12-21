;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(ns GDResourcesManager)

(JR/register 'GDResourcesManager nil '[])

(def jsv_NULL_GDRESOURCEMANAGER (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_NULL_GDRESOURCEMANAGER [] (JR/ensure-init jclinit-state jclinit) @jsv_NULL_GDRESOURCEMANAGER)
(defn jstatic_set_NULL_GDRESOURCEMANAGER [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NULL_GDRESOURCEMANAGER v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_NULL_GDRESOURCEMANAGER (GDResourcesManager/jnew_1 (JR/sget 'JSONObject "NULL_JSONOBJECT")))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :RESOURCES nil)
  (JR/fdefault this :resourceList nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :RESOURCES "GDResources: ")
    (JR/fset this :resourceList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_commonStrings (volatile! nil) l_gdProjectStrings (volatile! nil) l_resourceFactory (volatile! nil) l_conditionJSONArray (volatile! nil) l_size (volatile! nil) l_nextJSONObject (volatile! nil) l_index (volatile! nil)]
    nil (jinitfields this)
        (if (JR/eq l_jsonObject (JR/sget 'JSONObject "NULL_JSONOBJECT"))
            (do
            nil)
            (do
            (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
            (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
            (vreset! l_resourceFactory (JR/scall 'GDResourceFactory :jm_getInstance_0))
            (vreset! l_conditionJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :RESOURCES)))
            (vreset! l_size (JR/invoke @l_conditionJSONArray :jm_length_0))
            (vreset! l_nextJSONObject nil)
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (vreset! l_nextJSONObject (JR/invoke @l_conditionJSONArray :jm_getJSONObject_1 @l_index))
                (JR/invoke (JR/fget this :resourceList) :jm_add_1 (JR/invoke @l_resourceFactory :jm_create_1 @l_nextJSONObject))))
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (str (JR/s (JR/fget this :RESOURCES)) (JR/s (JR/invoke (JR/fget this :resourceList) :jm_size_0))) this (JR/fget @l_commonStrings :CONSTRUCTOR)))))
  this)

(defn jnew_1 [p_jsonObject ]
  (let [o (JR/alloc 'GDResourcesManager)] (jinit_1 o p_jsonObject) o))



