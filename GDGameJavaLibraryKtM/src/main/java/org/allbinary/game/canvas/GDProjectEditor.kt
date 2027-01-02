
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import javax.microedition.lcdui.Graphics

open class GDProjectEditor : java.lang.Object {
    companion object {
        private var service: GDProjectEditor? = GDProjectEditor()

        fun install(service: GDProjectEditor?) {
            GDProjectEditor.service = service
        }

        fun getInstance(): GDProjectEditor? {
            return GDProjectEditor.service
        }

    }

    constructor() : super()

    open fun run(command: String?, argument: String?): String? {
        return ""
    }

    open fun text(part: String?, row: Int, key: String?): String? {
        return ""
    }

    open fun number(part: String?, row: Int, key: String?): Int {
        return 0
    }

    open fun mayClose(): Boolean {
        return true
    }

    open fun paintPart(graphics: Graphics?, part: String?, x: Int, y: Int, width: Int, height: Int) {
    }

}


