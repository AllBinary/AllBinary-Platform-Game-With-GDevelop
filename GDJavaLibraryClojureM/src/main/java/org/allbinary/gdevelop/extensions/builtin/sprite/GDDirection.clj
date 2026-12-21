;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.sprite

(ns GDDirection)

(JR/register 'GDDirection nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :looping false)
  (JR/fdefault this :timeBetweenFrames 0)
  (JR/fdefault this :spriteList nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :spriteList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_projectStrings (volatile! nil) l_jsonArray (volatile! nil) l_size (volatile! nil) l_index (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_projectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :looping (JR/invoke l_jsonObject :jm_getBoolean_1 (JR/fget @l_projectStrings :LOOPING)))
        (JR/fset this :timeBetweenFrames (JR/invoke l_jsonObject :jm_getInt_1 (JR/fget @l_projectStrings :TIME_BETWEEN_FRAMES)))
        (vreset! l_jsonArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_projectStrings :SPRITES)))
        (vreset! l_size (JR/invoke @l_jsonArray :jm_length_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke (JR/fget this :spriteList) :jm_add_1 (GDSprite/jnew_1 (JR/invoke @l_jsonArray :jm_getJSONObject_1 @l_index))))))
  this)

(defn jnew_1 [p_jsonObject ]
  (let [o (JR/alloc 'GDDirection)] (jinit_1 o p_jsonObject) o))



