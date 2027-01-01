;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(ns GDLayer)

(JR/register 'GDLayer nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :name nil)
  (JR/fdefault this :isVisible false)
  (JR/fdefault this :isLightingLayer false)
  (JR/fdefault this :followBaseLayerCamera false)
  (JR/fdefault this :ambientLightBasicColor nil)
  (JR/fdefault this :cameraList nil)
  (JR/fdefault this :effectsList nil)
    (JR/fset this :cameraList (BasicArrayListD/jnew_0))
    (JR/fset this :effectsList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_gdProjectStrings (volatile! nil) l_name (volatile! nil) l_isVisible (volatile! nil) l_isLightingLayer (volatile! nil) l_followBaseLayerCamera (volatile! nil) l_ambientLightBasicColor (volatile! nil) l_camerasJSONArray (volatile! nil) l_size (volatile! nil) l_nextJSONObject (volatile! nil) l_index (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_gdProjectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (vreset! l_name nil)
        (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :NAME))
            (do
            (vreset! l_name (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_gdProjectStrings :NAME))))
            (do
            (vreset! l_name (java.lang.Integer/toHexString (JR/invoke this :jm_hashCode_0)))))
        (JR/fset this :name @l_name)
        (vreset! l_isVisible false)
        (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :VISIBILITY))
            (do
            (vreset! l_isVisible (JR/invoke l_jsonObject :jm_getBoolean_1 (JR/fget @l_gdProjectStrings :VISIBILITY))))
            (do
            (vreset! l_isVisible false)))
        (JR/fset this :isVisible @l_isVisible)
        (vreset! l_isLightingLayer false)
        (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :IS_LIGHTING_LAYER))
            (do
            (vreset! l_isLightingLayer (JR/invoke l_jsonObject :jm_getBoolean_1 (JR/fget @l_gdProjectStrings :IS_LIGHTING_LAYER))))
            (do
            (vreset! l_isLightingLayer false)))
        (JR/fset this :isLightingLayer @l_isLightingLayer)
        (vreset! l_followBaseLayerCamera false)
        (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :FOLLOW_BASE_LAYER_CAMERA))
            (do
            (vreset! l_followBaseLayerCamera (JR/invoke l_jsonObject :jm_getBoolean_1 (JR/fget @l_gdProjectStrings :FOLLOW_BASE_LAYER_CAMERA))))
            (do
            (vreset! l_followBaseLayerCamera false)))
        (JR/fset this :followBaseLayerCamera @l_followBaseLayerCamera)
        (vreset! l_ambientLightBasicColor nil)
        (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :AMBIENT_LIGHT_COLOR_R))
            (do
            (vreset! l_ambientLightBasicColor (JR/invoke (JR/scall 'BasicColorFactory :jm_getInstance_0) :jm_createInstanceARGB_5 (JR/fget (JR/scall 'BasicColorUtil :jm_getInstance_0) :ALPHA) (JR/invoke l_jsonObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :AMBIENT_LIGHT_COLOR_R)) (JR/invoke l_jsonObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :AMBIENT_LIGHT_COLOR_G)) (JR/invoke l_jsonObject :jm_getInt_1 (JR/fget @l_gdProjectStrings :AMBIENT_LIGHT_COLOR_B)) (JR/fget this :name))))
            (do
            (vreset! l_ambientLightBasicColor (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :BLACK))))
        (JR/fset this :ambientLightBasicColor @l_ambientLightBasicColor)
        (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_gdProjectStrings :CAMERAS))
            (do
            (vreset! l_camerasJSONArray (JR/invoke l_jsonObject :jm_getJSONArray_1 (JR/fget @l_gdProjectStrings :CAMERAS)))
            (vreset! l_size (JR/invoke @l_camerasJSONArray :jm_length_0))
            (vreset! l_nextJSONObject nil)
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (vreset! l_nextJSONObject (JR/invoke @l_camerasJSONArray :jm_getJSONObject_1 @l_index))
                (JR/invoke (JR/fget this :cameraList) :jm_add_1 (GDLayer/jnew_1 @l_nextJSONObject)))))))
  this)

(defn jnew_1 [p_jsonObject ]
  (let [o (JR/alloc 'GDLayer)] (jinit_1 o p_jsonObject) o))



