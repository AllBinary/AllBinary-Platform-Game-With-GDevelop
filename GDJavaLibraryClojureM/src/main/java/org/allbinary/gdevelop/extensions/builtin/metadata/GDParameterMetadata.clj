;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.metadata

(ns GDParameterMetadata)

(JR/register 'GDParameterMetadata nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :type nil)
  (JR/fdefault this :supplementaryInformation nil)
  (JR/fdefault this :optional false)
  (JR/fdefault this :description nil)
  (JR/fdefault this :codeOnly false)
  (JR/fdefault this :longDescription nil)
  (JR/fdefault this :defaultValue nil)
  (JR/fdefault this :name nil)
    (JR/fset this :longDescription (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
    (JR/fset this :defaultValue (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
    (JR/fset this :name (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
  this)

    
(defn jinit_5 [this p_type p_supplementaryInformation p_optional p_description p_codeOnly]
  (let [ l_type p_type l_supplementaryInformation p_supplementaryInformation l_optional p_optional l_description p_description l_codeOnly p_codeOnly]
    nil (jinitfields this)
        (JR/fset this :type l_type)
        (JR/fset this :supplementaryInformation l_supplementaryInformation)
        (JR/fset this :optional l_optional)
        (JR/fset this :description l_description)
        (JR/fset this :codeOnly l_codeOnly))
  this)

(defn jnew_5 [p_type p_supplementaryInformation p_optional p_description p_codeOnly ]
  (let [o (JR/alloc 'GDParameterMetadata)] (jinit_5 o p_type p_supplementaryInformation p_optional p_description p_codeOnly) o))

    
(defn jm_setLongDescription_1 [this p_longDescription]
  (let [ l_longDescription p_longDescription]
        (JR/fset this :longDescription l_longDescription)
        this))
(JR/signature 'GDParameterMetadata :jm_setLongDescription_1 "Ljava/lang/String;" 'jm_setLongDescription_1)

    
(defn jm_setDefaultValue_1 [this p_defaultValue]
  (let [ l_defaultValue p_defaultValue]
        (JR/fset this :defaultValue l_defaultValue)
        this))
(JR/signature 'GDParameterMetadata :jm_setDefaultValue_1 "Ljava/lang/String;" 'jm_setDefaultValue_1)



