/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

import "../../../../allbinary_java" for JObject, JException, JR

class GDLayer is JObject {
  javaClassName { "org.allbinary.gdevelop.json.GDLayer" }

  name { _name }
  name=(value) { _name = value }
  isVisible { _isVisible }
  isVisible=(value) { _isVisible = value }
  isLightingLayer { _isLightingLayer }
  isLightingLayer=(value) { _isLightingLayer = value }
  followBaseLayerCamera { _followBaseLayerCamera }
  followBaseLayerCamera=(value) { _followBaseLayerCamera = value }
  ambientLightBasicColor { _ambientLightBasicColor }
  ambientLightBasicColor=(value) { _ambientLightBasicColor = value }
  cameraList { _cameraList }
  cameraList=(value) { _cameraList = value }
  effectsList { _effectsList }
  effectsList=(value) { _effectsList = value }

  initZeroes_GDLayer() {
    _name = null
    _isVisible = false
    _isLightingLayer = false
    _followBaseLayerCamera = false
    _ambientLightBasicColor = null
    _cameraList = null
    _effectsList = null
  }
  initFields_GDLayer() {
        
        
        
        
        
        _cameraList = BasicArrayListD.new()
        _effectsList = BasicArrayListD.new()
  }
    
    construct new(jsonObject) {
    initZeroes_GDLayer()
        super()
        initFields_GDLayer()
        var gdProjectStrings = GDProjectStrings.getInstance()
        var name = null
        if (jsonObject.has(gdProjectStrings.NAME)) {
            name = jsonObject.getString(gdProjectStrings.NAME)
        } else {
            name = Integer.toHexString(JR.hashCode(this))
        }
        _name = name
        var isVisible = false
        if (jsonObject.has(gdProjectStrings.VISIBILITY)) {
            isVisible = jsonObject.getBoolean(gdProjectStrings.VISIBILITY)
        } else {
            isVisible = false
        }
        _isVisible = isVisible
        var isLightingLayer = false
        if (jsonObject.has(gdProjectStrings.IS_LIGHTING_LAYER)) {
            isLightingLayer = jsonObject.getBoolean(gdProjectStrings.IS_LIGHTING_LAYER)
        } else {
            isLightingLayer = false
        }
        _isLightingLayer = isLightingLayer
        var followBaseLayerCamera = false
        if (jsonObject.has(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)) {
            followBaseLayerCamera = jsonObject.getBoolean(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)
        } else {
            followBaseLayerCamera = false
        }
        _followBaseLayerCamera = followBaseLayerCamera
        var ambientLightBasicColor = null
        if (jsonObject.has(gdProjectStrings.AMBIENT_LIGHT_COLOR_R)) {
            ambientLightBasicColor = BasicColorFactory.getInstance().createInstanceARGB(BasicColorUtil.getInstance().ALPHA, jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_R), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_G), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_B), _name)
        } else {
            ambientLightBasicColor = BasicColorFactory.getInstance().BLACK
        }
        _ambientLightBasicColor = ambientLightBasicColor
        if (jsonObject.has(gdProjectStrings.CAMERAS)) {
            var camerasJSONArray = jsonObject.getJSONArray(gdProjectStrings.CAMERAS)
            var size = JR.length(camerasJSONArray)
            var nextJSONObject = null
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                nextJSONObject = camerasJSONArray.getJSONObject(index)
                _cameraList.add(GDLayer.new(nextJSONObject))
                }
            }
        }
    }
}

import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/graphics/color/BasicColorUtil" for BasicColorUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../java/lang/Integer" for Integer
import "./GDProjectStrings" for GDProjectStrings

