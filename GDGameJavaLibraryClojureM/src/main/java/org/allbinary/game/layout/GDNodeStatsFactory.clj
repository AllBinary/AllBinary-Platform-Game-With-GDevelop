;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot 
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.game.layout

(ns GDNodeStatsFactory)

(JR/register 'GDNodeStatsFactory 'BaseGDNodeStats '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (BaseGDNodeStats/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :callCountGDNodeStats nil)
  (JR/fdefault this :callStackGDNodeStats nil)
    (JR/fset this :callCountGDNodeStats (CallCountGDNodeStats/jnew_0))
    (JR/fset this :callStackGDNodeStats (CallStackGDNodeStats/jnew_0))
  this)

(defn jinit_0 [this]
  (BaseGDNodeStats/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDNodeStatsFactory)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDNodeStatsFactory/jstatic_instance)))

    
(defn jm_reset_0 [this]
  (let []
        (JR/invoke (JR/fget this :callCountGDNodeStats) :jm_reset_0)
        (JR/invoke (JR/fget this :callStackGDNodeStats) :jm_reset_0)))

    
(defn jm_push_2 [this p_index p_name]
  (let [ l_index p_index l_name p_name]
        (JR/invoke (JR/fget this :callCountGDNodeStats) :jm_push_2 l_index l_name)
        (JR/invoke (JR/fget this :callStackGDNodeStats) :jm_push_2 l_index l_name)))
(JR/signature 'GDNodeStatsFactory :jm_push_2 "II" 'jm_push_2)

    
(defn jm_log_2 [this p_stringBuilder p_anyType]
  (let [ l_stringBuilder p_stringBuilder l_anyType p_anyType]
        (JR/invoke (JR/fget this :callCountGDNodeStats) :jm_log_1 l_stringBuilder)
        (JR/invoke (JR/fget this :callStackGDNodeStats) :jm_log_2 l_stringBuilder l_anyType)))
(JR/signature 'GDNodeStatsFactory :jm_log_2 "Lorg/allbinary/logic/string/StringMaker;Ljava/lang/Object;" 'jm_log_2)



