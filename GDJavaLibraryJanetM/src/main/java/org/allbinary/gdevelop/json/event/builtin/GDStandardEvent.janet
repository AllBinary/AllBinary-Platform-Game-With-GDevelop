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
(defn- GDInstruction/jnew_1 [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/event/GDInstruction" "jnew_1" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GDEventFactory/jm_getInstance [& args] (JR/call jfile "./GDEventFactory" "jm_getInstance" args))

# Java class GDStandardEvent
(var jproto nil)
(var jnew_2 nil)

    
(set jnew_2 (fn jnew_2 [_type _jsonObject]
    (var this (JR/constructorTable @{:jclass "GDStandardEvent" :jname "org.allbinary.gdevelop.json.event.builtin.GDStandardEvent" :f_conditionList nil :f_actionList nil :f_eventList nil} jproto))
        (JR/initReceiver this GDEvent/jproto GDEvent/jnew_2 _type _jsonObject)
    (put this :f_conditionList (BasicArrayListD/jnew_0))
    (put this :f_actionList (BasicArrayListD/jnew_0))
    (put this :f_eventList (BasicArrayListD/jnew_0))
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (var _eventFactory (GDEventFactory/jm_getInstance))
        (var _conditionJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_CONDITIIONS)))
        (var _size (JR/invoke _conditionJSONArray :jm_length))
        (var _nextJSONObject nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _nextJSONObject (JR/invoke _conditionJSONArray :jm_getJSONObject _index))
            (JR/invoke (this :f_conditionList) :jm_add (GDInstruction/jnew_1 _nextJSONObject)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _actionJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_ACTIONS)))
        (set _size (JR/invoke _actionJSONArray :jm_length))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _nextJSONObject (JR/invoke _actionJSONArray :jm_getJSONObject _index))
            (JR/invoke (this :f_actionList) :jm_add (GDInstruction/jnew_1 _nextJSONObject)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (if (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_EVENTS))
            (do
            (var _eventJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_EVENTS)))
            (set _size (JR/invoke _eventJSONArray :jm_length))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (set _nextJSONObject (JR/invoke _eventJSONArray :jm_getJSONObject _index))
                (JR/invoke (this :f_eventList) :jm_add (JR/invoke _eventFactory :jm_create _nextJSONObject)))
                    (do (set _index (JR/i32 (+ _index 1))))))))
    this))

(set jproto (table/setproto @{:java-type "GDStandardEvent" :java-interfaces [] } GDEvent/jproto))


