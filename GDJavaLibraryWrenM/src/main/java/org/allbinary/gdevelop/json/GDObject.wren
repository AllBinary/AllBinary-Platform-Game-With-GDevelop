/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

import "../../../../allbinary_java" for JObject, JException, JR

class GDObject is JObject {
  javaClassName { "org.allbinary.gdevelop.json.GDObject" }

  jsonObject { _jsonObject }
  jsonObject=(value) { _jsonObject = value }
  type { _type }
  type=(value) { _type = value }
  name { _name }
  name=(value) { _name = value }
  tags { _tags }
  tags=(value) { _tags = value }
  variableList { _variableList }
  variableList=(value) { _variableList = value }
  effectsList { _effectsList }
  effectsList=(value) { _effectsList = value }
  behaviorContentList { _behaviorContentList }
  behaviorContentList=(value) { _behaviorContentList = value }

  initZeroes_GDObject() {
    _jsonObject = null
    _type = null
    _name = null
    _tags = null
    _variableList = null
    _effectsList = null
    _behaviorContentList = null
  }
  initFields_GDObject() {
        
        
        
        
        _variableList = BasicArrayListD.new()
        _effectsList = BasicArrayListD.new()
        _behaviorContentList = BasicArrayListD.new()
  }
    
    construct new(type, jsonObject) {
    initZeroes_GDObject()
        super()
        initFields_GDObject()
        _jsonObject = jsonObject
        var gdProjectStrings = GDProjectStrings.getInstance()
        _type = type
        _name = jsonObject.getString(gdProjectStrings.NAME)
        if (jsonObject.has(gdProjectStrings.TAGS)) {
            _tags = jsonObject.getString(gdProjectStrings.TAGS)
        } else {
            _tags = StringUtil.getInstance().EMPTY_STRING
        }
        var variableJSONArray = (jsonObject.has(gdProjectStrings.VARIABLES) ? jsonObject.getJSONArray(gdProjectStrings.VARIABLES) : JSONArray.new())
        var size = JR.length(variableJSONArray)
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
        if (jsonObject.has(gdProjectStrings.EFFECTS)) {
            var effectsJSONArray = jsonObject.getJSONArray(gdProjectStrings.EFFECTS)
            size = JR.length(effectsJSONArray)
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                _effectsList.add(GDEffect.new(effectsJSONArray.getJSONObject(index)))
                }
            }
        }
        var behaviorsJSONArray = (jsonObject.has(gdProjectStrings.BEHAVIORS) ? jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS) : JSONArray.new())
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
            _behaviorContentList.add(GDBehavior.new(behaviorsJSONArray.getJSONObject(index)))
            }
        }
    }
}

import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/json/JSONArray" for JSONArray
import "./GDProjectStrings" for GDProjectStrings
import "./GDVariable" for GDVariable
import "./GDEffect" for GDEffect
import "./GDBehavior" for GDBehavior

