/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layout

import "../../../../allbinary_java" for JObject, JException, JR

class CallCountGDNodeStats is JObject {
  javaClassName { "org.allbinary.game.layout.CallCountGDNodeStats" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  TOTAL_CALLS { _TOTAL_CALLS }
  TOTAL_CALLS=(value) { _TOTAL_CALLS = value }
  SIZE { _SIZE }
  SIZE=(value) { _SIZE = value }
  totalCalls { _totalCalls }
  totalCalls=(value) { _totalCalls = value }

  initZeroes_CallCountGDNodeStats() {
    _logUtil = null
    _TOTAL_CALLS = null
    _SIZE = 0
    _totalCalls = null
  }
  initFields_CallCountGDNodeStats() {
        _logUtil = LogUtil.getInstance()
        _TOTAL_CALLS = "total calls: "
        _SIZE = 16
        _totalCalls = JR.listOf(_SIZE, Fn.new { List.filled(15000, 0) })
  }

  construct new() {
    initZeroes_CallCountGDNodeStats()
    super()
    initFields_CallCountGDNodeStats()
  }
    

    reset() {
        if (true) {
            var index2 = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index2 = JR.i32(index2 + 1)
                }
                jfirst = false
                if (!((index2 < _SIZE))) break
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < 15000))) break
                _totalCalls[index2][index] = 0
                }
            }
            }
        }
    }
    

    push(index, name) {
        _totalCalls[index][name] = JR.i32(_totalCalls[index][name] + 1)
    }
    

    log(stringBuilder) {
        var commonStrings = CommonStrings.getInstance()
        var commonSeps = CommonSeps.getInstance()
        stringBuilder.delete(0, JR.length(stringBuilder))
        stringBuilder.append(_TOTAL_CALLS)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < _SIZE))) break
            if (true) {
                var index2 = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index2 = JR.i32(index2 + 1)
                    }
                    jfirst = false
                    if (!((index2 < 15000))) break
                if ((_totalCalls[index][index2] > 20)) {
                    stringBuilder.appendint(index)
                    stringBuilder.append(commonSeps.COLON)
                    stringBuilder.appendint(index2)
                    stringBuilder.append(commonSeps.COLON)
                    stringBuilder.appendlong(_totalCalls[index][index2])
                }
                }
            }
            }
        }
        stringBuilder.append(commonSeps.NEW_LINE)
        if ((JR.length(stringBuilder) > JR.i32(JR.length(_TOTAL_CALLS) + 1))) {
            _logUtil.putF(JR.objectString(stringBuilder), this, commonStrings.PROCESS)
        }
    }
}

import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps

