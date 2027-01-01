// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// Host capability for the synchronous, single-directory GDevelop action. 
class GDDirectories is JObject {
  javaClassName { "org.allbinary.game.canvas.GDDirectories" }

    static OK { "ok" }
    static ERROR { "error" }
    static service {
    if (__service_set == null) {
      __service_set = true
      __service = GDDirectories.new()
    }
    return __service
  }
  static service=(value) {
    __service_set = true
    __service = value
  }

  initZeroes_GDDirectories() {
  }
  initFields_GDDirectories() {
  }

  construct new() {
    initZeroes_GDDirectories()
    super()
    initFields_GDDirectories()
  }
    

    static install(service) {
        GDDirectories.service = service
    }
    

    static getInstance() {
        return GDDirectories.service
    }
    

    desktopPath() {
        return FileSystem.DesktopPath()
    }
    

    documentsPath() {
        return ""
    }
    

    makeDirectory(path) {
        return false
    }
}

import "../../../../org/allbinary/logic/io/file/FileSystem" for FileSystem

