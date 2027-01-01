;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(ns GDIde)

(JR/register 'GDIde nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :major 0)
  (JR/fdefault this :minor 0)
  (JR/fdefault this :build 0)
  (JR/fdefault this :revision 0)
  (JR/fdefault this :author nil)
  (JR/fdefault this :packageName nil)
  (JR/fdefault this :orientation nil)
  (JR/fdefault this :folderProject false)
  (JR/fdefault this :latestCompilationDirectory nil)
  (JR/fdefault this :platformSpecificAssets nil)
  (JR/fdefault this :loadingScreen nil)
  (JR/fdefault this :extensionProperties nil)
  (JR/fdefault this :currentPlatformName nil)
  (JR/fdefault this :platforms nil)
  (JR/fdefault this :objectsGroups nil)
  (JR/fdefault this :externalEvents nil)
  (JR/fdefault this :eventsFunctionsExtensions nil)
    (JR/fset this :author (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
    (JR/fset this :packageName (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
    (JR/fset this :orientation (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
    (JR/fset this :latestCompilationDirectory (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
    (JR/fset this :platformSpecificAssets (JR/sget 'JSONObject "NULL_JSONOBJECT"))
    (JR/fset this :loadingScreen (JR/sget 'JSONObject "NULL_JSONOBJECT"))
    (JR/fset this :extensionProperties (JR/sget 'JSONArray "NULL_JSONARRAY"))
    (JR/fset this :currentPlatformName (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
    (JR/fset this :platforms (JR/sget 'JSONArray "NULL_JSONARRAY"))
    (JR/fset this :objectsGroups (JR/sget 'JSONArray "NULL_JSONARRAY"))
    (JR/fset this :externalEvents (JR/sget 'JSONArray "NULL_JSONARRAY"))
    (JR/fset this :eventsFunctionsExtensions (JR/sget 'JSONArray "NULL_JSONARRAY"))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDIde)] (jinit_0 o) o))

    
(defn jm_load_1 [this p_gameAsConfiguration]
  (let [ l_gameAsConfiguration p_gameAsConfiguration l_gdProjectStrings (volatile! nil) l_versionJSONObject (volatile! nil) l_propertiesJSONObject (volatile! nil)]
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (vreset! l_versionJSONObject (JR/invoke l_gameAsConfiguration :jm_getJSONObject_1 (JR/fget @l_gdProjectStrings :GD_VERSION)))
        (JR/fset this :major (JR/invoke @l_versionJSONObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :MAJOR)))
        (JR/fset this :minor (JR/invoke @l_versionJSONObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :MINOR)))
        (JR/fset this :build (JR/invoke @l_versionJSONObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :BUILD)))
        (JR/fset this :revision (JR/invoke @l_versionJSONObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :REVISION)))
        (vreset! l_propertiesJSONObject (JR/invoke l_gameAsConfiguration :jm_getJSONObject_1 (JR/fget @l_gdProjectStrings :PROPERTIES)))
        (JR/fset this :author (JR/invoke @l_propertiesJSONObject :jm_getString_1 (JR/fget @l_gdProjectStrings :AUTHOR)))
        (JR/fset this :packageName (JR/invoke @l_propertiesJSONObject :jm_getString_1 (JR/fget @l_gdProjectStrings :PACKAGE_NAME)))
        (JR/fset this :orientation (JR/invoke @l_propertiesJSONObject :jm_getString_1 (JR/fget @l_gdProjectStrings :ORIENTATION)))
        (JR/fset this :folderProject (JR/invoke @l_propertiesJSONObject :jm_getBoolean_1 (JR/fget @l_gdProjectStrings :FOLDER_PROJECT)))
        (JR/fset this :latestCompilationDirectory (JR/invoke @l_propertiesJSONObject :jm_getString_1 (JR/fget @l_gdProjectStrings :LATEST_COMPILATION_DIRECTORY)))
        (JR/fset this :platformSpecificAssets (JR/invoke @l_propertiesJSONObject :jm_getJSONObject_1 (JR/fget @l_gdProjectStrings :PLATFORM_SPECIFIC_ASSETS)))
        (JR/fset this :loadingScreen (JR/invoke @l_propertiesJSONObject :jm_getJSONObject_1 (JR/fget @l_gdProjectStrings :LOADING_SCREEN)))
        (JR/fset this :extensionProperties (if (JR/invoke @l_propertiesJSONObject :jm_has_1 (JR/fget @l_gdProjectStrings :EXTENSION_PROPERTIES)) (JR/invoke @l_propertiesJSONObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :EXTENSION_PROPERTIES)) (JR/sget 'JSONArray "NULL_JSONARRAY")))
        (JR/fset this :currentPlatformName (JR/invoke @l_propertiesJSONObject :jm_getString_1 (JR/fget @l_gdProjectStrings :CURRENT_PLATFORM)))
        (JR/fset this :platforms (JR/invoke @l_propertiesJSONObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :PLATFORMS)))
        (JR/fset this :objectsGroups (JR/invoke l_gameAsConfiguration :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :OBJECT_GROUPS)))
        (JR/fset this :externalEvents (JR/invoke l_gameAsConfiguration :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :EXTERNAL_EVENTS)))
        (JR/fset this :eventsFunctionsExtensions (JR/invoke l_gameAsConfiguration :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :EVENTS_FUNCTIONS_EXTENSIONS)))))
(JR/signature 'GDIde :jm_load_1 "Lorg/json/JSONObject;" 'jm_load_1)



