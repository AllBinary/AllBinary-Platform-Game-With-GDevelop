;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event.builtin

(ns GDEventTypeFactory)

(JR/register 'GDEventTypeFactory nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDEventTypeFactory/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :COMMENT nil)
  (JR/fdefault this :FOR_EACH nil)
  (JR/fdefault this :FOR_EACH_CHILD nil)
  (JR/fdefault this :GROUP nil)
  (JR/fdefault this :LINK nil)
  (JR/fdefault this :REPEAT nil)
  (JR/fdefault this :STANDARD nil)
  (JR/fdefault this :WHILE nil)
    (JR/fset this :COMMENT "BuiltinCommonInstructions::Comment")
    (JR/fset this :FOR_EACH "BuiltinCommonInstructions::ForEach")
    (JR/fset this :FOR_EACH_CHILD "BuiltinCommonInstructions::ForEachChild")
    (JR/fset this :GROUP "BuiltinCommonInstructions::Group")
    (JR/fset this :LINK "BuiltinCommonInstructions::Link")
    (JR/fset this :REPEAT "BuiltinCommonInstructions::Repeat")
    (JR/fset this :STANDARD "BuiltinCommonInstructions::Standard")
    (JR/fset this :WHILE "BuiltinCommonInstructions::While")
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDEventTypeFactory)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDEventTypeFactory/jstatic_instance)))

    
(defn jm_get_1 [this p_type]
  (let [ l_type p_type](JR/method
        (if (== (JR/invoke l_type :jm_compareTo_1 (JR/fget this :COMMENT)) 0)
            (do
            (JR/jreturn (JR/fget this :COMMENT)))
            (if (== (JR/invoke l_type :jm_compareTo_1 (JR/fget this :FOR_EACH)) 0)
            (do
            (JR/jreturn (JR/fget this :FOR_EACH)))
            (if (or (JR/sequals (JR/fget this :FOR_EACH_CHILD) l_type) (JR/sequals "BuiltinCommonInstructions::ForEachChildVariable" l_type))
            (do
            (JR/jreturn (JR/fget this :FOR_EACH_CHILD)))
            (if (== (JR/invoke l_type :jm_compareTo_1 (JR/fget this :GROUP)) 0)
            (do
            (JR/jreturn (JR/fget this :GROUP)))
            (if (== (JR/invoke l_type :jm_compareTo_1 (JR/fget this :LINK)) 0)
            (do
            (JR/jreturn (JR/fget this :LINK)))
            (if (== (JR/invoke l_type :jm_compareTo_1 (JR/fget this :REPEAT)) 0)
            (do
            (JR/jreturn (JR/fget this :REPEAT)))
            (if (== (JR/invoke l_type :jm_compareTo_1 (JR/fget this :STANDARD)) 0)
            (do
            (JR/jreturn (JR/fget this :STANDARD)))
            (if (== (JR/invoke l_type :jm_compareTo_1 (JR/fget this :WHILE)) 0)
            (do
            (JR/jreturn (JR/fget this :WHILE)))))))))))
        (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :NULL_STRING))))
(JR/signature 'GDEventTypeFactory :jm_get_1 "Ljava/lang/String;" 'jm_get_1)



