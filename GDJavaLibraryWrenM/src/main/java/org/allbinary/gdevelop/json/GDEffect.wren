/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

import "../../../../allbinary_java" for JObject, JException, JR

class GDEffect is JObject {
  javaClassName { "org.allbinary.gdevelop.json.GDEffect" }

  name { _name }
  name=(value) { _name = value }
  effectType { _effectType }
  effectType=(value) { _effectType = value }
  doubleParameterMap { _doubleParameterMap }
  doubleParameterMap=(value) { _doubleParameterMap = value }
  stringParameterMap { _stringParameterMap }
  stringParameterMap=(value) { _stringParameterMap = value }
  booleanParameterMap { _booleanParameterMap }
  booleanParameterMap=(value) { _booleanParameterMap = value }

  initZeroes_GDEffect() {
    _name = null
    _effectType = null
    _doubleParameterMap = null
    _stringParameterMap = null
    _booleanParameterMap = null
  }
  initFields_GDEffect() {
        
        
        _doubleParameterMap = ABHashMap.new()
        _stringParameterMap = ABHashMap.new()
        _booleanParameterMap = ABHashMap.new()
  }
    
    construct new(jsonObject) {
    initZeroes_GDEffect()
        super()
        initFields_GDEffect()
        var gdProjectStrings = GDProjectStrings.getInstance()
        _name = jsonObject.getString(gdProjectStrings.NAME)
        _effectType = jsonObject.getString(gdProjectStrings.EFFECT_TYPE)
    }
}

import "../../../../org/allbinary/util/ABHashMap" for ABHashMap
import "./GDProjectStrings" for GDProjectStrings

