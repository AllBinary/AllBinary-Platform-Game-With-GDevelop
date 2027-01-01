;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(ns GDInitialInstance)

(JR/register 'GDInitialInstance nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :numberPropertiesMap nil)
  (JR/fdefault this :stringPropertiesMap nil)
  (JR/fdefault this :name nil)
  (JR/fdefault this :x 0.0)
  (JR/fdefault this :y 0.0)
  (JR/fdefault this :angle 0.0)
  (JR/fdefault this :zOrder 0)
  (JR/fdefault this :layer nil)
  (JR/fdefault this :personalizedSize false)
  (JR/fdefault this :width 0.0)
  (JR/fdefault this :height 0.0)
  (JR/fdefault this :initialVariableList nil)
  (JR/fdefault this :persistentUuid nil)
    (JR/fset this :numberPropertiesMap (ABHashMap/jnew_0))
    (JR/fset this :stringPropertiesMap (ABHashMap/jnew_0))
    (JR/fset this :initialVariableList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil) l_numberPropertiesJSONArray (volatile! nil) l_size (volatile! nil) l_nextJSONObject (volatile! nil) l_name (volatile! nil) l_valueAsDouble (volatile! nil) l_index (volatile! nil) l_stringPropertiesJSONArray (volatile! nil) l_value (volatile! nil) l_variableJSONArray (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :name (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :NAME)))
        (JR/fset this :x (JR/invoke l_jsonObject :jm_getDouble_1 (JR/fget @l_gdProjectStrings :X)))
        (JR/fset this :y (JR/invoke l_jsonObject :jm_getDouble_1 (JR/fget @l_gdProjectStrings :Y)))
        (JR/fset this :angle (JR/invoke l_jsonObject :jm_getDouble_1 (JR/fget @l_gdProjectStrings :ANGLE)))
        (JR/fset this :zOrder (JR/invoke l_jsonObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :Z_ORDER)))
        (JR/fset this :personalizedSize (JR/invoke l_jsonObject :jm_getBoolean_1 (JR/fget @l_gdProjectStrings :CUSTOM_SIZE)))
        (JR/fset this :layer (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :LAYER)))
        (JR/fset this :width (if (or (JR/fget this :personalizedSize) (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :WIDTH))) (JR/invoke l_jsonObject :jm_getDouble_1 (JR/fget @l_gdProjectStrings :WIDTH)) 0))
        (JR/fset this :height (if (or (JR/fget this :personalizedSize) (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :HEIGHT))) (JR/invoke l_jsonObject :jm_getDouble_1 (JR/fget @l_gdProjectStrings :HEIGHT)) 0))
        (JR/fset this :persistentUuid (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :PERSISTED_UUID)) (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :PERSISTED_UUID)) ""))
        (vreset! l_numberPropertiesJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :NUMBER_PROPERTIES)))
        (vreset! l_size (JR/invoke @l_numberPropertiesJSONArray :jm_length_0))
        (vreset! l_nextJSONObject nil)
        (vreset! l_name nil)
        (vreset! l_valueAsDouble nil)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_nextJSONObject (JR/invoke @l_numberPropertiesJSONArray :jm_getJSONObject_1 @l_index))
            (vreset! l_name (JR/invoke @l_nextJSONObject :jm_getString_1 (JR/fget @l_gdProjectStrings :NAME)))
            (vreset! l_valueAsDouble (JR/invoke @l_nextJSONObject :jm_getDouble_1 (JR/fget @l_gdProjectStrings :VALUE)))
            (JR/invoke (JR/fget this :numberPropertiesMap) :jm_put_2 @l_name @l_valueAsDouble)))
        (vreset! l_stringPropertiesJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :STRING_PROPERTIES)))
        (vreset! l_size (JR/invoke @l_stringPropertiesJSONArray :jm_length_0))
        (vreset! l_value nil)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_nextJSONObject (JR/invoke @l_stringPropertiesJSONArray :jm_getJSONObject_1 @l_index))
            (vreset! l_name (JR/invoke @l_nextJSONObject :jm_getString_1 (JR/fget @l_gdProjectStrings :NAME)))
            (vreset! l_value (JR/invoke @l_nextJSONObject :jm_getString_1 (JR/fget @l_gdProjectStrings :VALUE)))
            (JR/invoke (JR/fget this :stringPropertiesMap) :jm_put_2 @l_name @l_value)))
        (vreset! l_variableJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :INITIAL_VARIABLE)))
        (vreset! l_size (JR/invoke @l_variableJSONArray :jm_length_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke (JR/fget this :initialVariableList) :jm_add_1 (GDVariable/jnew_1 (JR/invoke @l_variableJSONArray :jm_getJSONObject_1 @l_index))))))
  this)

(defn jnew_1 [p_jsonObject ]
  (let [o (JR/alloc 'GDInitialInstance)] (jinit_1 o p_jsonObject) o))



