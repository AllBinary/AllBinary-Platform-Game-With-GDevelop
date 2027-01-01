// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 
class GDPreview is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPreview" }

    static service {
    if (__service_set == null) {
      __service_set = true
      __service = GDPreview.new()
    }
    return __service
  }
  static service=(value) {
    __service_set = true
    __service = value
  }

  initZeroes_GDPreview() {
  }
  initFields_GDPreview() {
  }

  construct new() {
    initZeroes_GDPreview()
    super()
    initFields_GDPreview()
  }
    

    static install(service) {
        GDPreview.service = service
    }
    

    static getInstance() {
        return GDPreview.service
    }
    

    load(path) {
    }
    

    show() {
    }
    

    show(path, text) {
    }
}


