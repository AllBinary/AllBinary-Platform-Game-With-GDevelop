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
// package org.allbinary.game.input

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GameInputProcessor" for GameInputProcessor

class GDRGameInputProcessor is GameInputProcessor {
  javaClassName { "org.allbinary.game.input.GDRGameInputProcessor" }

  releasedGameInputProcessor { _releasedGameInputProcessor }
  releasedGameInputProcessor=(value) { _releasedGameInputProcessor = value }

  initZeroes_GDRGameInputProcessor() {
    _releasedGameInputProcessor = null
  }
  initFields_GDRGameInputProcessor() {
        _releasedGameInputProcessor = GameInputProcessor.getInstance()
  }

  construct new() {
    initZeroes_GDRGameInputProcessor()
    super()
    initFields_GDRGameInputProcessor()
  }
    

    processReleasedEvent(allbinaryLayerManager, gameKeyEvent) {
    }
}


