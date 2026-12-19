/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.input.motion.button

import "../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../org/allbinary/input/motion/button/BaseTouchInput" for BaseTouchInput

class GDGameTouchButtonsBuilder is BaseTouchInput {
  javaClassName { "org.allbinary.input.motion.button.GDGameTouchButtonsBuilder" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDGameTouchButtonsBuilder.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }

  initZeroes_GDGameTouchButtonsBuilder() {
    _logUtil = null
  }
  initFields_GDGameTouchButtonsBuilder() {
        _logUtil = LogUtil.getInstance()
  }

  construct new() {
    initZeroes_GDGameTouchButtonsBuilder()
    super()
    initFields_GDGameTouchButtonsBuilder()
  }
    

    static getInstance(sensorGameUpdateProcessor) {
        return GDGameTouchButtonsBuilder.instance
    }
    

    build() {
        _logUtil.putF(this.commonStrings.START, this, "build")
    }
}

import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil

