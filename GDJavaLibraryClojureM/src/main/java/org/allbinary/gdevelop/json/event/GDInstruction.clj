;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event

(ns GDInstruction)

(JR/register 'GDInstruction nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :typeValue nil)
  (JR/fdefault this :parametersExpressionList nil)
    (JR/fset this :parametersExpressionList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil) l_typeJSONObject (volatile! nil) l_expressionJSONArray (volatile! nil) l_size (volatile! nil) l_index (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (vreset! l_typeJSONObject (JR/invoke l_jsonObject :jm_getJSONObject_1 (JR/fget @l_gdProjectStrings :TYPE)))
        (JR/fset this :typeValue (JR/invoke @l_typeJSONObject :jm_getString_1 (JR/fget @l_gdProjectStrings :VALUE)))
        (vreset! l_expressionJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :PARAMETERS)))
        (vreset! l_size (JR/invoke @l_expressionJSONArray :jm_length_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke (JR/fget this :parametersExpressionList) :jm_add_1 (GDExpression/jnew_1 (JR/invoke @l_expressionJSONArray :jm_getString_1 @l_index))))))
  this)

(defn jnew_1 [p_jsonObject ]
  (let [o (JR/alloc 'GDInstruction)] (jinit_1 o p_jsonObject) o))



