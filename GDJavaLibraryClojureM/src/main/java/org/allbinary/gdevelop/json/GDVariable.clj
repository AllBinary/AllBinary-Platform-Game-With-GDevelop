;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(ns GDVariable)

(JR/register 'GDVariable nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :type nil)
  (JR/fdefault this :string nil)
  (JR/fdefault this :value 0.0)
  (JR/fdefault this :boolValue false)
  (JR/fdefault this :childVariableMap nil)
  (JR/fdefault this :childVariableList nil)
    (JR/fset this :childVariableMap (ABHashMap/jnew_0))
    (JR/fset this :childVariableList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil) l_typeFactory (volatile! nil) l_string (volatile! nil) l_value (volatile! nil) l_boolValue (volatile! nil) l_variableJSONArray (volatile! nil) l_size (volatile! nil) l_childJSONObject (volatile! nil) l_index (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (vreset! l_typeFactory (JR/scall 'GDTypeFactory :jm_getInstance_0))
        (JR/fset this :type (JR/invoke @l_typeFactory :jm_get_1 (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :TYPE))))
        (vreset! l_string nil)
        (vreset! l_value 0.0)
        (vreset! l_boolValue false)
        (if (JR/invoke @l_typeFactory :jm_isPrimitive_1 (JR/fget this :type))
            (do
            (if (JR/eq (JR/fget this :type) (JR/fget @l_typeFactory :STRING))
                (do
                (vreset! l_string (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :VALUE)))
                (vreset! l_value 0.0)
                (vreset! l_boolValue false))
                (if (JR/eq (JR/fget this :type) (JR/fget @l_typeFactory :NUMBER))
                (do
                (vreset! l_string (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
                (vreset! l_value (JR/invoke l_jsonObject :jm_getDouble_1 (JR/fget @l_gdProjectStrings :VALUE)))
                (vreset! l_boolValue false))
                (if (JR/eq (JR/fget this :type) (JR/fget @l_typeFactory :BOOLEAN))
                (do
                (vreset! l_string (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
                (vreset! l_value 0.0)
                (vreset! l_boolValue (JR/invoke l_jsonObject :jm_getBoolean_1 (JR/fget @l_gdProjectStrings :VALUE))))
                (do
                (vreset! l_string (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
                (vreset! l_value 0.0)
                (vreset! l_boolValue false))))))
            (do
            (vreset! l_string (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
            (vreset! l_value 0.0)
            (vreset! l_boolValue false)
            (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :CHILDREN))
                (do
                (vreset! l_variableJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :CHILDREN)))
                (vreset! l_size (JR/invoke @l_variableJSONArray :jm_length_0))
                (vreset! l_childJSONObject nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_childJSONObject (JR/invoke @l_variableJSONArray :jm_getJSONObject_1 @l_index))
                    (if (JR/eq (JR/fget this :type) (JR/fget @l_typeFactory :STRUCTURE))
                        (do
                        (JR/invoke (JR/fget this :childVariableMap) :jm_put_2 (JR/invoke @l_childJSONObject :jm_getString_1 (JR/fget @l_gdProjectStrings :NAME)) (GDVariable/jnew_1 @l_childJSONObject)))
                        (if (JR/eq (JR/fget this :type) (JR/fget @l_typeFactory :ARRAY))
                        (do
                        (JR/invoke (JR/fget this :childVariableList) :jm_add_1 (GDVariable/jnew_1 @l_childJSONObject)))))))))))
        (JR/fset this :string @l_string)
        (JR/fset this :value @l_value)
        (JR/fset this :boolValue @l_boolValue))
  this)

(defn jnew_1 [p_jsonObject ]
  (let [o (JR/alloc 'GDVariable)] (jinit_1 o p_jsonObject) o))



