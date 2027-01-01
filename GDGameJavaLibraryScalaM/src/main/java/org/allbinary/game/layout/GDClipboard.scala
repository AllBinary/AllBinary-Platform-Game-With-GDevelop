/* Generated Code Do Not Modify */
package org.allbinary.game.layout


/** Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. */
class GDClipboard {
    import _root_.org.allbinary.game.layout.GDClipboard.{*}

    /** From now on the keys of the host go to GDTextInputFocus first. */
    def watchPaste() : Unit = {
    }

}

object GDClipboard {
    private var instance : GDClipboard = new GDClipboard()

    def getInstance() : GDClipboard = {
        return GDClipboard.instance
    }

    def install(clipboard : GDClipboard) : Unit = {
        GDClipboard.instance = clipboard
    }

}


