# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- Rectangle/jnew_3 [& args] (JR/call jfile "../../../../org/allbinary/graphics/Rectangle" "jnew_3" args))
(defn- RectangleFactory/jstatic_SINGLETON [& args] (JR/call jfile "../../../../org/allbinary/graphics/RectangleFactory" "jstatic_SINGLETON" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GDIde/jnew_0 [& args] (JR/call jfile "./GDIde" "jnew_0" args))
(defn- GDResourcesManager/jnew_1 [& args] (JR/call jfile "./GDResourcesManager" "jnew_1" args))
(defn- GDResourcesManager/jstatic_NULL_GDRESOURCEMANAGER [& args] (JR/call jfile "./GDResourcesManager" "jstatic_NULL_GDRESOURCEMANAGER" args))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "./GDProjectStrings" "jm_getInstance" args))
(defn- GDObjectFactory/jm_getInstance [& args] (JR/call jfile "./GDObjectFactory" "jm_getInstance" args))
(defn- GDVariable/jnew_1 [& args] (JR/call jfile "./GDVariable" "jnew_1" args))
(defn- GDLayout/jnew_1 [& args] (JR/call jfile "./GDLayout" "jnew_1" args))
(defn- GDExternalLayout/jnew_1 [& args] (JR/call jfile "./GDExternalLayout" "jnew_1" args))

# Java class GDProject
(var jproto nil)
(var jnew_0 nil)
(var jm_load nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDProject" :jname "org.allbinary.gdevelop.json.GDProject" :f_logUtil nil :f_LOAD nil :f_OBJECTS nil :f_VARIABLES nil :f_LAYOUTS nil :f_EXTERNAL_LAYOUT nil :f_gdIde nil :f_packageName nil :f_name nil :f_version nil :f_gameResolutionSize nil :f_maxFPS 0 :f_minFPS 0 :f_verticalSyncActivatedByDefault false :f_scaleMode nil :f_adaptGameResolutionAtRuntime false :f_sizeOnStartupMode nil :f_projectUuid nil :f_resourcesManager nil :f_objectList nil :f_variableList nil :f_layoutList nil :f_externalLayoutList nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_LOAD "load")
    (put this :f_OBJECTS "GDObjects: ")
    (put this :f_VARIABLES "GDVariables: ")
    (put this :f_LAYOUTS "GDLayouts: ")
    (put this :f_EXTERNAL_LAYOUT "GDExternalLayouts: ")
    (put this :f_gdIde (GDIde/jnew_0))
    (put this :f_packageName ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_name ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_version ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_gameResolutionSize (RectangleFactory/jstatic_SINGLETON))
    
    
    
    (put this :f_scaleMode ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    
    (put this :f_sizeOnStartupMode ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_projectUuid ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_resourcesManager (GDResourcesManager/jstatic_NULL_GDRESOURCEMANAGER))
    (put this :f_objectList (BasicArrayListD/jnew_0))
    (put this :f_variableList (BasicArrayListD/jnew_0))
    (put this :f_layoutList (BasicArrayListD/jnew_0))
    (put this :f_externalLayoutList (BasicArrayListD/jnew_0))
    this))

    
