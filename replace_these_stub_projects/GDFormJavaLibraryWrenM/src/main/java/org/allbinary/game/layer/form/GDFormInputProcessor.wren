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
// package org.allbinary.game.layer.form

import "../../../../../allbinary_java" for JObject, JException, JR

class GDFormInputProcessor is JObject {
  javaClassName { "org.allbinary.game.layer.form.GDFormInputProcessor" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDFormInputProcessor.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
    static gdForm {
    if (__gdForm_set == null) {
      __gdForm_set = true
      __gdForm = GDForm.new()
    }
    return __gdForm
  }
  static gdForm=(value) {
    __gdForm_set = true
    __gdForm = value
  }

  initZeroes_GDFormInputProcessor() {
  }
  initFields_GDFormInputProcessor() {
  }

  construct new() {
    initZeroes_GDFormInputProcessor()
    super()
    initFields_GDFormInputProcessor()
  }
    

    static getInstance() {
        return GDFormInputProcessor.instance
    }
    

    append(gdFormInput) {
    }
    

    open() {
    }
    

    close() {
    }
    

    reset() {
    }
}

import "./GDForm" for GDForm

