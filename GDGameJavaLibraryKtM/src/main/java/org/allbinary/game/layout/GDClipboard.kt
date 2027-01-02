
/* Generated Code Do Not Modify */
package org.allbinary.game.layout


open class GDClipboard : java.lang.Object {
    companion object {
        private var instance: GDClipboard? = GDClipboard()

        fun getInstance(): GDClipboard? {
            return GDClipboard.instance
        }

        fun install(clipboard: GDClipboard?) {
            GDClipboard.instance = clipboard
        }

    }

    constructor() : super()

    open fun watchPaste() {
    }

}


