;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(ns GDProject)

(JR/register 'GDProject nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :LOAD nil)
  (JR/fdefault this :OBJECTS nil)
  (JR/fdefault this :VARIABLES nil)
  (JR/fdefault this :LAYOUTS nil)
  (JR/fdefault this :EXTERNAL_LAYOUT nil)
  (JR/fdefault this :gdIde nil)
  (JR/fdefault this :packageName nil)
  (JR/fdefault this :name nil)
  (JR/fdefault this :version nil)
  (JR/fdefault this :gameResolutionSize nil)
  (JR/fdefault this :maxFPS 0)
  (JR/fdefault this :minFPS 0)
  (JR/fdefault this :verticalSyncActivatedByDefault false)
  (JR/fdefault this :scaleMode nil)
  (JR/fdefault this :adaptGameResolutionAtRuntime false)
  (JR/fdefault this :sizeOnStartupMode nil)
  (JR/fdefault this :projectUuid nil)
  (JR/fdefault this :resourcesManager nil)
  (JR/fdefault this :objectList nil)
  (JR/fdefault this :variableList nil)
  (JR/fdefault this :layoutList nil)
  (JR/fdefault this :externalLayoutList nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :LOAD "load")
    (JR/fset this :OBJECTS "GDObjects: ")
    (JR/fset this :VARIABLES "GDVariables: ")
    (JR/fset this :LAYOUTS "GDLayouts: ")
    (JR/fset this :EXTERNAL_LAYOUT "GDExternalLayouts: ")
    (JR/fset this :gdIde (GDIde/jnew_0))
    (JR/fset this :packageName (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
    (JR/fset this :name (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
    (JR/fset this :version (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
    (JR/fset this :gameResolutionSize (JR/sget 'RectangleFactory "SINGLETON"))
    (JR/fset this :scaleMode (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
    (JR/fset this :sizeOnStartupMode (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
    (JR/fset this :projectUuid (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))
    (JR/fset this :resourcesManager (JR/sget 'GDResourcesManager "NULL_GDRESOURCEMANAGER"))
    (JR/fset this :objectList (BasicArrayListD/jnew_0))
    (JR/fset this :variableList (BasicArrayListD/jnew_0))
    (JR/fset this :layoutList (BasicArrayListD/jnew_0))
    (JR/fset this :externalLayoutList (BasicArrayListD/jnew_0))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDProject)] (jinit_0 o) o))

    
(defn jm_load_1 [this p_gameAsConfiguration]
  (let [ l_gameAsConfiguration p_gameAsConfiguration l_gdProjectStrings (volatile! nil) l_properties (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_resourceJSONObject (volatile! nil) l_objectFactory (volatile! nil) l_objectJSONArray (volatile! nil) l_size (volatile! nil) l_objectJSONObject (volatile! nil) l_index (volatile! nil) l_variableJSONArray (volatile! nil) l_layoutsJSONArray (volatile! nil) l_externalLayoutsJSONArray (volatile! nil)]
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/invoke (JR/fget this :gdIde) :jm_load_1 l_gameAsConfiguration)
        (vreset! l_properties (JR/invoke l_gameAsConfiguration :jm_getJSONObject_1 (JR/fget @l_gdProjectStrings :PROPERTIES)))
        (JR/fset this :packageName (JR/invoke @l_properties :jm_getString_1 (JR/fget @l_gdProjectStrings :PACKAGE_NAME)))
        (JR/fset this :name (JR/invoke @l_properties :jm_getString_1 (JR/fget @l_gdProjectStrings :NAME)))
        (JR/fset this :version (JR/invoke @l_properties :jm_getString_1 (JR/fget @l_gdProjectStrings :VERSION)))
        (vreset! l_width (JR/invoke @l_properties :jm_getInt_1 (JR/fget @l_gdProjectStrings :WINDOW_WIDTH)))
        (vreset! l_height (JR/invoke @l_properties :jm_getInt_1 (JR/fget @l_gdProjectStrings :WINDOW_HEIGHT)))
        (JR/fset this :gameResolutionSize (Rectangle/jnew_3 (JR/fget (JR/scall 'PointFactory :jm_getInstance_0) :ZERO_ZERO) @l_width @l_height))
        (JR/fset this :maxFPS (JR/invoke @l_properties :jm_getInt_1 (JR/fget @l_gdProjectStrings :MAX_FPS)))
        (JR/fset this :minFPS (JR/invoke @l_properties :jm_getInt_1 (JR/fget @l_gdProjectStrings :MIN_FPS)))
        (JR/fset this :verticalSyncActivatedByDefault (JR/invoke @l_properties :jm_getBoolean_1 (JR/fget @l_gdProjectStrings :VERTICAL_SYNC)))
        (JR/fset this :scaleMode (JR/invoke @l_properties :jm_getString_1 (JR/fget @l_gdProjectStrings :SCALE_MODE)))
        (JR/fset this :adaptGameResolutionAtRuntime (and (JR/invoke @l_properties :jm_has_1 (JR/fget @l_gdProjectStrings :ADAPT_GAME_RESOLUTION_AT_RUNTIME)) (JR/invoke @l_properties :jm_getBoolean_1 (JR/fget @l_gdProjectStrings :ADAPT_GAME_RESOLUTION_AT_RUNTIME))))
        (JR/fset this :sizeOnStartupMode (JR/invoke @l_properties :jm_getString_1 (JR/fget @l_gdProjectStrings :SIZE_ON_STARTUP_MODE)))
        (JR/fset this :projectUuid (if (JR/invoke @l_properties :jm_has_1 (JR/fget @l_gdProjectStrings :PROJECT_UUID)) (JR/invoke @l_properties :jm_getString_1 (JR/fget @l_gdProjectStrings :PROJECT_UUID)) (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING)))
        (vreset! l_resourceJSONObject (JR/invoke l_gameAsConfiguration :jm_getJSONObject_1 (JR/fget @l_gdProjectStrings :RESOURCES)))
        (JR/fset this :resourcesManager (GDResourcesManager/jnew_1 @l_resourceJSONObject))
        (vreset! l_objectFactory (JR/scall 'GDObjectFactory :jm_getInstance_0))
        (vreset! l_objectJSONArray (JR/invoke l_gameAsConfiguration :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :OBJECTS)))
        (vreset! l_size (JR/invoke @l_objectJSONArray :jm_length_0))
        (vreset! l_objectJSONObject nil)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_objectJSONObject (JR/invoke @l_objectJSONArray :jm_getJSONObject_1 @l_index))
            (JR/invoke (JR/fget this :objectList) :jm_add_1 (JR/invoke @l_objectFactory :jm_create_1 @l_objectJSONObject))))
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (str (JR/s (JR/fget this :OBJECTS)) (JR/s (JR/invoke (JR/fget this :objectList) :jm_size_0))) this (JR/fget this :LOAD))
        (vreset! l_variableJSONArray (JR/invoke l_gameAsConfiguration :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :VARIABLES)))
        (vreset! l_size (JR/invoke @l_variableJSONArray :jm_length_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke (JR/fget this :variableList) :jm_add_1 (GDVariable/jnew_1 (JR/invoke @l_variableJSONArray :jm_getJSONObject_1 @l_index)))))
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (str (JR/s (JR/fget this :VARIABLES)) (JR/s (JR/invoke (JR/fget this :variableList) :jm_size_0))) this (JR/fget this :LOAD))
        (vreset! l_layoutsJSONArray (JR/invoke l_gameAsConfiguration :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :LAYOUTS)))
        (vreset! l_size (JR/invoke @l_layoutsJSONArray :jm_length_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_objectJSONObject (JR/invoke @l_layoutsJSONArray :jm_getJSONObject_1 @l_index))
            (JR/invoke (JR/fget this :layoutList) :jm_add_1 (GDLayout/jnew_1 @l_objectJSONObject))))
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (str (JR/s (JR/fget this :LAYOUTS)) (JR/s (JR/invoke (JR/fget this :layoutList) :jm_size_0))) this (JR/fget this :LOAD))
        (vreset! l_externalLayoutsJSONArray (JR/invoke l_gameAsConfiguration :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :EXTERNAL_LAYOUTS)))
        (vreset! l_size (JR/invoke @l_externalLayoutsJSONArray :jm_length_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_objectJSONObject (JR/invoke @l_externalLayoutsJSONArray :jm_getJSONObject_1 @l_index))
            (JR/invoke (JR/fget this :externalLayoutList) :jm_add_1 (GDExternalLayout/jnew_1 @l_objectJSONObject))))
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (str (JR/s (JR/fget this :EXTERNAL_LAYOUT)) (JR/s (JR/invoke (JR/fget this :externalLayoutList) :jm_size_0))) this (JR/fget this :LOAD))))
(JR/signature 'GDProject :jm_load_1 "Lorg/json/JSONObject;" 'jm_load_1)



