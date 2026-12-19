# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDEvent/jstatic_NULL_GDEVENT [& args] (JR/call jfile "../../../../org/allbinary/gdevelop/json/event/GDEvent" "jstatic_NULL_GDEVENT" args))
(defn- GDEventFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/gdevelop/json/event/builtin/GDEventFactory" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- BasicColorUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "./GDProjectStrings" "jm_getInstance" args))
(defn- GDObjectFactory/jm_getInstance [& args] (JR/call jfile "./GDObjectFactory" "jm_getInstance" args))
(defn- GDInitialInstance/jnew_1 [& args] (JR/call jfile "./GDInitialInstance" "jnew_1" args))
(defn- GDVariable/jnew_1 [& args] (JR/call jfile "./GDVariable" "jnew_1" args))
(defn- GDLayer/jnew_1 [& args] (JR/call jfile "./GDLayer" "jnew_1" args))
(defn- GDBehavior/jnew_1 [& args] (JR/call jfile "./GDBehavior" "jnew_1" args))

# Java class GDLayout
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_jsonObject]
    (var this (JR/constructorTable @{:jclass "GDLayout" :jname "org.allbinary.gdevelop.json.GDLayout" :f_logUtil nil :f_name nil :f_basicColor nil :f_title nil :f_standardSortMethod false :f_stopSoundsOnStartup false :f_disableInputWhenNotFocused false :f_objectList nil :f_initialInstanceList nil :f_layerList nil :f_variableList nil :f_behaviorContentList nil :f_eventList nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
    
    
    
    
    (put this :f_objectList (BasicArrayListD/jnew_0))
    (put this :f_initialInstanceList (BasicArrayListD/jnew_0))
    (put this :f_layerList (BasicArrayListD/jnew_0))
    (put this :f_variableList (BasicArrayListD/jnew_0))
    (put this :f_behaviorContentList (BasicArrayListD/jnew_0))
    (put this :f_eventList (BasicArrayListD/jnew_0))
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_name) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_NAME)))
        (set (this :f_basicColor) (JR/invoke (BasicColorFactory/jm_getInstance) :jm_createInstanceARGB ((BasicColorUtil/jm_getInstance) :f_ALPHA) (JR/invoke _jsonObject :jm_getInt (_gdProjectStrings :f_R)) (JR/invoke _jsonObject :jm_getInt (_gdProjectStrings :f_G_V)) (JR/invoke _jsonObject :jm_getInt (_gdProjectStrings :f_B)) (this :f_name)))
        (if (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_TITLE))
            (do
            (set (this :f_title) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_TITLE))))
            (do
            (set (this :f_title) ((StringUtil/jm_getInstance) :f_EMPTY_STRING))))
        (set (this :f_standardSortMethod) (JR/invoke _jsonObject :jm_getBoolean (_gdProjectStrings :f_STANDARD_SORT_METHOD)))
        (set (this :f_stopSoundsOnStartup) (JR/invoke _jsonObject :jm_getBoolean (_gdProjectStrings :f_STOP_SOUNDS_ON_STARTUP)))
        (set (this :f_disableInputWhenNotFocused) (JR/invoke _jsonObject :jm_getBoolean (_gdProjectStrings :f_DISABLE_INPUT_WHEN_NOT_FOCUSED)))
        (var _objectFactory (GDObjectFactory/jm_getInstance))
        (var _objectJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_OBJECTS)))
        (var _size (JR/invoke _objectJSONArray :jm_length))
        (var _nextJSONObject nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _nextJSONObject (JR/invoke _objectJSONArray :jm_getJSONObject _index))
            (JR/invoke (this :f_objectList) :jm_add (JR/invoke _objectFactory :jm_create _nextJSONObject)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _initialInstancesJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_INSTANCES)))
        (set _size (JR/invoke _initialInstancesJSONArray :jm_length))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _nextJSONObject (JR/invoke _initialInstancesJSONArray :jm_getJSONObject _index))
            (JR/invoke (this :f_initialInstanceList) :jm_add (GDInitialInstance/jnew_1 _nextJSONObject)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _variableJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_VARIABLES)))
        (set _size (JR/invoke _variableJSONArray :jm_length))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke (this :f_variableList) :jm_add (GDVariable/jnew_1 (JR/invoke _variableJSONArray :jm_getJSONObject _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _layersJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_LAYERS)))
        (set _size (JR/invoke _layersJSONArray :jm_length))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _nextJSONObject (JR/invoke _layersJSONArray :jm_getJSONObject _index))
            (JR/invoke (this :f_layerList) :jm_add (GDLayer/jnew_1 _nextJSONObject)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _behaviorsJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_BEHAVIORS_SHARED_DATA)))
        (set _size (JR/invoke _behaviorsJSONArray :jm_length))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _nextJSONObject (JR/invoke _behaviorsJSONArray :jm_getJSONObject _index))
            (JR/invoke (this :f_behaviorContentList) :jm_add (GDBehavior/jnew_1 _nextJSONObject)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _eventFactory (GDEventFactory/jm_getInstance))
        (var _eventJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_EVENTS)))
        (set _size (JR/invoke _eventJSONArray :jm_length))
        (var _event nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _event (JR/invoke _eventFactory :jm_create (JR/invoke _eventJSONArray :jm_getJSONObject _index)))
            (if (not= _event (GDEvent/jstatic_NULL_GDEVENT))
                (do
                (JR/invoke (this :f_eventList) :jm_add _event))
                (do
                (var _commonStrings (CommonStrings/jm_getInstance))
                (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_CONSTRUCTOR) (JR/newException "Exception")))))
                (do (set _index (JR/i32 (+ _index 1))))))
    this))

(set jproto @{:java-type "GDLayout" :java-interfaces [] })


