;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(ns GDLayout)

(JR/register 'GDLayout nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :name nil)
  (JR/fdefault this :basicColor nil)
  (JR/fdefault this :title nil)
  (JR/fdefault this :standardSortMethod false)
  (JR/fdefault this :stopSoundsOnStartup false)
  (JR/fdefault this :disableInputWhenNotFocused false)
  (JR/fdefault this :objectList nil)
  (JR/fdefault this :initialInstanceList nil)
  (JR/fdefault this :layerList nil)
  (JR/fdefault this :variableList nil)
  (JR/fdefault this :behaviorContentList nil)
  (JR/fdefault this :eventList nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :objectList (BasicArrayListD/jnew_0))
    (JR/fset this :initialInstanceList (BasicArrayListD/jnew_0))
    (JR/fset this :layerList (BasicArrayListD/jnew_0))
    (JR/fset this :variableList (BasicArrayListD/jnew_0))
    (JR/fset this :behaviorContentList (BasicArrayListD/jnew_0))
    (JR/fset this :eventList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil) l_objectFactory (volatile! nil) l_objectJSONArray (volatile! nil) l_size (volatile! nil) l_nextJSONObject (volatile! nil) l_index (volatile! nil) l_initialInstancesJSONArray (volatile! nil) l_variableJSONArray (volatile! nil) l_layersJSONArray (volatile! nil) l_behaviorsJSONArray (volatile! nil) l_eventFactory (volatile! nil) l_eventJSONArray (volatile! nil) l_event (volatile! nil) l_commonStrings (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :name (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :NAME)))
        (JR/fset this :basicColor (JR/invoke (JR/scall 'BasicColorFactory :jm_getInstance_0) :jm_createInstanceARGB_5 (JR/fget (JR/scall 'BasicColorUtil :jm_getInstance_0) :ALPHA) (JR/invoke l_jsonObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :R)) (JR/invoke l_jsonObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :G_V)) (JR/invoke l_jsonObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :B)) (JR/fget this :name)))
        (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :TITLE))
            (do
            (JR/fset this :title (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :TITLE))))
            (do
            (JR/fset this :title (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))))
        (JR/fset this :standardSortMethod (JR/invoke l_jsonObject :jm_getBoolean_1 (JR/fget @l_gdProjectStrings :STANDARD_SORT_METHOD)))
        (JR/fset this :stopSoundsOnStartup (JR/invoke l_jsonObject :jm_getBoolean_1 (JR/fget @l_gdProjectStrings :STOP_SOUNDS_ON_STARTUP)))
        (JR/fset this :disableInputWhenNotFocused (JR/invoke l_jsonObject :jm_getBoolean_1 (JR/fget @l_gdProjectStrings :DISABLE_INPUT_WHEN_NOT_FOCUSED)))
        (vreset! l_objectFactory (JR/scall 'GDObjectFactory :jm_getInstance_0))
        (vreset! l_objectJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :OBJECTS)))
        (vreset! l_size (JR/invoke @l_objectJSONArray :jm_length_0))
        (vreset! l_nextJSONObject nil)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_nextJSONObject (JR/invoke @l_objectJSONArray :jm_getJSONObject_1 @l_index))
            (JR/invoke (JR/fget this :objectList) :jm_add_1 (JR/invoke @l_objectFactory :jm_create_1 @l_nextJSONObject))))
        (vreset! l_initialInstancesJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :INSTANCES)))
        (vreset! l_size (JR/invoke @l_initialInstancesJSONArray :jm_length_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_nextJSONObject (JR/invoke @l_initialInstancesJSONArray :jm_getJSONObject_1 @l_index))
            (JR/invoke (JR/fget this :initialInstanceList) :jm_add_1 (GDInitialInstance/jnew_1 @l_nextJSONObject))))
        (vreset! l_variableJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :VARIABLES)))
        (vreset! l_size (JR/invoke @l_variableJSONArray :jm_length_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke (JR/fget this :variableList) :jm_add_1 (GDVariable/jnew_1 (JR/invoke @l_variableJSONArray :jm_getJSONObject_1 @l_index)))))
        (vreset! l_layersJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :LAYERS)))
        (vreset! l_size (JR/invoke @l_layersJSONArray :jm_length_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_nextJSONObject (JR/invoke @l_layersJSONArray :jm_getJSONObject_1 @l_index))
            (JR/invoke (JR/fget this :layerList) :jm_add_1 (GDLayer/jnew_1 @l_nextJSONObject))))
        (vreset! l_behaviorsJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :BEHAVIORS_SHARED_DATA)))
        (vreset! l_size (JR/invoke @l_behaviorsJSONArray :jm_length_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_nextJSONObject (JR/invoke @l_behaviorsJSONArray :jm_getJSONObject_1 @l_index))
            (JR/invoke (JR/fget this :behaviorContentList) :jm_add_1 (GDBehavior/jnew_1 @l_nextJSONObject))))
        (vreset! l_eventFactory (JR/scall 'GDEventFactory :jm_getInstance_0))
        (vreset! l_eventJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :EVENTS)))
        (vreset! l_size (JR/invoke @l_eventJSONArray :jm_length_0))
        (vreset! l_event nil)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_event (JR/invoke @l_eventFactory :jm_create_1 (JR/invoke @l_eventJSONArray :jm_getJSONObject_1 @l_index)))
            (if (not (JR/eq @l_event (JR/sget 'GDEvent "NULL_GDEVENT")))
                (do
                (JR/invoke (JR/fget this :eventList) :jm_add_1 @l_event))
                (do
                (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
                (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget @l_commonStrings :EXCEPTION) this (JR/fget @l_commonStrings :CONSTRUCTOR) (JR/jvm-new java.lang.Exception)))))))
  this)

(defn jnew_1 [p_jsonObject ]
  (let [o (JR/alloc 'GDLayout)] (jinit_1 o p_jsonObject) o))



