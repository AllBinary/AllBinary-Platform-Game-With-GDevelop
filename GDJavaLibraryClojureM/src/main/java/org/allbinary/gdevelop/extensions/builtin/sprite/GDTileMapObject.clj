;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.sprite

(ns GDTileMapObject)

(JR/register 'GDTileMapObject 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :content nil)
  this)

    
(defn jinit_2 [this p_type p_jsonObject]
  (let [ l_type p_type l_jsonObject p_jsonObject l_projectStrings (volatile! nil) l_contentJSONObject (volatile! nil)]
        (GDObject/jinit_2 this l_type l_jsonObject) (jinitfields this)
        (vreset! l_projectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (vreset! l_contentJSONObject (JR/invoke l_jsonObject :jm_getJSONObject_1 (JR/fget @l_projectStrings :CONTENT)))
        (JR/fset this :content (GDContent/jnew_1 @l_contentJSONObject)))
  this)

(defn jnew_2 [p_type p_jsonObject ]
  (let [o (JR/alloc 'GDTileMapObject)] (jinit_2 o p_type p_jsonObject) o))



