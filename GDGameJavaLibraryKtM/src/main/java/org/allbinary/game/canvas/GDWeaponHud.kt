
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.game.layer.GDGameLayer
import javax.microedition.lcdui.Graphics

open class GDWeaponHud : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDWeaponHud = GDWeaponHud(0, 0, false)

        private val PANEL: Int = 1319473

        private val TEXT: Int = 15988479

        private val ACTIVE: Int = 5430527

        private val LOW: Int = 16749653

        private val DISABLED: Int = 4214883

        private val FLASH_MILLIS: Int = 120

        private fun ammo(slot: GDWeaponHud.Slot?, magazine: Int, capacity: Int, reserve: Int) {
            slot!!.capacity = Math.max(1, capacity)
            slot!!.magazine = Math.min(slot!!.capacity, magazine)
            slot!!.reserve = reserve
        }

    }

    private val slots: ArrayList<GDWeaponHud.Slot?> = ArrayList<GDWeaponHud.Slot?>()

    private var hotkeys: Boolean = false

    private var width: Int = 0

    private var height: Int = 0

    private var bounds: IntArray? = IntArray(2)

    private var selected: Int = 0

    private var changedFrame: Long = -1L

    private var lastInput: Long = -1L

    private var flashUntil: Long = 0L

    private var flashColor: Int = 0

    private var remaining: Double = 0.0

    private var duration: Double = 0.0

    open class Slot : java.lang.Object {
        constructor() : super()

        @JvmField var name: String? = ""

        @JvmField var magazine: Int = 0

        @JvmField var capacity: Int = 0

        @JvmField var reserve: Int = 0

        @JvmField var locked: Boolean = false

    }

    constructor(width: Int, height: Int, hotkeys: Boolean) : super() {
        this.width = width
        this.height = height
        this.hotkeys = hotkeys
    }

    open fun setSlot(index: Int, name: String?, magazine: Int, capacity: Int, reserve: Int, locked: Boolean) {
        if (index < 1 || index > 64) {
            return
        }
        while (this.slots.size < index) {
            this.slots.add(GDWeaponHud.Slot())
        }
        val slot: GDWeaponHud.Slot? = this.slots.get(index - 1)
        slot!!.name = name
        slot!!.locked = locked
        GDWeaponHud.ammo(slot, magazine, capacity, reserve)
        if (this.selected == 0 && !locked) {
            this.selected = index
        }
        this.bounds = IntArray(2 + this.slots.size * 4)
        val step: Int = this.width / this.slots.size
        var i: Int = 0
        while (i < this.slots.size) {
            val at: Int = 2 + 4 * i
            this.bounds!![at] = step * i
            this.bounds!![at + 1] = this.height * 2 / 3
            this.bounds!![at + 2] = step - 2
            this.bounds!![at + 3] = this.height / 3
            i++
        }
    }

    open fun select(index: Int, frame: Long) {
        if (index < 1 || index > this.slots.size || this.selected == index || this.slots.get(index - 1)!!.locked) {
            return
        }
        this.selected = index
        this.changedFrame = frame
    }

    open fun selected(): Int {
        return this.selected
    }

    open fun changed(state: GDInstructionState?, layer: GDGameLayer?): Boolean {
        val frame: Long = state!!.frameIndex()
        if (this.lastInput != frame && state!!.layerVisible(layer!!.gdObject.gdLayerName)) {
            this.lastInput = frame
            val hit: Int = state!!.titleHit(layer, this.bounds)
            if (hit >= 0) {
                this.select(hit + 1, frame)
            } else if (this.hotkeys) {
                if (state!!.justPressed("q") && !this.slots.isEmpty()) {
                    this.select(this.selected % this.slots.size + 1, frame)
                }
                var i: Int = 1
                while (i <= this.slots.size) {
                    if (state!!.justPressed("Num" + i)) {
                        this.select(i, frame)
                    }
                    i++
                }
            }
        }
        return this.changedFrame == frame
    }

    open fun ammo(magazine: Int, capacity: Int, reserve: Int) {
        if (this.selected > 0) {
            GDWeaponHud.ammo(this.slots.get(this.selected - 1), magazine, capacity, reserve)
        }
    }

    open fun reload(remaining: Double, duration: Double) {
        this.remaining = Math.max(0.0, remaining)
        this.duration = Math.max(0.0, duration)
    }

    open fun flash(now: Long, empty: Boolean) {
        this.flashUntil = now + GDWeaponHud.FLASH_MILLIS.toLong()
        this.flashColor = if (empty) GDWeaponHud.LOW else GDWeaponHud.TEXT
    }

    open fun paint(graphics: Graphics?, x: Int, y: Int, now: Long) {
        if (this.selected == 0) {
            return
        }
        val slot: GDWeaponHud.Slot? = this.slots.get(this.selected - 1)
        val color: Int = graphics!!.getColor()
        val accent: Int = if (now < this.flashUntil) this.flashColor else if (slot!!.magazine >= 0 && slot!!.magazine * 4 <= slot!!.capacity) GDWeaponHud.LOW else GDWeaponHud.ACTIVE
        GDSettingsDialog.box(graphics, x, y, this.width, this.height, GDWeaponHud.PANEL)
        val label: String = if (slot!!.magazine < 0) "Unlimited" else "" + slot!!.magazine + " / " + (if (slot!!.reserve < 0) "Unlimited" else slot!!.reserve)
        GDSettingsDialog.text(graphics, slot!!.name, x + 8, y + this.height / 6, GDWeaponHud.TEXT)
        GDSettingsDialog.text(graphics, label, x + 8, y + this.height * 2 / 5, accent)
        val fill: Double = if (this.remaining > 0.0 && this.duration > 0.0) Math.max(0.0, 1.0 - this.remaining / this.duration) else if (slot!!.magazine < 0) 1.0 else slot!!.magazine.toDouble() / slot!!.capacity.toDouble()
        graphics!!.setColor(-16777216 or accent)
        graphics!!.fillRect(x + 8, y + this.height * 11 / 20, ((this.width - 16).toDouble() * fill).toInt(), 4)
        var i: Int = 0
        while (i < this.slots.size) {
            val at: Int = 2 + 4 * i
            val left: Int = x + this.bounds!![at]
            val top: Int = y + this.bounds!![at + 1]
            val w: Int = this.bounds!![at + 2]
            val h: Int = this.bounds!![at + 3]
            GDSettingsDialog.box(graphics, left, top, w, h, if (this.selected == i + 1) accent else GDWeaponHud.DISABLED)
            GDSettingsDialog.text(graphics, if (this.slots.get(i)!!.locked) "-" else java.lang.Integer.toString(i + 1), left + w / 2 - 4, top + h / 2, if (this.selected == i + 1) GDWeaponHud.PANEL else GDWeaponHud.TEXT)
            i++
        }
        graphics!!.setColor(color)
    }

}


