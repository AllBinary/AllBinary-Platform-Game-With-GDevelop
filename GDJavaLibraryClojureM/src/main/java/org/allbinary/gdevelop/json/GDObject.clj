;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(ns GDObject)

(JR/register 'GDObject nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :jsonObject nil)
  (JR/fdefault this :type nil)
  (JR/fdefault this :name nil)
  (JR/fdefault this :tags nil)
  (JR/fdefault this :variableList nil)
  (JR/fdefault this :effectsList nil)
  (JR/fdefault this :behaviorContentList nil)
    (JR/fset this :variableList (BasicArrayListD/jnew_0))
    (JR/fset this :effectsList (BasicArrayListD/jnew_0))
    (JR/fset this :behaviorContentList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_2 [this p_type p_jsonObject]
  (let [ l_type p_type l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil) l_variableJSONArray (volatile! nil) l_size (volatile! nil) l_index (volatile! nil) l_effectsJSONArray (volatile! nil) l_behaviorsJSONArray (volatile! nil)]
    nil (jinitfields this)
        (JR/fset this :jsonObject l_jsonObject)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :type l_type)
        (JR/fset this :name (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :NAME)))
        (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :TAGS))
            (do
            (JR/fset this :tags (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :TAGS))))
            (do
            (JR/fset this :tags (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))))
        (vreset! l_variableJSONArray (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :VARIABLES)) (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :VARIABLES)) (JSONArray/jnew_0)))
        (vreset! l_size (JR/invoke @l_variableJSONArray :jm_length_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke (JR/fget this :variableList) :jm_add_1 (GDVariable/jnew_1 (JR/invoke @l_variableJSONArray :jm_getJSONObject_1 @l_index)))))
        (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :EFFECTS))
            (do
            (vreset! l_effectsJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :EFFECTS)))
            (vreset! l_size (JR/invoke @l_effectsJSONArray :jm_length_0))
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (JR/invoke (JR/fget this :effectsList) :jm_add_1 (GDEffect/jnew_1 (JR/invoke @l_effectsJSONArray :jm_getJSONObject_1 @l_index)))))))
        (vreset! l_behaviorsJSONArray (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :BEHAVIORS)) (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :BEHAVIORS)) (JSONArray/jnew_0)))
        (vreset! l_size (JR/invoke @l_behaviorsJSONArray :jm_length_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke (JR/fget this :behaviorContentList) :jm_add_1 (GDBehavior/jnew_1 (JR/invoke @l_behaviorsJSONArray :jm_getJSONObject_1 @l_index))))))
  this)

(defn jnew_2 [p_type p_jsonObject ]
  (let [o (JR/alloc 'GDObject)] (jinit_2 o p_type p_jsonObject) o))



