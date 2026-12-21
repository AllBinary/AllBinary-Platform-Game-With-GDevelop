;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(ns GDTypeFactory)

(JR/register 'GDTypeFactory nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDTypeFactory/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :STRING nil)
  (JR/fdefault this :NUMBER nil)
  (JR/fdefault this :BOOLEAN nil)
  (JR/fdefault this :STRUCTURE nil)
  (JR/fdefault this :ARRAY nil)
    (JR/fset this :STRING "String")
    (JR/fset this :NUMBER "Number")
    (JR/fset this :BOOLEAN "Boolean")
    (JR/fset this :STRUCTURE "Structure")
    (JR/fset this :ARRAY "Array")
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDTypeFactory)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDTypeFactory/jstatic_instance)))

    
(defn jm_get_1 [this p_type]
  (let [ l_type p_type](JR/method
        (if (JR/eq (JR/invoke (JR/fget this :STRING) :jm_compareTo_1 l_type) 0)
            (do
            (JR/jreturn (JR/fget this :STRING)))
            (if (JR/eq (JR/invoke (JR/fget this :NUMBER) :jm_compareTo_1 l_type) 0)
            (do
            (JR/jreturn (JR/fget this :NUMBER)))
            (if (JR/eq (JR/invoke (JR/fget this :BOOLEAN) :jm_compareTo_1 l_type) 0)
            (do
            (JR/jreturn (JR/fget this :BOOLEAN)))
            (if (JR/eq (JR/invoke (JR/fget this :STRUCTURE) :jm_compareTo_1 l_type) 0)
            (do
            (JR/jreturn (JR/fget this :STRUCTURE)))
            (if (JR/eq (JR/invoke (JR/fget this :ARRAY) :jm_compareTo_1 l_type) 0)
            (do
            (JR/jreturn (JR/fget this :ARRAY))))))))
        (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :NULL_STRING))))
(JR/signature 'GDTypeFactory :jm_get_1 "Ljava/lang/String;" 'jm_get_1)

    
(defn jm_isPrimitive_1 [this p_type]
  (let [ l_type p_type](JR/method
        (if (JR/eq (JR/fget this :STRING) l_type)
            (do
            (JR/jreturn true))
            (if (JR/eq (JR/fget this :NUMBER) l_type)
            (do
            (JR/jreturn true))
            (if (JR/eq (JR/fget this :BOOLEAN) l_type)
            (do
            (JR/jreturn true)))))
        false)))
(JR/signature 'GDTypeFactory :jm_isPrimitive_1 "Ljava/lang/String;" 'jm_isPrimitive_1)



