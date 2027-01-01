# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- JSONArray/jnew_0 [& args] (JR/call jfile "../../../../org/json/JSONArray" "jnew_0" args))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "./GDProjectStrings" "jm_getInstance" args))
(defn- GDVariable/jnew_1 [& args] (JR/call jfile "./GDVariable" "jnew_1" args))
(defn- GDEffect/jnew_1 [& args] (JR/call jfile "./GDEffect" "jnew_1" args))
(defn- GDBehavior/jnew_1 [& args] (JR/call jfile "./GDBehavior" "jnew_1" args))

# Java class GDObject
(var jproto nil)
(var jnew_2 nil)

    
(set jnew_2 (fn jnew_2 [_type _jsonObject]
    (var this (JR/constructorTable @{:jclass "GDObject" :jname "org.allbinary.gdevelop.json.GDObject" :f_jsonObject nil :f_type nil :f_name nil :f_tags nil :f_variableList nil :f_effectsList nil :f_behaviorContentList nil} jproto))
    
    
    
    
    (put this :f_variableList (BasicArrayListD/jnew_0))
    (put this :f_effectsList (BasicArrayListD/jnew_0))
    (put this :f_behaviorContentList (BasicArrayListD/jnew_0))
        (set (this :f_jsonObject) _jsonObject)
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_type) _type)
        (set (this :f_name) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_NAME)))
        (if (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_TAGS))
            (do
            (set (this :f_tags) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_TAGS))))
            (do
            (set (this :f_tags) ((StringUtil/jm_getInstance) :f_EMPTY_STRING))))
        (var _variableJSONArray (if (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_VARIABLES)) (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_VARIABLES)) (JSONArray/jnew_0)))
        (var _size (JR/invoke _variableJSONArray :jm_length))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size)
                (do
            (JR/invoke (this :f_variableList) :jm_add (GDVariable/jnew_1 (JR/invoke _variableJSONArray :jm_getJSONObject _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (if (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_EFFECTS))
            (do
            (var _effectsJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_EFFECTS)))
            (set _size (JR/invoke _effectsJSONArray :jm_length))
            (do
                (var _index 0)
                (while (< (let [jv _index] jv) _size)
                    (do
                (JR/invoke (this :f_effectsList) :jm_add (GDEffect/jnew_1 (JR/invoke _effectsJSONArray :jm_getJSONObject _index))))
                    (do (set _index (JR/i32 (+ _index 1))))))))
        (var _behaviorsJSONArray (if (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_BEHAVIORS)) (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_BEHAVIORS)) (JSONArray/jnew_0)))
        (set _size (JR/invoke _behaviorsJSONArray :jm_length))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size)
                (do
            (JR/invoke (this :f_behaviorContentList) :jm_add (GDBehavior/jnew_1 (JR/invoke _behaviorsJSONArray :jm_getJSONObject _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
    this))

(set jproto @{:java-type "GDObject" :java-interfaces [] })


