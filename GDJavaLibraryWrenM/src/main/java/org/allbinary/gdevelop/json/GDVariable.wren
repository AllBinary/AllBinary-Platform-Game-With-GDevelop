/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

import "../../../../allbinary_java" for JObject, JException, JR

class GDVariable is JObject {
  javaClassName { "org.allbinary.gdevelop.json.GDVariable" }

  type { _type }
  type=(value) { _type = value }
  string { _string }
  string=(value) { _string = value }
  value { _value }
  value=(value) { _value = value }
  boolValue { _boolValue }
  boolValue=(value) { _boolValue = value }
  childVariableMap { _childVariableMap }
  childVariableMap=(value) { _childVariableMap = value }
  childVariableList { _childVariableList }
  childVariableList=(value) { _childVariableList = value }

  initZeroes_GDVariable() {
    _type = null
    _string = null
    _value = 0.0
    _boolValue = false
    _childVariableMap = null
    _childVariableList = null
  }
  initFields_GDVariable() {
        
        
        
        
        _childVariableMap = ABHashMap.new()
        _childVariableList = BasicArrayListD.new()
  }
    
    construct new(jsonObject) {
    initZeroes_GDVariable()
        super()
        initFields_GDVariable()
        var gdProjectStrings = GDProjectStrings.getInstance()
        var typeFactory = GDTypeFactory.getInstance()
        _type = typeFactory.get(jsonObject.getString(gdProjectStrings.TYPE))
        var string = null
        var value = 0.0
        var boolValue = false
        if (typeFactory.isPrimitive(_type)) {
            if ((_type == typeFactory.STRING)) {
                string = jsonObject.getString(gdProjectStrings.VALUE)
                value = 0
                boolValue = false
            } else if ((_type == typeFactory.NUMBER)) {
                string = StringUtil.getInstance().EMPTY_STRING
                value = jsonObject.getDouble(gdProjectStrings.VALUE)
                boolValue = false
            } else if ((_type == typeFactory.BOOLEAN)) {
                string = StringUtil.getInstance().EMPTY_STRING
                value = 0
                boolValue = jsonObject.getBoolean(gdProjectStrings.VALUE)
            } else {
                string = StringUtil.getInstance().EMPTY_STRING
                value = 0
                boolValue = false
            }
        } else {
            string = StringUtil.getInstance().EMPTY_STRING
            value = 0
            boolValue = false
            if (jsonObject.has(gdProjectStrings.CHILDREN)) {
                var variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.CHILDREN)
                var size = JR.length(variableJSONArray)
                var childJSONObject = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index < size))) break
                    childJSONObject = variableJSONArray.getJSONObject(index)
                    if ((_type == typeFactory.STRUCTURE)) {
                        _childVariableMap.put(childJSONObject.getString(gdProjectStrings.NAME), GDVariable.new(childJSONObject))
                    } else if ((_type == typeFactory.ARRAY)) {
                        _childVariableList.add(GDVariable.new(childJSONObject))
                    }
                    }
                }
            }
        }
        _string = string
        _value = value
        _boolValue = boolValue
    }
}

import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/util/ABHashMap" for ABHashMap
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GDProjectStrings" for GDProjectStrings
import "./GDTypeFactory" for GDTypeFactory

