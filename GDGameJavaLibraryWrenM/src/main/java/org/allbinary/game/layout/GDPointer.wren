// Generated Code Do Not Modify
// package org.allbinary.game.layout

import "../../../../allbinary_java" for JObject, JException, JR

class GDPointer is JObject {
  javaClassName { "org.allbinary.game.layout.GDPointer" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDPointer.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  visible { _visible }
  visible=(value) { _visible = value }
  latestButton { _latestButton }
  latestButton=(value) { _latestButton = value }
  rightPresses { _rightPresses }
  rightPresses=(value) { _rightPresses = value }

  initZeroes_GDPointer() {
    _visible = false
    _latestButton = 0
    _rightPresses = 0
  }
  initFields_GDPointer() {
        _visible = true
        _latestButton = 1
        
  }

  construct new() {
    initZeroes_GDPointer()
    super()
    initFields_GDPointer()
  }
    

    watchButtons() {
    }
    

    recordButton(button) {
        if ((button == 3)) {
            _rightPresses = JR.i32(_rightPresses + 1)
        }
        _latestButton = button
    }
    

    rightPresses() {
        return _rightPresses
    }
    

    latestButton() {
        return _latestButton
    }
    

    static getInstance() {
        return GDPointer.instance
    }
    

    static install(pointer) {
        GDPointer.instance = pointer
    }
    

    setVisible(show) {
        if ((_visible != show)) {
            _visible = show
            this.updateCursor(show)
        }
    }
    

    updateCursor(show) {
    }
}


