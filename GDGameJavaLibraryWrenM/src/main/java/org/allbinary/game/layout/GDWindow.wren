// Generated Code Do Not Modify
// package org.allbinary.game.layout

import "../../../../allbinary_java" for JObject, JException, JR

// Host capability to ask before the window of the program closes. A host without it closes at once. 
class GDWindow is JObject {
  javaClassName { "org.allbinary.game.layout.GDWindow" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDWindow.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_GDWindow() {
  }
  initFields_GDWindow() {
  }

  construct new() {
    initZeroes_GDWindow()
    super()
    initFields_GDWindow()
  }
    

    static getInstance() {
        return GDWindow.instance
    }
    

    static install(window) {
        GDWindow.instance = window
    }
    

    watchClose() {
    }
    

    close() {
    }
}


