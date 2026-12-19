# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))
(defn- GDInstruction/jnew_1 [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/event/GDInstruction" "jnew_1" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ./GDStandardEvent :as GDStandardEvent)

# Java class GDWhileEvent
(var jproto nil)
(var jnew_2 nil)

    
(set jnew_2 (fn jnew_2 [_type _jsonObject]
    (var this (JR/constructorTable @{:jclass "GDWhileEvent" :jname "org.allbinary.gdevelop.json.event.builtin.GDWhileEvent" :f_whileConditionInstructionList nil :f_infiniteLoopWarning false :f_justCreatedByTheUser false} jproto))
        (JR/initReceiver this GDStandardEvent/jproto GDStandardEvent/jnew_2 _type _jsonObject)
    (put this :f_whileConditionInstructionList (BasicArrayListD/jnew_0))
    
    
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_justCreatedByTheUser) false)
        (set (this :f_infiniteLoopWarning) (JR/invoke _jsonObject :jm_getBoolean (_gdProjectStrings :f_INFINITE_LOOP_WARNING)))
        (var _whileConditionJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_WHILE_CONDITIONS)))
        (var _size (JR/invoke _whileConditionJSONArray :jm_length))
        (var _nextJSONObject nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _nextJSONObject (JR/invoke _whileConditionJSONArray :jm_getJSONObject _index))
            (JR/invoke (this :f_whileConditionInstructionList) :jm_add (GDInstruction/jnew_1 _nextJSONObject)))
                (do (set _index (JR/i32 (+ _index 1))))))
    this))

(set jproto (table/setproto @{:java-type "GDWhileEvent" :java-interfaces [] } GDStandardEvent/jproto))


