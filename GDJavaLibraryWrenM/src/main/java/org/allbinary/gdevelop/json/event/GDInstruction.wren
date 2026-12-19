/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event

import "../../../../../allbinary_java" for JObject, JException, JR

class GDInstruction is JObject {
  javaClassName { "org.allbinary.gdevelop.json.event.GDInstruction" }

  typeValue { _typeValue }
  typeValue=(value) { _typeValue = value }
  parametersExpressionList { _parametersExpressionList }
  parametersExpressionList=(value) { _parametersExpressionList = value }

  initZeroes_GDInstruction() {
    _typeValue = null
    _parametersExpressionList = null
  }
  initFields_GDInstruction() {
        
        _parametersExpressionList = BasicArrayListD.new()
  }
    
    construct new(jsonObject) {
    initZeroes_GDInstruction()
        super()
        initFields_GDInstruction()
        var gdProjectStrings = GDProjectStrings.getInstance()
        var typeJSONObject = jsonObject.getJSONObject(gdProjectStrings.TYPE)
        _typeValue = typeJSONObject.getString(gdProjectStrings.VALUE)
        var expressionJSONArray = jsonObject.getJSONArray(gdProjectStrings.PARAMETERS)
        var size = JR.length(expressionJSONArray)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            _parametersExpressionList.add(GDExpression.new(expressionJSONArray.getString(index)))
            }
        }
    }
}

import "../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GDExpression" for GDExpression

