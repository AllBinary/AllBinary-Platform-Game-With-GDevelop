# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))
(import ../../../../../../org/allbinary/gdevelop/json/event/GDEvent :as GDEvent)
(defn- GDExpression/jnew_1 [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/event/GDExpression" "jnew_1" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GDEventFactory/jm_getInstance [& args] (JR/call jfile "./GDEventFactory" "jm_getInstance" args))

# Java class GDGroupEvent
(var jproto nil)
(var jnew_2 nil)

    
(set jnew_2 (fn jnew_2 [_type _jsonObject]
    (var this (JR/constructorTable @{:jclass "GDGroupEvent" :jname "org.allbinary.gdevelop.json.event.builtin.GDGroupEvent" :f_name nil :f_source nil :f_creationTime 0 :f_colorR 0 :f_colorG 0 :f_colorB 0 :f_parametersExpressionList nil :f_eventList nil} jproto))
        (JR/initReceiver this GDEvent/jproto GDEvent/jnew_2 _type _jsonObject)
    
    
    
    
    
    
    (put this :f_parametersExpressionList (BasicArrayListD/jnew_0))
    (put this :f_eventList (BasicArrayListD/jnew_0))
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (var _eventFactory (GDEventFactory/jm_getInstance))
        (set (this :f_name) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_NAME)))
        (set (this :f_source) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_SOURCE)))
        (set (this :f_creationTime) (JR/invoke _jsonObject :jm_getInt (_gdProjectStrings :f_CREATION_TIME)))
        (set (this :f_colorR) (JR/invoke _jsonObject :jm_getInt (_gdProjectStrings :f_COLOR_R)))
        (set (this :f_colorG) (JR/invoke _jsonObject :jm_getInt (_gdProjectStrings :f_COLOR_G)))
        (set (this :f_colorB) (JR/invoke _jsonObject :jm_getInt (_gdProjectStrings :f_COLOR_B)))
        (var _expressionJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_PARAMETERS)))
        (var _size (JR/invoke _expressionJSONArray :jm_length))
        (var _nextJSONObject nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke (this :f_parametersExpressionList) :jm_add (GDExpression/jnew_1 (JR/invoke _expressionJSONArray :jm_getString _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _eventJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_EVENTS)))
        (set _size (JR/invoke _eventJSONArray :jm_length))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _nextJSONObject (JR/invoke _eventJSONArray :jm_getJSONObject _index))
            (JR/invoke (this :f_eventList) :jm_add (JR/invoke _eventFactory :jm_create _nextJSONObject)))
                (do (set _index (JR/i32 (+ _index 1))))))
    this))

(set jproto (table/setproto @{:java-type "GDGroupEvent" :java-interfaces [] } GDEvent/jproto))


