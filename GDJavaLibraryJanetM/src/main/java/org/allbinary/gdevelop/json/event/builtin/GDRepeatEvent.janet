# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))
(defn- GDExpression/jnew_1 [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/event/GDExpression" "jnew_1" args))
(import ./GDStandardEvent :as GDStandardEvent)

# Java class GDRepeatEvent
(var jproto nil)
(var jnew_2 nil)

    
(set jnew_2 (fn jnew_2 [_type _jsonObject]
    (var this (JR/constructorTable @{:jclass "GDRepeatEvent" :jname "org.allbinary.gdevelop.json.event.builtin.GDRepeatEvent" :f_repeatNumberExpression nil :f_repeatNumberExpressionSelected false} jproto))
        (JR/initReceiver this GDStandardEvent/jproto GDStandardEvent/jnew_2 _type _jsonObject)
    
    (put this :f_repeatNumberExpressionSelected false)
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_repeatNumberExpression) (GDExpression/jnew_1 (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_REPEAT_EXPRESSION))))
    this))

(set jproto (table/setproto @{:java-type "GDRepeatEvent" :java-interfaces [] } GDStandardEvent/jproto))


