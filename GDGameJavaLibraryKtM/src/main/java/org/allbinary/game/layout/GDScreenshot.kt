
/* Generated Code Do Not Modify */
package org.allbinary.game.layout

import java.io.File

open class GDScreenshot : java.lang.Object {
    companion object {
        private var backend: GDScreenshot? = GDScreenshot()

        fun install(service: GDScreenshot?) {
            GDScreenshot.backend = service
        }

        fun getInstance(): GDScreenshot? {
            return GDScreenshot.backend
        }

    }

    constructor() : super()

    open fun desktopPath(): String? {
        return File(System.getProperty("user.home"), "Desktop").getPath()
    }

    open fun save(filename: String?) {
        throw UnsupportedOperationException("No screenshot backend installed")
    }

}


