// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, SecurityException
import "./GDDirectories" for GDDirectories

// Native host opt-in. Only single folder names under existing, trusted roots are writable. 
class GDNativeDirectories is GDDirectories {
  javaClassName { "org.allbinary.game.canvas.GDNativeDirectories" }

  static OK { GDDirectories.OK }
  static OK=(v) { GDDirectories.OK = v }
  static ERROR { GDDirectories.ERROR }
  static ERROR=(v) { GDDirectories.ERROR = v }
  static service { GDDirectories.service }
  static service=(v) { GDDirectories.service = v }
  desktop { _desktop }
  desktop=(value) { _desktop = value }
  documents { _documents }
  documents=(value) { _documents = value }

  initZeroes_GDNativeDirectories() {
    _desktop = null
    _documents = null
  }
  initFields_GDNativeDirectories() {
        
        
  }
    

    static installConfigured() {
        var root = JSystem.getProperty("allbinary.gd.directoryRoot", "")
        if (root.isEmpty) {
            return
        }
        var jerror0 = Fiber.new {
            GDDirectories.install(GDNativeDirectories.new(File.new(root)))
        }.try()
        if (jerror0 != null) {
            var jcaught0 = JR.caught(jerror0)
            if (JR.isA(jcaught0, "IOException") || JR.isA(jcaught0, "SecurityException")) {
                var invalidRoot = jcaught0
            GDDirectories.install(GDDirectories.new())
            } else {
                Fiber.abort(jcaught0)
            }
        }
    }
    
    construct new(root) {
    initZeroes_GDNativeDirectories()
        super()
        initFields_GDNativeDirectories()
        var approved = GDNativeDirectories.existing(root)
        _desktop = GDNativeDirectories.existing(File.new(approved, "Desktop"))
        _documents = GDNativeDirectories.existing(File.new(approved, "Documents"))
    }
    

    static existing(directory) {
        if ((((!directory.isAbsolute() || (directory.getParentFile() == null)) || !AbFileSystem.getInstance().isDirectory(directory.getPath())) || !JR.objectEquals(directory, directory.getCanonicalFile()))) {
            Fiber.abort(JR.exception("IOException", "Expected an existing, canonical directory"))
        }
        return directory
    }
    

    desktopPath() {
        return _desktop.getPath()
    }
    

    documentsPath() {
        return _documents.getPath()
    }
    

    static validLeaf(name) {
        if ((((name.isEmpty || (JR.length(name) > 255)) || !JR.objectEquals(name, name.trim())) || name.endsWith("."))) {
            return false
        }
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < JR.length(name)))) break
            var c = JR.charAt(name, index)
            if (((((!Character.isLetterOrDigit(c) && (c != " ".bytes[0])) && (c != "_".bytes[0])) && (c != "-".bytes[0])) && (c != ".".bytes[0]))) {
                return false
            }
            }
        }
        var dot = JR.indexOf(name, ".".bytes[0])
        var base = (((dot < 0) ? name : JR.substring(name, 0, dot))).trim()
        if (((((base.isEmpty || JR.equalsIgnoreCase(base, "con")) || JR.equalsIgnoreCase(base, "prn")) || JR.equalsIgnoreCase(base, "aux")) || JR.equalsIgnoreCase(base, "nul"))) {
            return false
        }
        return (((JR.length(base) != 4) || !Character.isDigit(JR.charAt(base, 3))) || ((!JR.regionMatches(base, true, 0, "com", 0, 3) && !JR.regionMatches(base, true, 0, "lpt", 0, 3))))
    }
    

    makeDirectory(path) {
        var jerror1 = Fiber.new {
            var parent = null
            if (path.startsWith(JR.str(this.desktopPath()) + JR.chr(FileSystem.PathDelimiter()))) {
                parent = _desktop
            } else if (path.startsWith(JR.str(this.documentsPath()) + JR.chr(FileSystem.PathDelimiter()))) {
                parent = _documents
            } else {
                return JR.methodReturn(false)
            }
            var leaf = JR.substring(path, JR.i32(JR.length(parent.getPath()) + 1))
            if (!GDNativeDirectories.validLeaf(leaf)) {
                return JR.methodReturn(false)
            }
            var child = File.new(GDNativeDirectories.existing(parent), leaf)
            if ((!JR.objectEquals(child, child.getCanonicalFile()) || AbFileSystem.getInstance().isDirectoryOrFile(child.getPath()))) {
                return JR.methodReturn(false)
            }
            return JR.methodReturn(child.mkdir())
        }.try()
        if (jerror1 != null && !JR.isMethodReturn(jerror1)) {
            var jcaught1 = JR.caught(jerror1)
            if (JR.isA(jcaught1, "IOException") || JR.isA(jcaught1, "SecurityException")) {
                var invalidDirectory = jcaught1
            return false
            } else {
                Fiber.abort(jcaught1)
            }
        }
        if (JR.isMethodReturn(jerror1)) return jerror1.value
    }
}

import "../../../../java/io/File" for File
import "../../../../java/io/IOException" for IOException
import "../../../../org/allbinary/logic/io/file/AbFileSystem" for AbFileSystem
import "../../../../org/allbinary/logic/io/file/FileSystem" for FileSystem
import "../../../../java/lang/System" for JSystem
import "../../../../java/lang/Character" for Character

