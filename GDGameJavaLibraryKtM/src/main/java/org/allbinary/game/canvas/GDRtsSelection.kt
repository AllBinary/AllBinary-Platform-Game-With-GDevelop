
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDObject
import java.util.HashSet

open class GDRtsSelection : java.lang.Object {
    constructor() : super()

    private val selected: HashSet<GDGameLayer?> = HashSet<GDGameLayer?>()

    private val preview: HashSet<GDGameLayer?> = HashSet<GDGameLayer?>()

    private var startX: Int = 0

    private var startY: Int = 0

    private var dragging: Boolean = false

    private var additive: Boolean = false

    private var subtractive: Boolean = false

    open fun reset() {
        this.selected.clear()
        this.preview.clear()
        this.dragging = false
    }

    open fun contains(unit: GDGameLayer?, pending: Boolean): Boolean {
        return (if (pending) this.preview else this.selected).contains(unit)
    }

    open fun update(state: GDInstructionState?, units: ArrayList<GDGameLayer?>?, painter: GDGameLayer?, x: Int, y: Int, button: String?, add: String?, subtract: String?, color: Int) {
        painter!!.control().beginFrame()
        val pressed: Boolean = state!!.pointerDown(button)
        if (pressed && !this.dragging) {
            this.dragging = true
            this.startX = x
            this.startY = y
            this.additive = state!!.held(add)
            this.subtractive = state!!.held(subtract)
            if (!this.additive && !this.subtractive) {
                this.selected.clear()
            }
        }
        if (!this.dragging) {
            return
        }
        val left: Int = Math.min(this.startX, x)
        val right: Int = Math.max(this.startX, x)
        val top: Int = Math.min(this.startY, y)
        val bottom: Int = Math.max(this.startY, y)
        val box: Boolean = left != right && top != bottom
        if (pressed && box) {
            painter!!.control().rectangle(left, top, right, bottom, color)
        }
        this.preview.clear()
        for (unit in units!!) {
            if (unit!!.isDestroyed()) {
                this.selected.remove(unit)
                continue
            }
            val anyType: GDObject = unit!!.gdObject
            val centerX: Int = anyType.CenterX() - unit!!.spriteOriginX()
            val centerY: Int = anyType.CenterY() - unit!!.spriteOriginY()
            val contains: Boolean = if (box) centerX >= left && centerX <= right && centerY >= top && centerY <= bottom else unit!!.pathContains(x, y)
            if (contains) {
                this.preview.add(unit)
            }
        }
        if (!pressed) {
            if (this.subtractive) {
                this.selected.removeAll(this.preview)
            } else {
                this.selected.addAll(this.preview)
            }
            this.preview.clear()
            this.dragging = false
        }
    }

}


