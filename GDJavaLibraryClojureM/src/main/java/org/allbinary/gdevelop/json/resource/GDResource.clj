;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.resource

(ns GDResource)

(JR/register 'GDResource nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :kind nil)
  (JR/fdefault this :name nil)
  (JR/fdefault this :metadata nil)
  (JR/fdefault this :originName nil)
  (JR/fdefault this :originIdentifier nil)
  (JR/fdefault this :userAdded false)
  (JR/fdefault this :fileAsString nil)
  this)

    
(defn jinit_2 [this p_kind p_jsonObject]
  (let [ l_kind p_kind l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil) l_originJSONObject (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :kind l_kind)
        (JR/fset this :name (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :NAME)))
        (JR/fset this :metadata (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :METADATA)))
        (JR/fset this :userAdded (JR/invoke l_jsonObject :jm_getBoolean_1 (JR/fget @l_gdProjectStrings :USER_ADDED)))
        (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :ORIGIN))
            (do
            (vreset! l_originJSONObject (JR/invoke l_jsonObject :jm_getJSONObject_1 (JR/fget @l_gdProjectStrings :ORIGIN)))
            (JR/fset this :originName (JR/invoke @l_originJSONObject :jm_getString_1 (JR/fget @l_gdProjectStrings :NAME)))
            (JR/fset this :originIdentifier (JR/invoke @l_originJSONObject :jm_getString_1 (JR/fget @l_gdProjectStrings :IDENTIFIER))))
            (do
            (JR/fset this :originName (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :NULL_STRING))
            (JR/fset this :originIdentifier (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :NULL_STRING))))
        (JR/fset this :fileAsString (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :FILE))))
  this)

(defn jnew_2 [p_kind p_jsonObject ]
  (let [o (JR/alloc 'GDResource)] (jinit_2 o p_kind p_jsonObject) o))



