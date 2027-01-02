
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import java.util.ArrayList
import javax.microedition.lcdui.Graphics
import javax.microedition.lcdui.Image

open class GDAbilityBar : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDAbilityBar = GDAbilityBar()

    }

    private val slots: ArrayList<GDAbilityBar.Slot?> = ArrayList<GDAbilityBar.Slot?>()

    private val icons: ArrayList<String?> = ArrayList<String?>()

    private var startX: Int = 0

    private var startY: Int = 0

    private var stepX: Int = 0

    private var stepY: Int = 0

    private var size: Int = 0

    private var width: Int = 0

    private var height: Int = 0

    private var stride: Int = 0

    private var pixels: IntArray? = IntArray(0)

    private var useKeys: Boolean = false

    private var time: Long = 0L

    open class Slot : java.lang.Object {
        constructor() : super()

        @JvmField var id: String? = ""

        @JvmField var name: String? = ""

        @JvmField var key: String? = ""

        @JvmField var icon: Int = 0

        @JvmField var interval: Long = 0L

        @JvmField var deadline: Long = 0L

        @JvmField var maximum: Int = 0

        @JvmField var charges: Int = 0

        @JvmField var locked: Boolean = false

        @JvmField var highlighted: Boolean = false

        @JvmField var triggered: Boolean = false

        @JvmField var held: Boolean = false

        open fun reset() {
            this.deadline = 0L
            this.charges = this.maximum
        }

        open fun advance(now: Long) {
            this.triggered = false
            if (this.deadline == 0L || this.deadline > now) {
                return
            }
            if (this.maximum > 0 && this.charges < this.maximum) {
                this.charges++
            }
            this.deadline = if (this.charges < this.maximum) now + this.interval else 0L
        }

        open fun trigger(now: Long) {
            if (this.locked || this.triggered || (if (this.maximum == 0) this.deadline > now else this.charges == 0)) {
                return
            }
            if (this.maximum > 0) {
                this.charges--
            }
            if (this.interval > 0L && this.deadline == 0L) {
                this.deadline = now + this.interval
            }
            this.triggered = true
        }

    }

    private constructor() : super() {
    }

    constructor(atlas: String?, names: String?, width: Int, height: Int, x: Int, y: Int, size: Int, spacing: Int, vertical: Boolean, keys: Boolean) : super() {
        this.width = width
        this.height = height
        this.startX = x
        this.startY = y
        this.size = size
        this.stepX = if (vertical) 0 else size + spacing
        this.stepY = if (vertical) size + spacing else 0
        this.useKeys = keys
        for (icon in (names!! as java.lang.String).split(",")) {
            this.icons.add(icon)
        }
        val image: Image? = GDWorldImage.load(atlas)
        this.stride = image!!.getWidth()
        this.pixels = IntArray(this.stride * image!!.getHeight())
        image!!.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, image!!.getHeight())
    }

    private fun slot(id: String?): GDAbilityBar.Slot? {
        for (slot in this.slots) {
            if (slot!!.id!!.equals(id)) {
                return slot
            }
        }
        throw IllegalArgumentException("Unknown ability " + id)
    }

    open fun add(id: String?, name: String?, icon: String?, key: String?, seconds: Double, maximum: Int) {
        if (this === GDAbilityBar.EMPTY) {
            throw IllegalStateException("Uninitialized ability bar")
        }
        var found: Boolean = false
        for (existing in this.slots) {
            if (existing!!.id!!.equals(id)) {
                found = true
                break
            }
        }
        val slot: GDAbilityBar.Slot? = if (found) this.slot(id) else GDAbilityBar.Slot()
        slot!!.id = id
        slot!!.name = name
        slot!!.key = key
        slot!!.icon = this.icons.indexOf(icon)
        if (slot!!.icon < 0) {
            throw IllegalArgumentException("Missing ability icon " + icon)
        }
        slot!!.interval = Math.max(0L, Math.round(seconds * 1000.0))
        slot!!.maximum = Math.max(0, maximum)
        slot!!.reset()
        if (!found) {
            this.slots.add(slot)
        }
    }

    open fun reset() {
        for (item in this.slots) {
            item!!.reset()
        }
    }

    open fun lock(id: String?, locked: Boolean) {
        this.slot(id)!!.locked = locked
    }

    open fun highlight(id: String?, active: Boolean) {
        this.slot(id)!!.highlighted = active
    }

    open fun triggered(id: String?): Boolean {
        return this.slot(id)!!.triggered
    }

    open fun locked(id: String?): Boolean {
        return this.slot(id)!!.locked
    }

    open fun charges(id: String?): Int {
        return this.slot(id)!!.charges
    }

    open fun count(): Int {
        return this.slots.size
    }

    open fun key(index: Int): String? {
        return this.slots.get(index)!!.key
    }

    open fun keys(): Boolean {
        return this.useKeys
    }

    open fun remaining(id: String?): Long {
        return Math.max(0L, this.slot(id)!!.deadline - this.time)
    }

    open fun begin(now: Long) {
        this.time = now
        for (item in this.slots) {
            item!!.advance(now)
        }
    }

    open fun input(index: Int, held: Boolean, pressed: Boolean) {
        val slot: GDAbilityBar.Slot? = this.slots.get(index)
        if (pressed || held && !slot!!.held) {
            slot!!.trigger(this.time)
        }
        slot!!.held = held
    }

    private fun at(x: Int, y: Int): Int {
        var index: Int = 0
        while (index < this.slots.size) {
            val dx: Int = x - this.startX - index * this.stepX
            val dy: Int = y - this.startY - index * this.stepY
            if (dx >= 0 && dx < this.size && dy >= 0 && dy < this.size) {
                return index
            }
            index++
        }
        return -1
    }

    open fun click(x1: Int, y1: Int, x2: Int, y2: Int) {
        val index: Int = this.at(x1, y1)
        if (index >= 0 && index == this.at(x2, y2)) {
            this.slots.get(index)!!.trigger(this.time)
        }
    }

    private fun draw(graphics: Graphics?, index: Int, x: Int, y: Int, rows: Int) {
        val start: Int = this.size - rows
        if (rows > 0) {
            val offset: Int = (this.height + index / 4 * this.size + start) * this.stride + index % 4 * this.size
            graphics!!.drawRGB(this.pixels!!, offset, this.stride, x, y + start, this.size, rows, true)
        }
    }

    private fun label(graphics: Graphics?, value: String?, kind: Int, x: Int, y: Int) {
        val first: Int = this.height + this.size * ((this.icons.size + 6) / 4)
        var i: Int = 0
        var first_1 = true
        while (true) {
            if (first_1) {
                first_1 = false
            } else {
                i++
            }
            if (!(i < value!!.length)) {
                break
            }
            val glyph: Int = ("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ" as java.lang.String).indexOf(java.lang.Character.toUpperCase(value!![i]).code)
            if (glyph < 0) {
                continue
            }
            val offset: Int = (first + (kind + glyph / 10) * 30) * this.stride + glyph % 10 * 28
            graphics!!.drawRGB(this.pixels!!, offset, this.stride, x + i * 16, y, 28, 30, true)
        }
    }

    open fun paint(graphics: Graphics?, x: Int, y: Int) {
        graphics!!.drawRGB(this.pixels!!, 0, this.stride, x, y, this.width, this.height, true)
        var index: Int = 0
        while (index < this.slots.size) {
            val slot: GDAbilityBar.Slot? = this.slots.get(index)
            val left: Int = x + this.startX + index * this.stepX
            val top: Int = y + this.startY + index * this.stepY
            this.draw(graphics, slot!!.icon, left, top, this.size)
            if (slot!!.highlighted) {
                this.draw(graphics, this.icons.size + 1, left, top, this.size)
            }
            if (slot!!.locked) {
                this.draw(graphics, this.icons.size, left, top, this.size)
            }
            val remaining: Long = Math.max(0L, slot!!.deadline - this.time)
            if (remaining > 0L && slot!!.interval > 0L) {
                this.draw(graphics, this.icons.size + 2, left, top, Math.min(this.size.toLong(), remaining * this.size.toLong() / slot!!.interval).toInt())
                this.label(graphics, java.lang.Long.toString((remaining + 999L) / 1000L), 5, left + this.size / 2 - 14, top + this.size / 2 - 12)
            }
            if (this.useKeys) {
                this.label(graphics, slot!!.key, 0, left, top - 3)
            }
            if (slot!!.maximum > 0) {
                this.label(graphics, java.lang.Integer.toString(slot!!.charges), 4, left + this.size - 29, top + this.size - 31)
            }
            index++
        }
    }

}


