;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.game.layer.special

(ns GDConditionWithGroupActions)

(JR/register 'GDConditionWithGroupActions nil '[])

(def jsv_NULL_GD_CONDITION_WITH_GROUP_ACTIONS (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS [] (JR/ensure-init jclinit-state jclinit) @jsv_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
(defn jstatic_set_NULL_GD_CONDITION_WITH_GROUP_ACTIONS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NULL_GD_CONDITION_WITH_GROUP_ACTIONS v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_NULL_GD_CONDITION_WITH_GROUP_ACTIONS (GDConditionWithGroupActions/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :groupWithActionsList nil)
  (JR/fdefault this :actionForGroupsList nil)
    (JR/fset this :groupWithActionsList (BasicArrayListD/jnew_0))
    (JR/fset this :actionForGroupsList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDConditionWithGroupActions)] (jinit_0 o) o))

    
(defn jm_append_1 [this p_stringBuilder]
  (let [ l_stringBuilder p_stringBuilder l_size (volatile! nil) l_index (volatile! nil)]
        (JR/invoke l_stringBuilder :jm_append_1 "GDConditionWithGroupActions: ")
        (vreset! l_size (JR/invoke (JR/fget this :groupWithActionsList) :jm_size_0))
        (JR/invoke l_stringBuilder :jm_appendint_1 @l_size)
        (JR/invoke l_stringBuilder :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :SPACE))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke l_stringBuilder :jm_append_1 (JR/to-string-of (JR/invoke (JR/fget this :groupWithActionsList) :jm_get_1 @l_index)))))))
(JR/signature 'GDConditionWithGroupActions :jm_append_1 "Lorg/allbinary/logic/string/StringMaker;" 'jm_append_1)



