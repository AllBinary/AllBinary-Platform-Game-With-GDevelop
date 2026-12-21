;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.sprite

(ns GDSprite)

(JR/register 'GDSprite nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :hasCustomCollisionMask false)
  (JR/fdefault this :imageAsString nil)
  (JR/fdefault this :pointList nil)
  (JR/fdefault this :originPoint nil)
  (JR/fdefault this :centerPoint nil)
  (JR/fdefault this :polygon2dList nil)
    (JR/fset this :pointList (BasicArrayListD/jnew_0))
    (JR/fset this :polygon2dList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_projectStrings (volatile! nil) l_jsonArray (volatile! nil) l_size (volatile! nil) l_index (volatile! nil) l_polygon2dJSONArray (volatile! nil) l_size2 (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_projectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :hasCustomCollisionMask (JR/invoke l_jsonObject :jm_getBoolean_1 (JR/fget @l_projectStrings :HAS_CUSTOM_COLLISION_MASK)))
        (JR/fset this :imageAsString (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_projectStrings :IMAGE)))
        (vreset! l_jsonArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_projectStrings :POINTS)))
        (vreset! l_size (JR/invoke @l_jsonArray :jm_length_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke (JR/fget this :pointList) :jm_add_1 (GDPoint/jnew_1 (JR/invoke @l_jsonArray :jm_getJSONObject_1 @l_index)))))
        (JR/fset this :originPoint (GDPoint/jnew_1 (JR/invoke l_jsonObject :jm_getJSONObject_1 (JR/fget @l_projectStrings :ORIGIN_POINTS))))
        (JR/fset this :centerPoint (GDPoint/jnew_1 (JR/invoke l_jsonObject :jm_getJSONObject_1 (JR/fget @l_projectStrings :CENTER_POINTS))))
        (vreset! l_polygon2dJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_projectStrings :CUSTOM_COLLISION_MASK)))
        (vreset! l_size2 (JR/invoke @l_polygon2dJSONArray :jm_length_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size2) (do (JR/vinc l_index 1 :int false))
            (JR/invoke (JR/fget this :polygon2dList) :jm_add_1 (GDPolygon2d/jnew_1 (JR/invoke @l_polygon2dJSONArray :jm_getJSONArray_1 @l_index))))))
  this)

(defn jnew_1 [p_jsonObject ]
  (let [o (JR/alloc 'GDSprite)] (jinit_1 o p_jsonObject) o))



