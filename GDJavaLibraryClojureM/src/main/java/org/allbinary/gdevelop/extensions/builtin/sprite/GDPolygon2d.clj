;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.sprite

(ns GDPolygon2d)

(JR/register 'GDPolygon2d nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :pointList nil)
    (JR/fset this :pointList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_1 [this p_jsonArray]
  (let [ l_jsonArray p_jsonArray l_pointFactory (volatile! nil) l_projectStrings (volatile! nil) l_size (volatile! nil) l_jsonObject (volatile! nil) l_index (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
        (vreset! l_projectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (vreset! l_size (JR/invoke l_jsonArray :jm_length_0))
        (vreset! l_jsonObject nil)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_jsonObject (JR/invoke l_jsonArray :jm_getJSONObject_1 @l_index))
            (JR/invoke (JR/fget this :pointList) :jm_add_1 (JR/invoke @l_pointFactory :jm_createXY_2 (JR/invoke @l_jsonObject :jm_getInt_1 (JR/fget @l_projectStrings :X)) (JR/invoke @l_jsonObject :jm_getInt_1 (JR/fget @l_projectStrings :Y)))))))
  this)

(defn jnew_1 [p_jsonArray ]
  (let [o (JR/alloc 'GDPolygon2d)] (jinit_1 o p_jsonArray) o))



