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

class GDGameNeededTouchButtonsBuilder is BaseTouchInput {
  javaClassName { "org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDGameNeededTouchButtonsBuilder.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }

  initZeroes_GDGameNeededTouchButtonsBuilder() {
    _logUtil = null
  }
  initFields_GDGameNeededTouchButtonsBuilder() {
        _logUtil = LogUtil.getInstance()
  }

  construct new() {
    initZeroes_GDGameNeededTouchButtonsBuilder()
    super()
    initFields_GDGameNeededTouchButtonsBuilder()
  }
    

    static getInstance(sensorGameUpdateProcessor) {
        return GDGameNeededTouchButtonsBuilder.instance
    }
    

    build() {
        _logUtil.putF(this.commonStrings.START, this, "build")
    }
}

import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil

