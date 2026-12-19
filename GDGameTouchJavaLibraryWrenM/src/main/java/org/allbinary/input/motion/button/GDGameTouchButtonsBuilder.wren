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

//
class GDGameTouchButtonsBuilder is JObject {
  javaClassName { "org.allbinary.input.motion.button.GDGameTouchButtonsBuilder" }


  initZeroes_GDGameTouchButtonsBuilder() {
  }
  initFields_GDGameTouchButtonsBuilder() {
  }

  construct new() {
    initZeroes_GDGameTouchButtonsBuilder()
    super()
    initFields_GDGameTouchButtonsBuilder()
  }
    

    static getInstance(sensorGameUpdateProcessor) {
        if (sensorGameUpdateProcessor.isAnySensor()) {
            return GDGameWithSensorTouchButtonsBuilder.new()
        } else if (TouchScreenFactory.getInstance().isMultiTouch()) {
            return GDGameMultiTouchButtonsBuilder.new()
        } else {
            return GDGameMultiTouchButtonsBuilder.new()
        }
    }
}

import "./TouchScreenFactory" for TouchScreenFactory
import "./GDGameMultiTouchButtonsBuilder" for GDGameMultiTouchButtonsBuilder
import "./GDGameWithSensorTouchButtonsBuilder" for GDGameWithSensorTouchButtonsBuilder

