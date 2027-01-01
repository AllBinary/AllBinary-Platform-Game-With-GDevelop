// Generated Code Do Not Modify
// package org.allbinary.game.layout

import "../../../../allbinary_java" for JObject, JException, JR, Exception, UnsupportedOperationException

// Capture the game's published frame through the current rendering backend. 
class GDScreenshot is JObject {
  javaClassName { "org.allbinary.game.layout.GDScreenshot" }

    static backend {
    if (__backend_set == null) {
      __backend_set = true
      __backend = GDScreenshot.new()
    }
    return __backend
  }
  static backend=(value) {
    __backend_set = true
    __backend = value
  }

  initZeroes_GDScreenshot() {
  }
  initFields_GDScreenshot() {
  }

  construct new() {
    initZeroes_GDScreenshot()
    super()
    initFields_GDScreenshot()
  }
    

    static install(service) {
        GDScreenshot.backend = service
    }
    

    static getInstance() {
        return GDScreenshot.backend
    }
    

    desktopPath() {
        return File.new(JSystem.getProperty("user.home"), "Desktop").getPath()
    }
    

    save(filename) {
        Fiber.abort(JR.exception("UnsupportedOperationException", "No screenshot backend installed"))
    }
}

import "../../../../java/io/File" for File
import "../../../../java/lang/System" for JSystem

