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
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/game/paint/help/HelpPaintable" for HelpPaintable

class GDGameHelpPaintable is HelpPaintable {
  javaClassName { "org.allbinary.game.canvas.GDGameHelpPaintable" }

    static SINGLETON {
    if (__SINGLETON_set == null) {
      __SINGLETON_set = true
      __SINGLETON = GDGameHelpPaintable.new()
    }
    return __SINGLETON
  }
  static SINGLETON=(value) {
    __SINGLETON_set = true
    __SINGLETON = value
  }

  initZeroes_GDGameHelpPaintable() {
  }
  initFields_GDGameHelpPaintable() {
  }
    

    static getInstance() {
        return GDGameHelpPaintable.SINGLETON
    }
    
    construct new() {
    initZeroes_GDGameHelpPaintable()
        super("Help Screen", BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().RED)
        this.setInputInfoP(["Line 1", "Line 2"])
    }
}

import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory

