# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))
(defn- GDEvent/jnew_2 [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/event/GDEvent" "jnew_2" args))
(defn- GDEvent/jstatic_NULL_GDEVENT [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/event/GDEvent" "jstatic_NULL_GDEVENT" args))
(defn- GDEventTypeFactory/jm_getInstance [& args] (JR/call jfile "./GDEventTypeFactory" "jm_getInstance" args))
(defn- GDWhileEvent/jnew_2 [& args] (JR/call jfile "./GDWhileEvent" "jnew_2" args))
(defn- GDStandardEvent/jnew_2 [& args] (JR/call jfile "./GDStandardEvent" "jnew_2" args))
(defn- GDRepeatEvent/jnew_2 [& args] (JR/call jfile "./GDRepeatEvent" "jnew_2" args))
(defn- GDLinkEvent/jnew_2 [& args] (JR/call jfile "./GDLinkEvent" "jnew_2" args))
(defn- GDGroupEvent/jnew_2 [& args] (JR/call jfile "./GDGroupEvent" "jnew_2" args))
(defn- GDForEachChildVariableEvent/jnew_2 [& args] (JR/call jfile "./GDForEachChildVariableEvent" "jnew_2" args))
(defn- GDForEachEvent/jnew_2 [& args] (JR/call jfile "./GDForEachEvent" "jnew_2" args))
(defn- GDCommentEvent/jnew_2 [& args] (JR/call jfile "./GDCommentEvent" "jnew_2" args))

# Java class GDEventFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_create nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDEventFactory" :jname "org.allbinary.gdevelop.json.event.builtin.GDEventFactory"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_create (fn jm_create [this _jsonObject]
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (var _eventTypeFactory (GDEventTypeFactory/jm_getInstance))
        (var _type (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_TYPE)))
        (if (= "BuiltinCommonInstructions::JsCode" _type)
            (do
            (break (GDEvent/jnew_2 _type _jsonObject))))
        (set _type (JR/invoke _eventTypeFactory :jm_get _type))
        (if (= _type (_eventTypeFactory :f_COMMENT))
            (do
            (break (GDCommentEvent/jnew_2 _type _jsonObject)))
            (if (= _type (_eventTypeFactory :f_FOR_EACH))
            (do
            (break (GDForEachEvent/jnew_2 _type _jsonObject)))
            (if (= _type (_eventTypeFactory :f_FOR_EACH_CHILD))
            (do
            (break (GDForEachChildVariableEvent/jnew_2 _type _jsonObject)))
            (if (= _type (_eventTypeFactory :f_GROUP))
            (do
            (break (GDGroupEvent/jnew_2 _type _jsonObject)))
            (if (= _type (_eventTypeFactory :f_LINK))
            (do
            (break (GDLinkEvent/jnew_2 _type _jsonObject)))
            (if (= _type (_eventTypeFactory :f_REPEAT))
            (do
            (break (GDRepeatEvent/jnew_2 _type _jsonObject)))
            (if (= _type (_eventTypeFactory :f_STANDARD))
            (do
            (break (GDStandardEvent/jnew_2 _type _jsonObject)))
            (if (= _type (_eventTypeFactory :f_WHILE))
            (do
            (break (GDWhileEvent/jnew_2 _type _jsonObject)))))))))))
        (break (GDEvent/jstatic_NULL_GDEVENT))))

(set jproto @{:java-type "GDEventFactory" :java-interfaces [] :jm_create jm_create :types_jm_create_1 ["Any" "JSONObject" ]  :jm_create_1 jm_create})


