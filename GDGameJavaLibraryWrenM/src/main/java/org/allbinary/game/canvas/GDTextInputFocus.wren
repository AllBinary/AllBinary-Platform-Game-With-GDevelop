// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
class GDTextInputFocus is JObject {
  javaClassName { "org.allbinary.game.canvas.GDTextInputFocus" }

    static KEY_NONE { 0 }
    static KEY_BACKSPACE { 1 }
    static KEY_DELETE { 2 }
    static KEY_LEFT { 3 }
    static KEY_RIGHT { 4 }
    static KEY_HOME { 5 }
    static KEY_END { 6 }
    static KEY_ENTER { 7 }
    static KEY_ESCAPE { 8 }
    static service {
    if (__service_set == null) {
      __service_set = true
      __service = GDTextInputFocus.new()
    }
    return __service
  }
  static service=(value) {
    __service_set = true
    __service = value
  }

  initZeroes_GDTextInputFocus() {
  }
  initFields_GDTextInputFocus() {
  }

  construct new() {
    initZeroes_GDTextInputFocus()
    super()
    initFields_GDTextInputFocus()
  }
    

    static install(service) {
        GDTextInputFocus.service = service
    }
    

    static getInstance() {
        return GDTextInputFocus.service
    }
    

    focus(layer) {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(true)
    }
    

    click(layer, inside) {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(inside)
    }
    

    submissions(layer) {
        return 0
    }
    

    press(layer, x) {
    }
    

    key(key, character, isShift, isControl) {
        return false
    }
    

    copy(isCut) {
        return ""
    }
    

    paste(text) {
        return false
    }
}


