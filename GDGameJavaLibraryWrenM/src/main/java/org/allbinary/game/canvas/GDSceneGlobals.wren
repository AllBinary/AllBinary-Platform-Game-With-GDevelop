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
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

class GDSceneGlobals is JObject {
  javaClassName { "org.allbinary.game.canvas.GDSceneGlobals" }

  anyKeyProcessorArray { _anyKeyProcessorArray }
  anyKeyProcessorArray=(value) { _anyKeyProcessorArray = value }
  inputProcessorArray { _inputProcessorArray }
  inputProcessorArray=(value) { _inputProcessorArray = value }
  unmappedInputProcessorArray { _unmappedInputProcessorArray }
  unmappedInputProcessorArray=(value) { _unmappedInputProcessorArray = value }

  initZeroes_GDSceneGlobals() {
    _anyKeyProcessorArray = null
    _inputProcessorArray = null
    _unmappedInputProcessorArray = null
  }
  initFields_GDSceneGlobals() {
        _anyKeyProcessorArray = List.filled(1, null)
        _inputProcessorArray = List.filled(InputFactory.getInstance().MAX, null)
        _unmappedInputProcessorArray = List.filled(InputFactory.getInstance().MAX, null)
  }

  construct new() {
    initZeroes_GDSceneGlobals()
    super()
    initFields_GDSceneGlobals()
  }
}

import "../../../../org/allbinary/game/input/InputFactory" for InputFactory

