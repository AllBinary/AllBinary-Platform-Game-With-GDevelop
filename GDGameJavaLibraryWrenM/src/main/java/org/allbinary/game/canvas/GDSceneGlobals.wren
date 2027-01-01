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

import "../../../../allbinary_java" for JObject, JException, JR, IllegalStateException

class GDSceneGlobals is JObject {
  javaClassName { "org.allbinary.game.canvas.GDSceneGlobals" }

    static ACTIVE {
    if (__ACTIVE_set == null) {
      __ACTIVE_set = true
      __ACTIVE = ThreadLocal.new()
    }
    return __ACTIVE
  }
  static ACTIVE=(value) {
    __ACTIVE_set = true
    __ACTIVE = value
  }
  instructions { _instructions }
  instructions=(value) { _instructions = value }
  anyKeyProcessorArray { _anyKeyProcessorArray }
  anyKeyProcessorArray=(value) { _anyKeyProcessorArray = value }
  inputProcessorArray { _inputProcessorArray }
  inputProcessorArray=(value) { _inputProcessorArray = value }
  unmappedInputProcessorArray { _unmappedInputProcessorArray }
  unmappedInputProcessorArray=(value) { _unmappedInputProcessorArray = value }

  initZeroes_GDSceneGlobals() {
    _instructions = null
    _anyKeyProcessorArray = null
    _inputProcessorArray = null
    _unmappedInputProcessorArray = null
  }
  initFields_GDSceneGlobals() {
        _instructions = GDInstructionState.new()
        _anyKeyProcessorArray = List.filled(1, null)
        _inputProcessorArray = List.filled(InputFactory.getInstance().MAX, null)
        _unmappedInputProcessorArray = List.filled(InputFactory.getInstance().MAX, null)
  }

  construct new() {
    initZeroes_GDSceneGlobals()
    super()
    initFields_GDSceneGlobals()
  }
    

    static hasCurrent() {
        return (GDSceneGlobals.ACTIVE.get() != null)
    }
    

    deactivate() {
        if ((GDSceneGlobals.ACTIVE.get() == this)) {
            GDSceneGlobals.ACTIVE.remove()
        }
    }
    

    static current() {
        var globals = GDSceneGlobals.ACTIVE.get()
        if ((globals == null)) {
            Fiber.abort(JR.exception("IllegalStateException", "No active GDevelop scene"))
        }
        return globals
    }
    

    activate() {
        GDSceneGlobals.ACTIVE.set(this)
    }
}

import "../../../../org/allbinary/game/input/InputFactory" for InputFactory
import "../../../../java/lang/ThreadLocal" for ThreadLocal
import "./GDInstructionState" for GDInstructionState

// Public field names match the named children in a GDevelop coordinate array. 
class GDSceneGlobals_VariablePoint is JObject {
  javaClassName { "org.allbinary.game.canvas.GDSceneGlobals_VariablePoint" }

  X { _X }
  X=(value) { _X = value }
  Y { _Y }
  Y=(value) { _Y = value }

  initZeroes_GDSceneGlobals_VariablePoint() {
    _X = 0.0
    _Y = 0.0
  }
  initFields_GDSceneGlobals_VariablePoint() {
            
            
  }
        
        construct new(x, y) {
    initZeroes_GDSceneGlobals_VariablePoint()
        super()
        initFields_GDSceneGlobals_VariablePoint()
            _X = x
            _Y = y
        }
}

