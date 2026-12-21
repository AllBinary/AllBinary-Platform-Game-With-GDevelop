;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event.builtin

(ns GDForEachChildVariableEvent)

(JR/register 'GDForEachChildVariableEvent 'GDStandardEvent '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :valueIteratorVariableName nil)
  (JR/fdefault this :keyIteratorVariableName nil)
  (JR/fdefault this :iterableVariableName nil)
  this)

    
(defn jinit_2 [this p_type p_jsonObject]
  (let [ l_type p_type l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil)]
        (GDStandardEvent/jinit_2 this l_type l_jsonObject) (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :valueIteratorVariableName (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :VALUE_ITERATOR_VARIABLE_NAME)))
        (JR/fset this :keyIteratorVariableName (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :KEY_ITERATOR_VARIABLE_NAME)))
        (JR/fset this :iterableVariableName (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :ITERABLE_VARIABLE_NAME))))
  this)

(defn jnew_2 [p_type p_jsonObject ]
  (let [o (JR/alloc 'GDForEachChildVariableEvent)] (jinit_2 o p_type p_jsonObject) o))



