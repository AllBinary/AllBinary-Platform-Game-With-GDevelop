
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.game.layer.GDGameLayer

open class GDTextInputFocus : java.lang.Object {
    companion object {
        @JvmField val KEY_NONE: Int = 0

        @JvmField val KEY_BACKSPACE: Int = 1

        @JvmField val KEY_DELETE: Int = 2

        @JvmField val KEY_LEFT: Int = 3

        @JvmField val KEY_RIGHT: Int = 4

        @JvmField val KEY_HOME: Int = 5

        @JvmField val KEY_END: Int = 6

        @JvmField val KEY_ENTER: Int = 7

        @JvmField val KEY_ESCAPE: Int = 8

        private var service: GDTextInputFocus? = GDTextInputFocus()

        fun install(service: GDTextInputFocus?) {
            GDTextInputFocus.service = service
        }

        fun getInstance(): GDTextInputFocus? {
            return GDTextInputFocus.service
        }

    }

    constructor() : super()

    open fun focus(layer: GDGameLayer?) {
        layer!!.getDimensionalBehavior().getAnimationBehavior().setFocus(true)
    }

    open fun click(layer: GDGameLayer?, inside: Boolean) {
        layer!!.getDimensionalBehavior().getAnimationBehavior().setFocus(inside)
    }

    open fun submissions(layer: GDGameLayer?): Int {
        return 0
    }

    open fun press(layer: GDGameLayer?, x: Int) {
    }

    open fun key(key: Int, character: Char, isShift: Boolean, isControl: Boolean): Boolean {
        return false
    }

    open fun copy(isCut: Boolean): String? {
        return ""
    }

    open fun paste(text: String?): Boolean {
        return false
    }

}


