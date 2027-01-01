/* Generated Code Do Not Modify */
package org.allbinary.game.layout

import _root_.java.io.File

/** Capture the game's published frame through the current rendering backend. */
class GDScreenshot {
    import _root_.org.allbinary.game.layout.GDScreenshot.{*}

    def desktopPath() : String = {
        return new File(System.getProperty("user.home"), "Desktop").getPath()
    }

    def save(filename : String) : Unit = {
        throw new UnsupportedOperationException("No screenshot backend installed")
    }

}

object GDScreenshot {
    private var backend : GDScreenshot = new GDScreenshot()

    def install(service : GDScreenshot) : Unit = {
        GDScreenshot.backend = service
    }

    def getInstance() : GDScreenshot = {
        return GDScreenshot.backend
    }

}


