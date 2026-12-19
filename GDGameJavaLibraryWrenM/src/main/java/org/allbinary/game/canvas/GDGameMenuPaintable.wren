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
import "../../../../org/allbinary/game/paint/GameScrollMenuPaintable" for GameScrollMenuPaintable

class GDGameMenuPaintable is GameScrollMenuPaintable {
  javaClassName { "org.allbinary.game.canvas.GDGameMenuPaintable" }


  initZeroes_GDGameMenuPaintable() {
  }
  initFields_GDGameMenuPaintable() {
  }
    
    construct new(paintable) {
    initZeroes_GDGameMenuPaintable()
        super(MainGameDemoStatePaintable.new(OwnershipPaintable.getInstance(), paintable), OwnershipPaintable.getInstance(), GDGameHelpPaintable.getInstance(), BasicColorFactory.getInstance().YELLOW)
    }
}

import "../../../../org/allbinary/game/paint/MainGameDemoStatePaintable" for MainGameDemoStatePaintable
import "../../../../org/allbinary/game/paint/OwnershipPaintable" for OwnershipPaintable
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "./GDGameHelpPaintable" for GDGameHelpPaintable