(set jm_load (fn jm_load [this _gameAsConfiguration]
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (JR/invoke (this :f_gdIde) :jm_load _gameAsConfiguration)
        (var _properties (JR/invoke _gameAsConfiguration :jm_getJSONObject (_gdProjectStrings :f_PROPERTIES)))
        (set (this :f_packageName) (JR/invoke _properties :jm_getString (_gdProjectStrings :f_PACKAGE_NAME)))
        (set (this :f_name) (JR/invoke _properties :jm_getString (_gdProjectStrings :f_NAME)))
        (set (this :f_version) (JR/invoke _properties :jm_getString (_gdProjectStrings :f_VERSION)))
        (var _width (JR/invoke _properties :jm_getInt (_gdProjectStrings :f_WINDOW_WIDTH)))
        (var _height (JR/invoke _properties :jm_getInt (_gdProjectStrings :f_WINDOW_HEIGHT)))
        (set (this :f_gameResolutionSize) (Rectangle/jnew_3 ((PointFactory/jm_getInstance) :f_ZERO_ZERO) _width _height))
        (set (this :f_maxFPS) (JR/invoke _properties :jm_getInt (_gdProjectStrings :f_MAX_FPS)))
        (set (this :f_minFPS) (JR/invoke _properties :jm_getInt (_gdProjectStrings :f_MIN_FPS)))
        (set (this :f_verticalSyncActivatedByDefault) (JR/invoke _properties :jm_getBoolean (_gdProjectStrings :f_VERTICAL_SYNC)))
        (set (this :f_scaleMode) (JR/invoke _properties :jm_getString (_gdProjectStrings :f_SCALE_MODE)))
        (set (this :f_adaptGameResolutionAtRuntime) (and (JR/invoke _properties :jm_has (_gdProjectStrings :f_ADAPT_GAME_RESOLUTION_AT_RUNTIME)) (JR/invoke _properties :jm_getBoolean (_gdProjectStrings :f_ADAPT_GAME_RESOLUTION_AT_RUNTIME))))
        (set (this :f_sizeOnStartupMode) (JR/invoke _properties :jm_getString (_gdProjectStrings :f_SIZE_ON_STARTUP_MODE)))
        (set (this :f_projectUuid) (if (JR/invoke _properties :jm_has (_gdProjectStrings :f_PROJECT_UUID)) (JR/invoke _properties :jm_getString (_gdProjectStrings :f_PROJECT_UUID)) ((StringUtil/jm_getInstance) :f_EMPTY_STRING)))
        (var _resourceJSONObject (JR/invoke _gameAsConfiguration :jm_getJSONObject (_gdProjectStrings :f_RESOURCES)))
        (set (this :f_resourcesManager) (GDResourcesManager/jnew_1 _resourceJSONObject))
        (var _objectFactory (GDObjectFactory/jm_getInstance))
        (var _objectJSONArray (JR/invoke _gameAsConfiguration :jm_getJSONArray (_gdProjectStrings :f_OBJECTS)))
        (var _size (JR/invoke _objectJSONArray :jm_length))
        (var _objectJSONObject nil)
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size)
                (do
            (set _objectJSONObject (JR/invoke _objectJSONArray :jm_getJSONObject _index))
            (JR/invoke (this :f_objectList) :jm_add (JR/invoke _objectFactory :jm_create _objectJSONObject)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke (this :f_logUtil) :jm_putF (string (JR/str (this :f_OBJECTS)) (JR/str (JR/invoke (this :f_objectList) :jm_size))) this (this :f_LOAD))
        (var _variableJSONArray (JR/invoke _gameAsConfiguration :jm_getJSONArray (_gdProjectStrings :f_VARIABLES)))
        (set _size (JR/invoke _variableJSONArray :jm_length))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size)
                (do
            (JR/invoke (this :f_variableList) :jm_add (GDVariable/jnew_1 (JR/invoke _variableJSONArray :jm_getJSONObject _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke (this :f_logUtil) :jm_putF (string (JR/str (this :f_VARIABLES)) (JR/str (JR/invoke (this :f_variableList) :jm_size))) this (this :f_LOAD))
        (var _layoutsJSONArray (JR/invoke _gameAsConfiguration :jm_getJSONArray (_gdProjectStrings :f_LAYOUTS)))
        (set _size (JR/invoke _layoutsJSONArray :jm_length))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size)
                (do
            (set _objectJSONObject (JR/invoke _layoutsJSONArray :jm_getJSONObject _index))
            (JR/invoke (this :f_layoutList) :jm_add (GDLayout/jnew_1 _objectJSONObject)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke (this :f_logUtil) :jm_putF (string (JR/str (this :f_LAYOUTS)) (JR/str (JR/invoke (this :f_layoutList) :jm_size))) this (this :f_LOAD))
        (var _externalLayoutsJSONArray (JR/invoke _gameAsConfiguration :jm_getJSONArray (_gdProjectStrings :f_EXTERNAL_LAYOUTS)))
        (set _size (JR/invoke _externalLayoutsJSONArray :jm_length))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size)
                (do
            (set _objectJSONObject (JR/invoke _externalLayoutsJSONArray :jm_getJSONObject _index))
            (JR/invoke (this :f_externalLayoutList) :jm_add (GDExternalLayout/jnew_1 _objectJSONObject)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke (this :f_logUtil) :jm_putF (string (JR/str (this :f_EXTERNAL_LAYOUT)) (JR/str (JR/invoke (this :f_externalLayoutList) :jm_size))) this (this :f_LOAD))))

(set jproto @{:java-type "GDProject" :java-interfaces [] :jm_load jm_load :types_jm_load_1 ["Any" "JSONObject" ]  :jm_load_1 jm_load})


