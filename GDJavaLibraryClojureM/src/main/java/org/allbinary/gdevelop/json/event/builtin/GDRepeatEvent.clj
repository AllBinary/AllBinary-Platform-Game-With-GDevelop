;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event.builtin

(ns GDRepeatEvent)

(JR/register 'GDRepeatEvent 'GDStandardEvent '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :repeatNumberExpression nil)
  (JR/fdefault this :repeatNumberExpressionSelected false)
    (JR/fset this :repeatNumberExpressionSelected false)
  this)

    
(defn jinit_2 [this p_type p_jsonObject]
  (let [ l_type p_type l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil)]
        (GDStandardEvent/jinit_2 this l_type l_jsonObject) (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :repeatNumberExpression (GDExpression/jnew_1 (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :REPEAT_EXPRESSION)))))
  this)

(defn jnew_2 [p_type p_jsonObject ]
  (let [o (JR/alloc 'GDRepeatEvent)] (jinit_2 o p_type p_jsonObject) o))



