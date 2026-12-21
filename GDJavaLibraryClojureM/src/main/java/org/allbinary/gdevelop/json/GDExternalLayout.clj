;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(ns GDExternalLayout)

(JR/register 'GDExternalLayout nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :name nil)
  (JR/fdefault this :initialInstanceList nil)
  (JR/fdefault this :associatedLayout nil)
    (JR/fset this :initialInstanceList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil) l_initialInstancesJSONArray (volatile! nil) l_size (volatile! nil) l_nextJSONObject (volatile! nil) l_index (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :name (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :NAME)))
        (vreset! l_initialInstancesJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :INSTANCES)))
        (vreset! l_size (JR/invoke @l_initialInstancesJSONArray :jm_length_0))
        (vreset! l_nextJSONObject nil)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_nextJSONObject (JR/invoke @l_initialInstancesJSONArray :jm_getJSONObject_1 @l_index))
            (JR/invoke (JR/fget this :initialInstanceList) :jm_add_1 (GDInitialInstance/jnew_1 @l_nextJSONObject))))
        (JR/fset this :associatedLayout (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :ASSOCIATED_LAYOUT))))
  this)

(defn jnew_1 [p_jsonObject ]
  (let [o (JR/alloc 'GDExternalLayout)] (jinit_1 o p_jsonObject) o))



