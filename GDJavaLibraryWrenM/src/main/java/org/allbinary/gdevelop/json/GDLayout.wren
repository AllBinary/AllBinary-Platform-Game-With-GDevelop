/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class GDLayout is JObject {
  javaClassName { "org.allbinary.gdevelop.json.GDLayout" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  name { _name }
  name=(value) { _name = value }
  basicColor { _basicColor }
  basicColor=(value) { _basicColor = value }
  title { _title }
  title=(value) { _title = value }
  standardSortMethod { _standardSortMethod }
  standardSortMethod=(value) { _standardSortMethod = value }
  stopSoundsOnStartup { _stopSoundsOnStartup }
  stopSoundsOnStartup=(value) { _stopSoundsOnStartup = value }
  disableInputWhenNotFocused { _disableInputWhenNotFocused }
  disableInputWhenNotFocused=(value) { _disableInputWhenNotFocused = value }
  objectList { _objectList }
  objectList=(value) { _objectList = value }
  initialInstanceList { _initialInstanceList }
  initialInstanceList=(value) { _initialInstanceList = value }
  layerList { _layerList }
  layerList=(value) { _layerList = value }
  variableList { _variableList }
  variableList=(value) { _variableList = value }
  behaviorContentList { _behaviorContentList }
  behaviorContentList=(value) { _behaviorContentList = value }
  eventList { _eventList }
  eventList=(value) { _eventList = value }

  initZeroes_GDLayout() {
    _logUtil = null
    _name = null
    _basicColor = null
    _title = null
    _standardSortMethod = false
    _stopSoundsOnStartup = false
    _disableInputWhenNotFocused = false
    _objectList = null
    _initialInstanceList = null
    _layerList = null
    _variableList = null
    _behaviorContentList = null
    _eventList = null
  }
  initFields_GDLayout() {
        _logUtil = LogUtil.getInstance()
        
        
        
        
        
        
        _objectList = BasicArrayListD.new()
        _initialInstanceList = BasicArrayListD.new()
        _layerList = BasicArrayListD.new()
        _variableList = BasicArrayListD.new()
        _behaviorContentList = BasicArrayListD.new()
        _eventList = BasicArrayListD.new()
  }
    
    construct new(jsonObject) {
    initZeroes_GDLayout()
        super()
        initFields_GDLayout()
        var gdProjectStrings = GDProjectStrings.getInstance()
        _name = jsonObject.getString(gdProjectStrings.NAME)
        _basicColor = BasicColorFactory.getInstance().createInstanceARGB(BasicColorUtil.getInstance().ALPHA, jsonObject.getInt(gdProjectStrings.R), jsonObject.getInt(gdProjectStrings.G_V), jsonObject.getInt(gdProjectStrings.B), _name)
        if (jsonObject.has(gdProjectStrings.TITLE)) {
            _title = jsonObject.getString(gdProjectStrings.TITLE)
        } else {
            _title = StringUtil.getInstance().EMPTY_STRING
        }
        _standardSortMethod = jsonObject.getBoolean(gdProjectStrings.STANDARD_SORT_METHOD)
        _stopSoundsOnStartup = jsonObject.getBoolean(gdProjectStrings.STOP_SOUNDS_ON_STARTUP)
        _disableInputWhenNotFocused = jsonObject.getBoolean(gdProjectStrings.DISABLE_INPUT_WHEN_NOT_FOCUSED)
        var objectFactory = GDObjectFactory.getInstance()
        var objectJSONArray = jsonObject.getJSONArray(gdProjectStrings.OBJECTS)
        var size = JR.length(objectJSONArray)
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
            nextJSONObject = objectJSONArray.getJSONObject(index)
            _objectList.add(objectFactory.create(nextJSONObject))
            }
        }
        var initialInstancesJSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES)
        size = JR.length(initialInstancesJSONArray)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            nextJSONObject = initialInstancesJSONArray.getJSONObject(index)
            _initialInstanceList.add(GDInitialInstance.new(nextJSONObject))
            }
        }
        var variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.VARIABLES)
        size = JR.length(variableJSONArray)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            _variableList.add(GDVariable.new(variableJSONArray.getJSONObject(index)))
            }
        }
        var layersJSONArray = jsonObject.getJSONArray(gdProjectStrings.LAYERS)
        size = JR.length(layersJSONArray)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            nextJSONObject = layersJSONArray.getJSONObject(index)
            _layerList.add(GDLayer.new(nextJSONObject))
            }
        }
        var behaviorsJSONArray = jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS_SHARED_DATA)
        size = JR.length(behaviorsJSONArray)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            nextJSONObject = behaviorsJSONArray.getJSONObject(index)
            _behaviorContentList.add(GDBehavior.new(nextJSONObject))
            }
        }
        var eventFactory = GDEventFactory.getInstance()
        var eventJSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS)
        size = JR.length(eventJSONArray)
        var event = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            event = eventFactory.create(eventJSONArray.getJSONObject(index))
            if ((event != GDEvent.NULL_GDEVENT)) {
                _eventList.add(event)
            } else {
                var commonStrings = CommonStrings.getInstance()
                _logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, JR.exception("Exception", ""))
            }
            }
        }
    }
}

import "../../../../org/allbinary/gdevelop/json/event/GDEvent" for GDEvent
import "../../../../org/allbinary/gdevelop/json/event/builtin/GDEventFactory" for GDEventFactory
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/graphics/color/BasicColorUtil" for BasicColorUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GDProjectStrings" for GDProjectStrings
import "./GDObjectFactory" for GDObjectFactory
import "./GDInitialInstance" for GDInitialInstance
import "./GDVariable" for GDVariable
import "./GDLayer" for GDLayer
import "./GDBehavior" for GDBehavior

