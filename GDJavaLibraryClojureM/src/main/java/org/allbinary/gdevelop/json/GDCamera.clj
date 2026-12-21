;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(ns GDCamera)

(JR/register 'GDCamera nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :defaultSize false)
  (JR/fdefault this :defaultViewport false)
  (JR/fdefault this :x1 0.0)
  (JR/fdefault this :y1 0.0)
  (JR/fdefault this :x2 0.0)
  (JR/fdefault this :y2 0.0)
  (JR/fdefault this :width 0.0)
  (JR/fdefault this :height 0.0)
  this)

    
(defn jinit_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :defaultSize (JR/invoke l_jsonObject :jm_getBoolean_1 (JR/fget @l_gdProjectStrings :DEFAULT_SIZE)))
        (JR/fset this :defaultViewport (JR/invoke l_jsonObject :jm_getBoolean_1 (JR/fget @l_gdProjectStrings :DEFAULT_VIEWPORT)))
        (JR/fset this :width (JR/invoke l_jsonObject :jm_getDouble_1 (JR/fget @l_gdProjectStrings :WIDTH)))
        (JR/fset this :height (JR/invoke l_jsonObject :jm_getDouble_1 (JR/fget @l_gdProjectStrings :HEIGHT)))
        (JR/fset this :x1 (JR/invoke l_jsonObject :jm_getDouble_1 (JR/fget @l_gdProjectStrings :VIEWPORT_LEFT)))
        (JR/fset this :y1 (JR/invoke l_jsonObject :jm_getDouble_1 (JR/fget @l_gdProjectStrings :VIEWPORT_TOP)))
        (JR/fset this :x2 (JR/invoke l_jsonObject :jm_getDouble_1 (JR/fget @l_gdProjectStrings :VIEWPORT_RIGHT)))
        (JR/fset this :y2 (JR/invoke l_jsonObject :jm_getDouble_1 (JR/fget @l_gdProjectStrings :VIEWPORT_BOTTOM))))
  this)

(defn jnew_1 [p_jsonObject ]
  (let [o (JR/alloc 'GDCamera)] (jinit_1 o p_jsonObject) o))



