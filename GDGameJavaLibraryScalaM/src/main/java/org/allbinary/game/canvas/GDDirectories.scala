/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.org.allbinary.logic.io.file.FileSystem

/** Host capability for the synchronous, single-directory GDevelop action. */
class GDDirectories {
    import _root_.org.allbinary.game.canvas.GDDirectories.{OK as _, ERROR as _, *}
    def OK : String = _root_.org.allbinary.game.canvas.GDDirectories.OK
    def ERROR : String = _root_.org.allbinary.game.canvas.GDDirectories.ERROR

    def desktopPath() : String = {
        return FileSystem.DesktopPath()
    }

    def documentsPath() : String = {
        return ""
    }

    /** Unconfigured hosts cannot create directories. */
    def makeDirectory(path : String) : Boolean = {
        return false
    }

}

object GDDirectories {
    val OK : String = "ok"

    val ERROR : String = "error"

    private var service : GDDirectories = new GDDirectories()

    def install(service : GDDirectories) : Unit = {
        GDDirectories.service = service
    }

    def getInstance() : GDDirectories = {
        return GDDirectories.service
    }

}


