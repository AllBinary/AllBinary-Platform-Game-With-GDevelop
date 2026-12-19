# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDExpression/jnew_1 [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/event/GDExpression" "jnew_1" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ./GDStandardEvent :as GDStandardEvent)

# Java class GDForEachEvent
(var jproto nil)
(var jnew_2 nil)

    
(set jnew_2 (fn jnew_2 [_type _jsonObject]
    (var this (JR/constructorTable @{:jclass "GDForEachEvent" :jname "org.allbinary.gdevelop.json.event.builtin.GDForEachEvent" :f_objectsToPickExpression nil :f_objectsToPickSelected false} jproto))
        (JR/initReceiver this GDStandardEvent/jproto GDStandardEvent/jnew_2 _type _jsonObject)
    
    
        (set (this :f_objectsToPickExpression) (GDExpression/jnew_1 ((StringUtil/jm_getInstance) :f_EMPTY_STRING)))
        (set (this :f_objectsToPickSelected) false)
    this))

(set jproto (table/setproto @{:java-type "GDForEachEvent" :java-interfaces [] } GDStandardEvent/jproto))


