/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

import "../../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../../org/allbinary/gdevelop/json/event/GDEvent" for GDEvent

class GDGroupEvent is GDEvent {
  javaClassName { "org.allbinary.gdevelop.json.event.builtin.GDGroupEvent" }

  name { _name }
  name=(value) { _name = value }
  source { _source }
  source=(value) { _source = value }
  creationTime { _creationTime }
  creationTime=(value) { _creationTime = value }
  colorR { _colorR }
  colorR=(value) { _colorR = value }
  colorG { _colorG }
  colorG=(value) { _colorG = value }
  colorB { _colorB }
  colorB=(value) { _colorB = value }
  parametersExpressionList { _parametersExpressionList }
  parametersExpressionList=(value) { _parametersExpressionList = value }
  eventList { _eventList }
  eventList=(value) { _eventList = value }

  initZeroes_GDGroupEvent() {
    _name = null
    _source = null
    _creationTime = 0
    _colorR = 0
    _colorG = 0
    _colorB = 0
    _parametersExpressionList = null
    _eventList = null
  }
  initFields_GDGroupEvent() {
        
        
        
        
        
        
        _parametersExpressionList = BasicArrayListD.new()
        _eventList = BasicArrayListD.new()
  }
    
    construct new(type, jsonObject) {
    initZeroes_GDGroupEvent()
        super(type, jsonObject)
        initFields_GDGroupEvent()
        var gdProjectStrings = GDProjectStrings.getInstance()
        var eventFactory = GDEventFactory.getInstance()
        _name = jsonObject.getString(gdProjectStrings.NAME)
        _source = jsonObject.getString(gdProjectStrings.SOURCE)
        _creationTime = jsonObject.getInt(gdProjectStrings.CREATION_TIME)
        _colorR = jsonObject.getInt(gdProjectStrings.COLOR_R)
        _colorG = jsonObject.getInt(gdProjectStrings.COLOR_G)
        _colorB = jsonObject.getInt(gdProjectStrings.COLOR_B)
        var expressionJSONArray = jsonObject.getJSONArray(gdProjectStrings.PARAMETERS)
        var size = JR.length(expressionJSONArray)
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
            _parametersExpressionList.add(GDExpression.new(expressionJSONArray.getString(index)))
            }
        }
        var eventJSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS)
        size = JR.length(eventJSONArray)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            nextJSONObject = eventJSONArray.getJSONObject(index)
            _eventList.add(eventFactory.create(nextJSONObject))
            }
        }
    }
}

import "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "../../../../../../org/allbinary/gdevelop/json/event/GDExpression" for GDExpression
import "../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GDEventFactory" for GDEventFactory

