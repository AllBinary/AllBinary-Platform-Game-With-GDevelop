
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.game.layer.GDGameLayer
import javax.microedition.lcdui.Graphics

open class GDTitleMenu : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDTitleMenu = GDTitleMenu(false, false, arrayOfNulls<String>(0), IntArray(0))

    }

    private var horizontal: Boolean = false

    private var keyboard: Boolean = false

    private var names: Array<String?>? = null

    private var disabled: BooleanArray? = null

    private var bounds: IntArray? = null

    private var selected: Int = 0

    private var clicked: String? = ""

    private var lastFrame: Long = -1L

    private var focused: Boolean = false

    private var initialized: Boolean = false

    private var initialVisibility: Boolean = false

    constructor(horizontal: Boolean, keyboard: Boolean, names: Array<String?>?, bounds: IntArray?) : super() {
        this.horizontal = horizontal
        this.keyboard = keyboard
        this.names = names
        this.disabled = BooleanArray(names!!.size)
        this.bounds = bounds
    }

    open fun clicked(): String? {
        return this.clicked
    }

    private fun move(step: Int) {
        var i: Int = 0
        while (i < this.names!!.size) {
            this.selected = (this.selected + step + this.names!!.size) % this.names!!.size
            if (!this.disabled!![this.selected]) {
                break
            }
            i++
        }
    }

    open fun enable(name: String?, enabled: Boolean) {
        var i: Int = 0
        while (i < this.names!!.size) {
            if (this.names!![i]!!.equals(name)) {
                this.disabled!![i] = !enabled
                if (!enabled && this.selected == i) {
                    this.move(1)
                }
            }
            i++
        }
    }

    open fun show(layer: GDGameLayer?, visible: Boolean) {
        if (!this.initialized) {
            this.initialVisibility = visible
            this.initialized = true
        }
        layer!!.setVisible(visible)
        this.clicked = ""
        this.focused = false
        this.selected = 0
        if (this.disabled!!.size > 0 && this.disabled!![0]) {
            this.move(1)
        }
    }

    open fun reset(layer: GDGameLayer?) {
        this.lastFrame = -1L
        var i: Int = 0
        while (i < this.disabled!!.size) {
            this.disabled!![i] = false
            i++
        }
        this.show(layer, this.initialVisibility)
    }

    open fun input(state: GDInstructionState?, layer: GDGameLayer?): Boolean {
        if (!layer!!.isVisible() || this.names!!.size == 0) {
            return false
        }
        if (this.lastFrame == state!!.frameIndex()) {
            return !this.clicked!!.isEmpty()
        }
        this.lastFrame = state!!.frameIndex()
        this.clicked = ""
        val hit: Int = state!!.titleHit(layer, this.bounds)
        if (hit >= 0 && !this.disabled!![hit]) {
            this.selected = hit
            this.focused = true
            this.clicked = this.names!![hit]
        } else if (this.keyboard) {
            val next: Boolean = state!!.justPressed(if (this.horizontal) "Right" else "Down") || state!!.justPressed(if (this.horizontal) "d" else "s")
            val previous: Boolean = state!!.justPressed(if (this.horizontal) "Left" else "Up") || state!!.justPressed(if (this.horizontal) "a" else "w")
            if (next || previous) {
                this.move(if (next) 1 else -1)
                this.focused = true
            }
            if (!this.disabled!![this.selected] && (state!!.justPressed("Return") || state!!.justPressed("Space"))) {
                this.clicked = this.names!![this.selected]
            }
        }
        return !this.clicked!!.isEmpty()
    }

    open fun paint(graphics: Graphics?, x: Int, y: Int) {
        var i: Int = 0
        while (i < this.names!!.size) {
            val index: Int = 2 + 4 * i
            val left: Int = x + this.bounds!![index]
            val top: Int = y + this.bounds!![index + 1]
            val width: Int = this.bounds!![index + 2]
            val height: Int = this.bounds!![index + 3]
            if (this.disabled!![i]) {
                graphics!!.setColor(3750201)
                var row: Int = 0
                while (row < height) {
                    graphics!!.fillRect(left, top + row, width, 1)
                    row += 3
                }
            } else if (this.focused && i == this.selected) {
                graphics!!.setColor(16777215)
                graphics!!.drawRect(left - 2, top - 2, width + 3, height + 3)
            }
            i++
        }
    }

}


