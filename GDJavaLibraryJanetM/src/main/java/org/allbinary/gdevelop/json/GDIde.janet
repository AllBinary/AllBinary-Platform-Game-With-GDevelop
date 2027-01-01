# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- JSONArray/jstatic_NULL_JSONARRAY [& args] (JR/call jfile "../../../../org/json/JSONArray" "jstatic_NULL_JSONARRAY" args))
(defn- JSONObject/jstatic_NULL_JSONOBJECT [& args] (JR/call jfile "../../../../org/json/JSONObject" "jstatic_NULL_JSONOBJECT" args))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "./GDProjectStrings" "jm_getInstance" args))

# Java class GDIde
(var jproto nil)
(var jnew_0 nil)
(var jm_load nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDIde" :jname "org.allbinary.gdevelop.json.GDIde" :f_major 0 :f_minor 0 :f_build 0 :f_revision 0 :f_author nil :f_packageName nil :f_orientation nil :f_folderProject false :f_latestCompilationDirectory nil :f_platformSpecificAssets nil :f_loadingScreen nil :f_extensionProperties nil :f_currentPlatformName nil :f_platforms nil :f_objectsGroups nil :f_externalEvents nil :f_eventsFunctionsExtensions nil} jproto))
    
    
    
    
    (put this :f_author ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_packageName ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_orientation ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    
    (put this :f_latestCompilationDirectory ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_platformSpecificAssets (JSONObject/jstatic_NULL_JSONOBJECT))
    (put this :f_loadingScreen (JSONObject/jstatic_NULL_JSONOBJECT))
    (put this :f_extensionProperties (JSONArray/jstatic_NULL_JSONARRAY))
    (put this :f_currentPlatformName ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_platforms (JSONArray/jstatic_NULL_JSONARRAY))
    (put this :f_objectsGroups (JSONArray/jstatic_NULL_JSONARRAY))
    (put this :f_externalEvents (JSONArray/jstatic_NULL_JSONARRAY))
    (put this :f_eventsFunctionsExtensions (JSONArray/jstatic_NULL_JSONARRAY))
    this))

    
(set jm_load (fn jm_load [this _gameAsConfiguration]
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (var _versionJSONObject (JR/invoke _gameAsConfiguration :jm_getJSONObject (_gdProjectStrings :f_GD_VERSION)))
        (set (this :f_major) (JR/invoke _versionJSONObject :jm_getInt (_gdProjectStrings :f_MAJOR)))
        (set (this :f_minor) (JR/invoke _versionJSONObject :jm_getInt (_gdProjectStrings :f_MINOR)))
        (set (this :f_build) (JR/invoke _versionJSONObject :jm_getInt (_gdProjectStrings :f_BUILD)))
        (set (this :f_revision) (JR/invoke _versionJSONObject :jm_getInt (_gdProjectStrings :f_REVISION)))
        (var _propertiesJSONObject (JR/invoke _gameAsConfiguration :jm_getJSONObject (_gdProjectStrings :f_PROPERTIES)))
        (set (this :f_author) (JR/invoke _propertiesJSONObject :jm_getString (_gdProjectStrings :f_AUTHOR)))
        (set (this :f_packageName) (JR/invoke _propertiesJSONObject :jm_getString (_gdProjectStrings :f_PACKAGE_NAME)))
        (set (this :f_orientation) (JR/invoke _propertiesJSONObject :jm_getString (_gdProjectStrings :f_ORIENTATION)))
        (set (this :f_folderProject) (JR/invoke _propertiesJSONObject :jm_getBoolean (_gdProjectStrings :f_FOLDER_PROJECT)))
        (set (this :f_latestCompilationDirectory) (JR/invoke _propertiesJSONObject :jm_getString (_gdProjectStrings :f_LATEST_COMPILATION_DIRECTORY)))
        (set (this :f_platformSpecificAssets) (JR/invoke _propertiesJSONObject :jm_getJSONObject (_gdProjectStrings :f_PLATFORM_SPECIFIC_ASSETS)))
        (set (this :f_loadingScreen) (JR/invoke _propertiesJSONObject :jm_getJSONObject (_gdProjectStrings :f_LOADING_SCREEN)))
        (set (this :f_extensionProperties) (if (JR/invoke _propertiesJSONObject :jm_has (_gdProjectStrings :f_EXTENSION_PROPERTIES)) (JR/invoke _propertiesJSONObject :jm_getJSONArray (_gdProjectStrings :f_EXTENSION_PROPERTIES)) (JSONArray/jstatic_NULL_JSONARRAY)))
        (set (this :f_currentPlatformName) (JR/invoke _propertiesJSONObject :jm_getString (_gdProjectStrings :f_CURRENT_PLATFORM)))
        (set (this :f_platforms) (JR/invoke _propertiesJSONObject :jm_getJSONArray (_gdProjectStrings :f_PLATFORMS)))
        (set (this :f_objectsGroups) (JR/invoke _gameAsConfiguration :jm_getJSONArray (_gdProjectStrings :f_OBJECT_GROUPS)))
        (set (this :f_externalEvents) (JR/invoke _gameAsConfiguration :jm_getJSONArray (_gdProjectStrings :f_EXTERNAL_EVENTS)))
        (set (this :f_eventsFunctionsExtensions) (JR/invoke _gameAsConfiguration :jm_getJSONArray (_gdProjectStrings :f_EVENTS_FUNCTIONS_EXTENSIONS)))))

(set jproto @{:java-type "GDIde" :java-interfaces [] :jm_load jm_load :types_jm_load_1 ["Any" "JSONObject" ]  :jm_load_1 jm_load})


