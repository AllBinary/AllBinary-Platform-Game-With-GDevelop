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

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/game/paint/help/InputMappingHelpPaintable" for InputMappingHelpPaintable

class GDGameInputMappingHelpPaintable is InputMappingHelpPaintable {
  javaClassName { "org.allbinary.game.canvas.GDGameInputMappingHelpPaintable" }

    static SINGLETON {
    if (__SINGLETON_set == null) {
      __SINGLETON_set = true
      __SINGLETON = GDGameInputMappingHelpPaintable.new()
    }
    return __SINGLETON
  }
  static SINGLETON=(value) {
    __SINGLETON_set = true
    __SINGLETON = value
  }

  initZeroes_GDGameInputMappingHelpPaintable() {
  }
  initFields_GDGameInputMappingHelpPaintable() {
  }
    

    static getInstance() {
        return GDGameInputMappingHelpPaintable.SINGLETON
    }
    
    construct new() {
    initZeroes_GDGameInputMappingHelpPaintable()
        super(GDGameGameInputMappingFactory.getInstance().get(), BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().YELLOW)
    }
    

    paintXY(graphics, x, y) {
    }
    

    paintThreedXYZ(graphics, x, y, z) {
    }
    

    nextFrame() {
    }
}

import "../../../../org/allbinary/game/gd/input/GDGameGameInputMappingFactory" for GDGameGameInputMappingFactory
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory

