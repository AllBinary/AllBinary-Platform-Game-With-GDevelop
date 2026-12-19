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

class GDStandardEvent is GDEvent {
  javaClassName { "org.allbinary.gdevelop.json.event.builtin.GDStandardEvent" }

  conditionList { _conditionList }
  conditionList=(value) { _conditionList = value }
  actionList { _actionList }
  actionList=(value) { _actionList = value }
  eventList { _eventList }
  eventList=(value) { _eventList = value }

  initZeroes_GDStandardEvent() {
    _conditionList = null
    _actionList = null
    _eventList = null
  }
  initFields_GDStandardEvent() {
        _conditionList = BasicArrayListD.new()
        _actionList = BasicArrayListD.new()
        _eventList = BasicArrayListD.new()
  }
    
    construct new(type, jsonObject) {
    initZeroes_GDStandardEvent()
        super(type, jsonObject)
        initFields_GDStandardEvent()
        var gdProjectStrings = GDProjectStrings.getInstance()
        var eventFactory = GDEventFactory.getInstance()
        var conditionJSONArray = jsonObject.getJSONArray(gdProjectStrings.CONDITIIONS)
        var size = JR.length(conditionJSONArray)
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
            nextJSONObject = conditionJSONArray.getJSONObject(index)
            _conditionList.add(GDInstruction.new(nextJSONObject))
            }
        }
        var actionJSONArray = jsonObject.getJSONArray(gdProjectStrings.ACTIONS)
        size = JR.length(actionJSONArray)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            nextJSONObject = actionJSONArray.getJSONObject(index)
            _actionList.add(GDInstruction.new(nextJSONObject))
            }
        }
        if (jsonObject.has(gdProjectStrings.EVENTS)) {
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
}

import "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "../../../../../../org/allbinary/gdevelop/json/event/GDInstruction" for GDInstruction
import "../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GDEventFactory" for GDEventFactory

