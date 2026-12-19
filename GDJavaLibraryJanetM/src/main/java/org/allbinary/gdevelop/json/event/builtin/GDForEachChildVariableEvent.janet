# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))
(import ./GDStandardEvent :as GDStandardEvent)

# Java class GDForEachChildVariableEvent
(var jproto nil)
(var jnew_2 nil)

    
(set jnew_2 (fn jnew_2 [_type _jsonObject]
    (var this (JR/constructorTable @{:jclass "GDForEachChildVariableEvent" :jname "org.allbinary.gdevelop.json.event.builtin.GDForEachChildVariableEvent" :f_valueIteratorVariableName nil :f_keyIteratorVariableName nil :f_iterableVariableName nil} jproto))
        (JR/initReceiver this GDStandardEvent/jproto GDStandardEvent/jnew_2 _type _jsonObject)
    
    
    
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_valueIteratorVariableName) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_VALUE_ITERATOR_VARIABLE_NAME)))
        (set (this :f_keyIteratorVariableName) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_KEY_ITERATOR_VARIABLE_NAME)))
        (set (this :f_iterableVariableName) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_ITERABLE_VARIABLE_NAME)))
    this))

(set jproto (table/setproto @{:java-type "GDForEachChildVariableEvent" :java-interfaces [] } GDStandardEvent/jproto))


