# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ABHashMap/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/ABHashMap" "jnew_0" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ../../../../java/lang/Double :as Double)
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "./GDProjectStrings" "jm_getInstance" args))
(defn- GDVariable/jnew_1 [& args] (JR/call jfile "./GDVariable" "jnew_1" args))

# Java class GDInitialInstance
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_jsonObject]
    (var this (JR/constructorTable @{:jclass "GDInitialInstance" :jname "org.allbinary.gdevelop.json.GDInitialInstance" :f_numberPropertiesMap nil :f_stringPropertiesMap nil :f_name nil :f_x 0.0 :f_y 0.0 :f_angle 0.0 :f_zOrder 0 :f_layer nil :f_personalizedSize false :f_width 0.0 :f_height 0.0 :f_initialVariableList nil :f_persistentUuid nil} jproto))
    (put this :f_numberPropertiesMap (ABHashMap/jnew_0))
    (put this :f_stringPropertiesMap (ABHashMap/jnew_0))
    
    
    
    
    
    
    
    
    
    (put this :f_initialVariableList (BasicArrayListD/jnew_0))
    
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_name) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_NAME)))
        (set (this :f_x) (JR/invoke _jsonObject :jm_getDouble (_gdProjectStrings :f_X)))
        (set (this :f_y) (JR/invoke _jsonObject :jm_getDouble (_gdProjectStrings :f_Y)))
        (set (this :f_angle) (JR/invoke _jsonObject :jm_getDouble (_gdProjectStrings :f_ANGLE)))
        (set (this :f_zOrder) (JR/invoke _jsonObject :jm_getInt (_gdProjectStrings :f_Z_ORDER)))
        (set (this :f_personalizedSize) (JR/invoke _jsonObject :jm_getBoolean (_gdProjectStrings :f_CUSTOM_SIZE)))
        (set (this :f_layer) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_LAYER)))
        (set (this :f_width) (if (or (this :f_personalizedSize) (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_WIDTH))) (JR/invoke _jsonObject :jm_getDouble (_gdProjectStrings :f_WIDTH)) 0))
        (set (this :f_height) (if (or (this :f_personalizedSize) (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_HEIGHT))) (JR/invoke _jsonObject :jm_getDouble (_gdProjectStrings :f_HEIGHT)) 0))
        (set (this :f_persistentUuid) (if (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_PERSISTED_UUID)) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_PERSISTED_UUID)) ""))
        (var _numberPropertiesJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_NUMBER_PROPERTIES)))
        (var _size (JR/invoke _numberPropertiesJSONArray :jm_length))
        (var _nextJSONObject nil)
        (var _name nil)
        (var _valueAsDouble nil)
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size)
                (do
            (set _nextJSONObject (JR/invoke _numberPropertiesJSONArray :jm_getJSONObject _index))
            (set _name (JR/invoke _nextJSONObject :jm_getString (_gdProjectStrings :f_NAME)))
            (set _valueAsDouble (JR/invoke _nextJSONObject :jm_getDouble (_gdProjectStrings :f_VALUE)))
            (JR/invoke (this :f_numberPropertiesMap) :jm_put _name _valueAsDouble))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _stringPropertiesJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_STRING_PROPERTIES)))
        (set _size (JR/invoke _stringPropertiesJSONArray :jm_length))
        (var _value nil)
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size)
                (do
            (set _nextJSONObject (JR/invoke _stringPropertiesJSONArray :jm_getJSONObject _index))
            (set _name (JR/invoke _nextJSONObject :jm_getString (_gdProjectStrings :f_NAME)))
            (set _value (JR/invoke _nextJSONObject :jm_getString (_gdProjectStrings :f_VALUE)))
            (JR/invoke (this :f_stringPropertiesMap) :jm_put _name _value))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _variableJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_INITIAL_VARIABLE)))
        (set _size (JR/invoke _variableJSONArray :jm_length))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size)
                (do
            (JR/invoke (this :f_initialVariableList) :jm_add (GDVariable/jnew_1 (JR/invoke _variableJSONArray :jm_getJSONObject _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
    this))

(set jproto @{:java-type "GDInitialInstance" :java-interfaces [] })


