# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- ABHashMap/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/ABHashMap" "jnew_0" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "./GDProjectStrings" "jm_getInstance" args))
(defn- GDTypeFactory/jm_getInstance [& args] (JR/call jfile "./GDTypeFactory" "jm_getInstance" args))

# Java class GDVariable
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_jsonObject]
    (var this (JR/constructorTable @{:jclass "GDVariable" :jname "org.allbinary.gdevelop.json.GDVariable" :f_type nil :f_string nil :f_value 0.0 :f_boolValue false :f_childVariableMap nil :f_childVariableList nil} jproto))
    
    
    
    
    (put this :f_childVariableMap (ABHashMap/jnew_0))
    (put this :f_childVariableList (BasicArrayListD/jnew_0))
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (var _typeFactory (GDTypeFactory/jm_getInstance))
        (set (this :f_type) (JR/invoke _typeFactory :jm_get (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_TYPE))))
        (var _string nil)
        (var _value 0.0)
        (var _boolValue false)
        (if (JR/invoke _typeFactory :jm_isPrimitive (this :f_type))
            (do
            (if (= (this :f_type) (_typeFactory :f_STRING))
                (do
                (set _string (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_VALUE)))
                (set _value 0)
                (set _boolValue false))
                (if (= (this :f_type) (_typeFactory :f_NUMBER))
                (do
                (set _string ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
                (set _value (JR/invoke _jsonObject :jm_getDouble (_gdProjectStrings :f_VALUE)))
                (set _boolValue false))
                (if (= (this :f_type) (_typeFactory :f_BOOLEAN))
                (do
                (set _string ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
                (set _value 0)
                (set _boolValue (JR/invoke _jsonObject :jm_getBoolean (_gdProjectStrings :f_VALUE))))
                (do
                (set _string ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
                (set _value 0)
                (set _boolValue false))))))
            (do
            (set _string ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
            (set _value 0)
            (set _boolValue false)
            (if (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_CHILDREN))
                (do
                (var _variableJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_CHILDREN)))
                (var _size (JR/invoke _variableJSONArray :jm_length))
                (var _childJSONObject nil)
                (do
                    (var _index 0)
                    (while (< _index _size)
                        (do
                    (set _childJSONObject (JR/invoke _variableJSONArray :jm_getJSONObject _index))
                    (if (= (this :f_type) (_typeFactory :f_STRUCTURE))
                        (do
                        (JR/invoke (this :f_childVariableMap) :jm_put (JR/invoke _childJSONObject :jm_getString (_gdProjectStrings :f_NAME)) (jnew_1 _childJSONObject)))
                        (if (= (this :f_type) (_typeFactory :f_ARRAY))
                        (do
                        (JR/invoke (this :f_childVariableList) :jm_add (jnew_1 _childJSONObject))))))
                        (do (set _index (JR/i32 (+ _index 1))))))))))
        (set (this :f_string) _string)
        (set (this :f_value) _value)
        (set (this :f_boolValue) _boolValue)
    this))

(set jproto @{:java-type "GDVariable" :java-interfaces [] })


