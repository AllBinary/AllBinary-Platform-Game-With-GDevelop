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

class GDWhileEvent is GDStandardEvent {
  javaClassName { "org.allbinary.gdevelop.json.event.builtin.GDWhileEvent" }

  whileConditionInstructionList { _whileConditionInstructionList }
  whileConditionInstructionList=(value) { _whileConditionInstructionList = value }
  infiniteLoopWarning { _infiniteLoopWarning }
  infiniteLoopWarning=(value) { _infiniteLoopWarning = value }
  justCreatedByTheUser { _justCreatedByTheUser }
  justCreatedByTheUser=(value) { _justCreatedByTheUser = value }

  initZeroes_GDWhileEvent() {
    _whileConditionInstructionList = null
    _infiniteLoopWarning = false
    _justCreatedByTheUser = false
  }
  initFields_GDWhileEvent() {
        _whileConditionInstructionList = BasicArrayListD.new()
        
        
  }
    
    construct new(type, jsonObject) {
    initZeroes_GDWhileEvent()
        super(type, jsonObject)
        initFields_GDWhileEvent()
        var gdProjectStrings = GDProjectStrings.getInstance()
        _justCreatedByTheUser = false
        _infiniteLoopWarning = jsonObject.getBoolean(gdProjectStrings.INFINITE_LOOP_WARNING)
        var whileConditionJSONArray = jsonObject.getJSONArray(gdProjectStrings.WHILE_CONDITIONS)
        var size = JR.length(whileConditionJSONArray)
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
            nextJSONObject = whileConditionJSONArray.getJSONObject(index)
            _whileConditionInstructionList.add(GDInstruction.new(nextJSONObject))
            }
        }
    }
}

import "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "../../../../../../org/allbinary/gdevelop/json/event/GDInstruction" for GDInstruction
import "../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD

