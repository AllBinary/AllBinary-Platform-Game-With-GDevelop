# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- BasicColorUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ../../../../java/lang/Integer :as Integer)
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "./GDProjectStrings" "jm_getInstance" args))

# Java class GDLayer
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_jsonObject]
    (var this (JR/constructorTable @{:jclass "GDLayer" :jname "org.allbinary.gdevelop.json.GDLayer" :f_name nil :f_isVisible false :f_isLightingLayer false :f_followBaseLayerCamera false :f_ambientLightBasicColor nil :f_cameraList nil :f_effectsList nil} jproto))
    
    
    
    
    
    (put this :f_cameraList (BasicArrayListD/jnew_0))
    (put this :f_effectsList (BasicArrayListD/jnew_0))
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (var _name nil)
        (if (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_NAME))
            (do
            (set _name (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_NAME))))
            (do
            (set _name (Integer/jm_toHexString (JR/invoke this :jm_hashCode)))))
        (set (this :f_name) _name)
        (var _isVisible false)
        (if (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_VISIBILITY))
            (do
            (set _isVisible (JR/invoke _jsonObject :jm_getBoolean (_gdProjectStrings :f_VISIBILITY))))
            (do
            (set _isVisible false)))
        (set (this :f_isVisible) _isVisible)
        (var _isLightingLayer false)
        (if (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_IS_LIGHTING_LAYER))
            (do
            (set _isLightingLayer (JR/invoke _jsonObject :jm_getBoolean (_gdProjectStrings :f_IS_LIGHTING_LAYER))))
            (do
            (set _isLightingLayer false)))
        (set (this :f_isLightingLayer) _isLightingLayer)
        (var _followBaseLayerCamera false)
        (if (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_FOLLOW_BASE_LAYER_CAMERA))
            (do
            (set _followBaseLayerCamera (JR/invoke _jsonObject :jm_getBoolean (_gdProjectStrings :f_FOLLOW_BASE_LAYER_CAMERA))))
            (do
            (set _followBaseLayerCamera false)))
        (set (this :f_followBaseLayerCamera) _followBaseLayerCamera)
        (var _ambientLightBasicColor nil)
        (if (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_AMBIENT_LIGHT_COLOR_R))
            (do
            (set _ambientLightBasicColor (JR/invoke (BasicColorFactory/jm_getInstance) :jm_createInstanceARGB ((BasicColorUtil/jm_getInstance) :f_ALPHA) (JR/invoke _jsonObject :jm_getInt (_gdProjectStrings :f_AMBIENT_LIGHT_COLOR_R)) (JR/invoke _jsonObject :jm_getInt (_gdProjectStrings :f_AMBIENT_LIGHT_COLOR_G)) (JR/invoke _jsonObject :jm_getInt (_gdProjectStrings :f_AMBIENT_LIGHT_COLOR_B)) (this :f_name))))
            (do
            (set _ambientLightBasicColor ((BasicColorFactory/jm_getInstance) :f_BLACK))))
        (set (this :f_ambientLightBasicColor) _ambientLightBasicColor)
        (if (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_CAMERAS))
            (do
            (var _camerasJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_CAMERAS)))
            (var _size (JR/invoke _camerasJSONArray :jm_length))
            (var _nextJSONObject nil)
            (do
                (var _index 0)
                (while (< (let [jv _index] jv) _size)
                    (do
                (set _nextJSONObject (JR/invoke _camerasJSONArray :jm_getJSONObject _index))
                (JR/invoke (this :f_cameraList) :jm_add (jnew_1 _nextJSONObject)))
                    (do (set _index (JR/i32 (+ _index 1))))))))
    this))

(set jproto @{:java-type "GDLayer" :java-interfaces [] })


