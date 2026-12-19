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

class GDGameNeededTouchButtonsBuilder is JObject {
  javaClassName { "org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder" }


  initZeroes_GDGameNeededTouchButtonsBuilder() {
  }
  initFields_GDGameNeededTouchButtonsBuilder() {
  }

  construct new() {
    initZeroes_GDGameNeededTouchButtonsBuilder()
    super()
    initFields_GDGameNeededTouchButtonsBuilder()
  }
    

    static getInstance(sensorGameUpdateProcessor) {
        if (sensorGameUpdateProcessor.isAnySensor()) {
            return GDGameNeededWithSensorTouchButtonsBuilder.new()
        } else if (TouchScreenFactory.getInstance().isMultiTouch()) {
            return GDGameNeededMultiTouchButtonsBuilder.new()
        } else {
            return GDGameNeededMultiTouchButtonsBuilder.new()
        }
    }
}

import "./TouchScreenFactory" for TouchScreenFactory
import "./GDGameNeededMultiTouchButtonsBuilder" for GDGameNeededMultiTouchButtonsBuilder
import "./GDGameNeededWithSensorTouchButtonsBuilder" for GDGameNeededWithSensorTouchButtonsBuilder

