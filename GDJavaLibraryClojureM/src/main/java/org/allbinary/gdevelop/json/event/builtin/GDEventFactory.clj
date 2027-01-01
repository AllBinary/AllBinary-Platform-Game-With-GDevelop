;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event.builtin

(ns GDEventFactory)

(JR/register 'GDEventFactory nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDEventFactory/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDEventFactory)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDEventFactory/jstatic_instance)))

    
(defn jm_create_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil) l_eventTypeFactory (volatile! nil) l_type (volatile! nil)](JR/method
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (vreset! l_eventTypeFactory (JR/scall 'GDEventTypeFactory :jm_getInstance_0))
        (vreset! l_type (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :TYPE)))
        (if (JR/sequals "BuiltinCommonInstructions::JsCode" @l_type)
            (do
            (JR/jreturn (GDEvent/jnew_2 @l_type l_jsonObject))))
        (vreset! l_type (JR/invoke @l_eventTypeFactory :jm_get_1 @l_type))
        (if (JR/eq @l_type (JR/fget @l_eventTypeFactory :COMMENT))
            (do
            (JR/jreturn (GDCommentEvent/jnew_2 @l_type l_jsonObject)))
            (if (JR/eq @l_type (JR/fget @l_eventTypeFactory :FOR_EACH))
            (do
            (JR/jreturn (GDForEachEvent/jnew_2 @l_type l_jsonObject)))
            (if (JR/eq @l_type (JR/fget @l_eventTypeFactory :FOR_EACH_CHILD))
            (do
            (JR/jreturn (GDForEachChildVariableEvent/jnew_2 @l_type l_jsonObject)))
            (if (JR/eq @l_type (JR/fget @l_eventTypeFactory :GROUP))
            (do
            (JR/jreturn (GDGroupEvent/jnew_2 @l_type l_jsonObject)))
            (if (JR/eq @l_type (JR/fget @l_eventTypeFactory :LINK))
            (do
            (JR/jreturn (GDLinkEvent/jnew_2 @l_type l_jsonObject)))
            (if (JR/eq @l_type (JR/fget @l_eventTypeFactory :REPEAT))
            (do
            (JR/jreturn (GDRepeatEvent/jnew_2 @l_type l_jsonObject)))
            (if (JR/eq @l_type (JR/fget @l_eventTypeFactory :STANDARD))
            (do
            (JR/jreturn (GDStandardEvent/jnew_2 @l_type l_jsonObject)))
            (if (JR/eq @l_type (JR/fget @l_eventTypeFactory :WHILE))
            (do
            (JR/jreturn (GDWhileEvent/jnew_2 @l_type l_jsonObject)))))))))))
        (JR/sget 'GDEvent "NULL_GDEVENT"))))
(JR/signature 'GDEventFactory :jm_create_1 "Lorg/json/JSONObject;" 'jm_create_1)



