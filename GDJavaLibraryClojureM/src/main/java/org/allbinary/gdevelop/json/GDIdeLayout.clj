;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(ns GDIdeLayout)

(JR/register 'GDIdeLayout nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :editorSettings nil)
  (JR/fdefault this :objectsGroups nil)
  this)

    
(defn jinit_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :editorSettings (GDEditorSettings/jnew_1 (JR/invoke l_jsonObject :jm_getJSONObject_1 (JR/fget @l_gdProjectStrings :EDITOR_SETTINGS))))
        (JR/fset this :objectsGroups (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :OBJECT_GROUPS))))
  this)

(defn jnew_1 [p_jsonObject ]
  (let [o (JR/alloc 'GDIdeLayout)] (jinit_1 o p_jsonObject) o))



