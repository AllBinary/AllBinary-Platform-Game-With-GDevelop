/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

import "../../../../allbinary_java" for JObject, JException, JR

class GDInitialInstance is JObject {
  javaClassName { "org.allbinary.gdevelop.json.GDInitialInstance" }

  numberPropertiesMap { _numberPropertiesMap }
  numberPropertiesMap=(value) { _numberPropertiesMap = value }
  stringPropertiesMap { _stringPropertiesMap }
  stringPropertiesMap=(value) { _stringPropertiesMap = value }
  name { _name }
  name=(value) { _name = value }
  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }
  angle { _angle }
  angle=(value) { _angle = value }
  zOrder { _zOrder }
  zOrder=(value) { _zOrder = value }
  layer { _layer }
  layer=(value) { _layer = value }
  personalizedSize { _personalizedSize }
  personalizedSize=(value) { _personalizedSize = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  initialVariableList { _initialVariableList }
  initialVariableList=(value) { _initialVariableList = value }
  persistentUuid { _persistentUuid }
  persistentUuid=(value) { _persistentUuid = value }

  initZeroes_GDInitialInstance() {
    _numberPropertiesMap = null
    _stringPropertiesMap = null
    _name = null
    _x = 0.0
    _y = 0.0
    _angle = 0.0
    _zOrder = 0
    _layer = null
    _personalizedSize = false
    _width = 0.0
    _height = 0.0
    _initialVariableList = null
    _persistentUuid = null
  }
  initFields_GDInitialInstance() {
        _numberPropertiesMap = ABHashMap.new()
        _stringPropertiesMap = ABHashMap.new()
        
        
        
        
        
        
        
        
        
        _initialVariableList = BasicArrayListD.new()
        
  }
    
    construct new(jsonObject) {
    initZeroes_GDInitialInstance()
        super()
        initFields_GDInitialInstance()
        var gdProjectStrings = GDProjectStrings.getInstance()
        _name = jsonObject.getString(gdProjectStrings.NAME)
        _x = jsonObject.getDouble(gdProjectStrings.X)
        _y = jsonObject.getDouble(gdProjectStrings.Y)
        _angle = jsonObject.getDouble(gdProjectStrings.ANGLE)
        _zOrder = jsonObject.getInt(gdProjectStrings.Z_ORDER)
        _personalizedSize = jsonObject.getBoolean(gdProjectStrings.CUSTOM_SIZE)
        _layer = jsonObject.getString(gdProjectStrings.LAYER)
        _width = ((_personalizedSize || jsonObject.has(gdProjectStrings.WIDTH)) ? jsonObject.getDouble(gdProjectStrings.WIDTH) : 0)
        _height = ((_personalizedSize || jsonObject.has(gdProjectStrings.HEIGHT)) ? jsonObject.getDouble(gdProjectStrings.HEIGHT) : 0)
        _persistentUuid = (jsonObject.has(gdProjectStrings.PERSISTED_UUID) ? jsonObject.getString(gdProjectStrings.PERSISTED_UUID) : "")
        var numberPropertiesJSONArray = jsonObject.getJSONArray(gdProjectStrings.NUMBER_PROPERTIES)
        var size = JR.length(numberPropertiesJSONArray)
        var nextJSONObject = null
        var name = null
        var valueAsDouble = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            nextJSONObject = numberPropertiesJSONArray.getJSONObject(index)
            name = nextJSONObject.getString(gdProjectStrings.NAME)
            valueAsDouble = nextJSONObject.getDouble(gdProjectStrings.VALUE)
            _numberPropertiesMap.put(name, valueAsDouble)
            }
        }
        var stringPropertiesJSONArray = jsonObject.getJSONArray(gdProjectStrings.STRING_PROPERTIES)
        size = JR.length(stringPropertiesJSONArray)
        var value = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            nextJSONObject = stringPropertiesJSONArray.getJSONObject(index)
            name = nextJSONObject.getString(gdProjectStrings.NAME)
            value = nextJSONObject.getString(gdProjectStrings.VALUE)
            _stringPropertiesMap.put(name, value)
            }
        }
        var variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.INITIAL_VARIABLE)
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
            _initialVariableList.add(GDVariable.new(variableJSONArray.getJSONObject(index)))
            }
        }
    }
}

import "../../../../org/allbinary/util/ABHashMap" for ABHashMap
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GDProjectStrings" for GDProjectStrings
import "./GDVariable" for GDVariable

