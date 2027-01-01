;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.resource

(ns GDAudioResource)

(JR/register 'GDAudioResource 'GDResource '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :preloadAsSound false)
  (JR/fdefault this :preloadAsMusic false)
  this)

    
(defn jinit_2 [this p_kind p_jsonObject]
  (let [ l_kind p_kind l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil)]
        (GDResource/jinit_2 this l_kind l_jsonObject) (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :preloadAsSound (and (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :PRELOAD_AS_SOUND)) (JR/invoke l_jsonObject :jm_getBoolean_1 (JR/fget @l_gdProjectStrings :PRELOAD_AS_SOUND))))
        (JR/fset this :preloadAsMusic (and (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :PRELOAD_AS_MUSIC)) (JR/invoke l_jsonObject :jm_getBoolean_1 (JR/fget @l_gdProjectStrings :PRELOAD_AS_MUSIC)))))
  this)

(defn jnew_2 [p_kind p_jsonObject ]
  (let [o (JR/alloc 'GDAudioResource)] (jinit_2 o p_kind p_jsonObject) o))



