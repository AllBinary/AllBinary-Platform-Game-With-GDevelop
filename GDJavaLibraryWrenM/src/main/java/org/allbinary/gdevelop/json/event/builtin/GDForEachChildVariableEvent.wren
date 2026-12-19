/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

import "../../../../../../allbinary_java" for JObject, JException, JR
import "./GDStandardEvent" for GDStandardEvent

class GDForEachChildVariableEvent is GDStandardEvent {
  javaClassName { "org.allbinary.gdevelop.json.event.builtin.GDForEachChildVariableEvent" }

  valueIteratorVariableName { _valueIteratorVariableName }
  valueIteratorVariableName=(value) { _valueIteratorVariableName = value }
  keyIteratorVariableName { _keyIteratorVariableName }
  keyIteratorVariableName=(value) { _keyIteratorVariableName = value }
  iterableVariableName { _iterableVariableName }
  iterableVariableName=(value) { _iterableVariableName = value }

  initZeroes_GDForEachChildVariableEvent() {
    _valueIteratorVariableName = null
    _keyIteratorVariableName = null
    _iterableVariableName = null
  }
  initFields_GDForEachChildVariableEvent() {
        
        
        
  }
    
    construct new(type, jsonObject) {
    initZeroes_GDForEachChildVariableEvent()
        super(type, jsonObject)
        initFields_GDForEachChildVariableEvent()
        var gdProjectStrings = GDProjectStrings.getInstance()
        _valueIteratorVariableName = jsonObject.getString(gdProjectStrings.VALUE_ITERATOR_VARIABLE_NAME)
        _keyIteratorVariableName = jsonObject.getString(gdProjectStrings.KEY_ITERATOR_VARIABLE_NAME)
        _iterableVariableName = jsonObject.getString(gdProjectStrings.ITERABLE_VARIABLE_NAME)
    }
}

import "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings

