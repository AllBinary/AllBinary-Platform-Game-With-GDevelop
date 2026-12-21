;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.sprite

(ns GDSpriteObject)

(JR/register 'GDSpriteObject 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :animationList nil)
    (JR/fset this :animationList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_2 [this p_type p_jsonObject]
  (let [ l_type p_type l_jsonObject p_jsonObject l_projectStrings (volatile! nil) l_jsonArray (volatile! nil) l_size (volatile! nil) l_index (volatile! nil)]
        (GDObject/jinit_2 this l_type l_jsonObject) (jinitfields this)
        (vreset! l_projectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (vreset! l_jsonArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_projectStrings :ANIMATIONS)))
        (vreset! l_size (JR/invoke @l_jsonArray :jm_length_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke (JR/fget this :animationList) :jm_add_1 (GDAnimation/jnew_1 (JR/invoke @l_jsonArray :jm_getJSONObject_1 @l_index))))))
  this)

(defn jnew_2 [p_type p_jsonObject ]
  (let [o (JR/alloc 'GDSpriteObject)] (jinit_2 o p_type p_jsonObject) o))



