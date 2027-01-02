
/* Generated Code Do Not Modify */
package org.allbinary.game.layout


open class GDWindow : java.lang.Object {
    companion object {
        private var instance: GDWindow? = GDWindow()

        fun getInstance(): GDWindow? {
            return GDWindow.instance
        }

        fun install(window: GDWindow?) {
            GDWindow.instance = window
        }

    }

    constructor() : super()

    open fun watchClose() {
    }

    open fun close() {
    }

}


