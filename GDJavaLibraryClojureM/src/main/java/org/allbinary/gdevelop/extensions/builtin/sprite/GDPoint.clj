;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.sprite

(ns GDPoint)

(JR/register 'GDPoint nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :name nil)
  (JR/fdefault this :automatic false)
  (JR/fdefault this :x 0)
  (JR/fdefault this :y 0)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
  this)

    
(defn jinit_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_projectStrings (volatile! nil) l_automatic (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_projectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :name (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_projectStrings :NAME)))
        (vreset! l_automatic false)
        (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_projectStrings :AUTOMATIC))
            (do
            (vreset! l_automatic (JR/invoke l_jsonObject :jm_getBoolean_1 (JR/fget @l_projectStrings :AUTOMATIC)))))
        (JR/fset this :automatic @l_automatic)
        (JR/fset this :x (JR/invoke l_jsonObject :jm_getInt_1 (JR/fget @l_projectStrings :X)))
        (JR/fset this :y (JR/invoke l_jsonObject :jm_getInt_1 (JR/fget @l_projectStrings :Y))))
  this)

(defn jnew_1 [p_jsonObject ]
  (let [o (JR/alloc 'GDPoint)] (jinit_1 o p_jsonObject) o))



