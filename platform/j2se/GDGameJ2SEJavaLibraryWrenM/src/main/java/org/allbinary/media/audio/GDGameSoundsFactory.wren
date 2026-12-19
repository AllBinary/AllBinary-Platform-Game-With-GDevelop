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
// package org.allbinary.media.audio

import "../../../../allbinary_java" for JObject, JException, JR

class GDGameSoundsFactory is JObject {
  javaClassName { "org.allbinary.media.audio.GDGameSoundsFactory" }

    static STATIC {
    if (__STATIC_set == null) {
      __STATIC_set = true
      __STATIC = GDGameSounds.new()
    }
    return __STATIC
  }
  static STATIC=(value) {
    __STATIC_set = true
    __STATIC = value
  }

  initZeroes_GDGameSoundsFactory() {
  }
  initFields_GDGameSoundsFactory() {
  }

  construct new() {
    initZeroes_GDGameSoundsFactory()
    super()
    initFields_GDGameSoundsFactory()
  }
    

    static getInstance() {
        return GDGameSoundsFactory.STATIC
    }
}

import "./GDGameSounds" for GDGameSounds

