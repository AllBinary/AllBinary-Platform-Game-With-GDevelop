// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 
class GDProjectEditor is JObject {
  javaClassName { "org.allbinary.game.canvas.GDProjectEditor" }

    static service {
    if (__service_set == null) {
      __service_set = true
      __service = GDProjectEditor.new()
    }
    return __service
  }
  static service=(value) {
    __service_set = true
    __service = value
  }

  initZeroes_GDProjectEditor() {
  }
  initFields_GDProjectEditor() {
  }

  construct new() {
    initZeroes_GDProjectEditor()
    super()
    initFields_GDProjectEditor()
  }
    

    static install(service) {
        GDProjectEditor.service = service
    }
    

    static getInstance() {
        return GDProjectEditor.service
    }
    

    run(command, argument) {
        return ""
    }
    

    text(part, row, key) {
        return ""
    }
    

    number(part, row, key) {
        return 0
    }
    

    mayClose() {
        return true
    }
    

    paintPart(graphics, part, x, y, width, height) {
    }
}


