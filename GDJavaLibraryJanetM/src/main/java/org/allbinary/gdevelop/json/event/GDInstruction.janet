# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GDExpression/jnew_1 [& args] (JR/call jfile "./GDExpression" "jnew_1" args))

# Java class GDInstruction
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_jsonObject]
    (var this (JR/constructorTable @{:jclass "GDInstruction" :jname "org.allbinary.gdevelop.json.event.GDInstruction" :f_typeValue nil :f_parametersExpressionList nil} jproto))
    
    (put this :f_parametersExpressionList (BasicArrayListD/jnew_0))
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (var _typeJSONObject (JR/invoke _jsonObject :jm_getJSONObject (_gdProjectStrings :f_TYPE)))
        (set (this :f_typeValue) (JR/invoke _typeJSONObject :jm_getString (_gdProjectStrings :f_VALUE)))
        (var _expressionJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_PARAMETERS)))
        (var _size (JR/invoke _expressionJSONArray :jm_length))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke (this :f_parametersExpressionList) :jm_add (GDExpression/jnew_1 (JR/invoke _expressionJSONArray :jm_getString _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
    this))

(set jproto @{:java-type "GDInstruction" :java-interfaces [] })


