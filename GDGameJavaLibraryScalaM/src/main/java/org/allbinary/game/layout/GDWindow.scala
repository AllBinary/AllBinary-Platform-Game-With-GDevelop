/* Generated Code Do Not Modify */
package org.allbinary.game.layout


/** Host capability to ask before the window of the program closes. A host without it closes at once. */
class GDWindow {
    import _root_.org.allbinary.game.layout.GDWindow.{*}

    /** From now on the window only closes when GDProjectEditor.mayClose tells so. */
    def watchClose() : Unit = {
    }

    /** Closes the window without asking and ends the program. */
    def close() : Unit = {
    }

}

object GDWindow {
    private var instance : GDWindow = new GDWindow()

    def getInstance() : GDWindow = {
        return GDWindow.instance
    }

    def install(window : GDWindow) : Unit = {
        GDWindow.instance = window
    }

}


