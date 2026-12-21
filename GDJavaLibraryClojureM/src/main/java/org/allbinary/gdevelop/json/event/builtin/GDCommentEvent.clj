;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event.builtin

(ns GDCommentEvent)

(JR/register 'GDCommentEvent 'GDEvent '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :r 0)
  (JR/fdefault this :g 0)
  (JR/fdefault this :b 0)
  (JR/fdefault this :textR 0)
  (JR/fdefault this :textG 0)
  (JR/fdefault this :textB 0)
  (JR/fdefault this :comment1 nil)
  (JR/fdefault this :comment2 nil)
  this)

    
(defn jinit_2 [this p_type p_jsonObject]
  (let [ l_type p_type l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil) l_colorJSONObject (volatile! nil)]
        (GDEvent/jinit_2 this l_type l_jsonObject) (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (vreset! l_colorJSONObject (JR/invoke l_jsonObject :jm_getJSONObject_1 (JR/fget @l_gdProjectStrings :COLOR)))
        (JR/fset this :r (JR/invoke @l_colorJSONObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :R)))
        (JR/fset this :g (JR/invoke @l_colorJSONObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :G)))
        (JR/fset this :b (JR/invoke @l_colorJSONObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :B)))
        (JR/fset this :textR (JR/invoke @l_colorJSONObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :TEXT_R)))
        (JR/fset this :textG (JR/invoke @l_colorJSONObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :TEXT_G)))
        (JR/fset this :textB (JR/invoke @l_colorJSONObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :TEXT_B)))
        (JR/fset this :comment1 (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :COMMENT)))
        (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :COMMENT2))
            (do
            (JR/fset this :comment2 (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :COMMENT2))))
            (do
            (JR/fset this :comment2 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :NULL_STRING)))))
  this)

(defn jnew_2 [p_type p_jsonObject ]
  (let [o (JR/alloc 'GDCommentEvent)] (jinit_2 o p_type p_jsonObject) o))



