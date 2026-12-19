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

class CallStackGDNodeStats is JObject {
  javaClassName { "org.allbinary.game.layout.CallStackGDNodeStats" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  SIZE { _SIZE }
  SIZE=(value) { _SIZE = value }
  callStack { _callStack }
  callStack=(value) { _callStack = value }
  total { _total }
  total=(value) { _total = value }

  initZeroes_CallStackGDNodeStats() {
    _logUtil = null
    _SIZE = 0
    _callStack = null
    _total = 0
  }
  initFields_CallStackGDNodeStats() {
        _logUtil = LogUtil.getInstance()
        _SIZE = 16
        _callStack = JR.listOf(_SIZE, Fn.new { List.filled(6000, 0) })
        _total = 0
  }

  construct new() {
    initZeroes_CallStackGDNodeStats()
    super()
    initFields_CallStackGDNodeStats()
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
                    if (!((index < _total))) break
                _callStack[index2][index] = 0
                }
            }
            }
        }
        _total = 0
    }
    

    push(index, name) {
        _callStack[index][Fn.new {
var jold = _total
_total = JR.i32(jold + 1)
return jold
}.call()] = name
    }
    

    log(stringBuilder, anyType) {
        var commonStrings = CommonStrings.getInstance()
        var commonSeps = CommonSeps.getInstance()
        stringBuilder.delete(0, JR.length(stringBuilder))
        if (true) {
            var index2 = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index2 = JR.i32(index2 + 1)
                }
                jfirst = false
                if (!((index2 < _total))) break
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < _SIZE))) break
                if ((_callStack[index][index2] != 0)) {
                    stringBuilder.appendint(index2)
                    stringBuilder.append(commonSeps.COLON)
                    stringBuilder.appendint(index)
                    stringBuilder.append(commonSeps.COLON)
                    stringBuilder.appendint(JR.i32(_callStack[index][index2]))
                    stringBuilder.append(commonSeps.SEMICOLON)
                    if ((JR.length(stringBuilder) > 256)) {
                        _logUtil.putF(JR.objectString(stringBuilder), anyType, commonStrings.PROCESS)
                        stringBuilder.delete(0, JR.length(stringBuilder))
                    }
                }
                }
            }
            }
        }
        if ((JR.length(stringBuilder) > 0)) {
            _logUtil.putF(JR.objectString(stringBuilder), anyType, commonStrings.PROCESS)
        }
    }
}

import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps

