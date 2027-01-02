
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.logic.io.file.FileSystem

open class GDDirectories : java.lang.Object {
    companion object {
        @JvmField val OK: String = "ok"

        @JvmField val ERROR: String = "error"

        private var service: GDDirectories? = GDDirectories()

        fun install(service: GDDirectories?) {
            GDDirectories.service = service
        }

        fun getInstance(): GDDirectories? {
            return GDDirectories.service
        }

    }

    constructor() : super()

    open fun desktopPath(): String? {
        return FileSystem.DesktopPath()
    }

    open fun documentsPath(): String? {
        return ""
    }

    open fun makeDirectory(path: String?): Boolean {
        return false
    }

}


