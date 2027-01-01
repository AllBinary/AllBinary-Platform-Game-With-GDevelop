// Generated Code Do Not Modify
// package org.allbinary.game.layout

import "../../../../allbinary_java" for JObject, JException, JR

// Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. 
class GDClipboard is JObject {
  javaClassName { "org.allbinary.game.layout.GDClipboard" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDClipboard.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_GDClipboard() {
  }
  initFields_GDClipboard() {
  }

  construct new() {
    initZeroes_GDClipboard()
    super()
    initFields_GDClipboard()
  }
    

    static getInstance() {
        return GDClipboard.instance
    }
    

    static install(clipboard) {
        GDClipboard.instance = clipboard
    }
    

    watchPaste() {
    }
}


