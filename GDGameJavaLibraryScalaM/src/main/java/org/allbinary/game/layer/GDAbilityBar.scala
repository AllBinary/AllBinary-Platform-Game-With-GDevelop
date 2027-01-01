/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.java.util.ArrayList
import _root_.javax.microedition.lcdui.Graphics
import _root_.javax.microedition.lcdui.Image

/** Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. */
final class GDAbilityBar private() {
    import _root_.org.allbinary.game.layer.GDAbilityBar.{EMPTY as _, *}
    def EMPTY : GDAbilityBar = _root_.org.allbinary.game.layer.GDAbilityBar.EMPTY

    private val slots : ArrayList[Slot] = new ArrayList()

    private val icons : ArrayList[String] = new ArrayList()

    private var startX : Int = scala.compiletime.uninitialized

    private var startY : Int = scala.compiletime.uninitialized

    private var stepX : Int = scala.compiletime.uninitialized

    private var stepY : Int = scala.compiletime.uninitialized

    private var size : Int = scala.compiletime.uninitialized

    private var width : Int = scala.compiletime.uninitialized

    private var height : Int = scala.compiletime.uninitialized

    private var stride : Int = scala.compiletime.uninitialized

    private var pixels : Array[Int] = new Array[Int](0)

    private var useKeys : Boolean = scala.compiletime.uninitialized

    private var time : Long = scala.compiletime.uninitialized

    def this(atlas : String, names : String, width : Int, height : Int, x : Int, y : Int, size : Int, spacing : Int, vertical : Boolean, keys : Boolean) = {
        this()
        this.width = width
        this.height = height
        this.startX = x
        this.startY = y
        this.size = size
        this.stepX = (if (vertical) 0 else size + spacing)
        this.stepY = (if (vertical) size + spacing else 0)
        this.useKeys = keys

        {
            val array_N72580 = names.split(",")
            var index_N72580 : Int = 0
            while (index_N72580 < array_N72580.length) {
                val icon : String = array_N72580(index_N72580)
                index_N72580 += 1
                this.icons.add(icon)
            }
        }
        val image : Image = GDWorldImage.load(atlas)
        this.stride = image.getWidth()
        this.pixels = new Array[Int](this.stride * image.getHeight())
        image.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, image.getHeight())
    }

    private def slot(id : String) : Slot = {

        {
            val iterator_N73170 = this.slots.iterator()
            while (iterator_N73170.hasNext()) {
                val slot : Slot = iterator_N73170.next().asInstanceOf[Slot]
                if (slot.id.equals(id)) {
                    return slot
                }
            }
        }
        throw new IllegalArgumentException("Unknown ability " + id)
    }

    def add(id : String, name : String, icon : String, key : String, seconds : Double, maximum : Int) : Unit = {
        if (this eq GDAbilityBar.EMPTY) {
            throw new IllegalStateException("Uninitialized ability bar")
        }
        var found : Boolean = false

        {
            val iterator_N73458 = this.slots.iterator()
            scala.util.boundary { (break_N73458 : scala.util.boundary.Label[Unit]) ?=>
                while (iterator_N73458.hasNext()) {
                    val existing : Slot = iterator_N73458.next().asInstanceOf[Slot]
                    if (existing.id.equals(id)) {
                        found = true
                        scala.util.boundary.break()(using break_N73458)
                    }
                }
            }
        }
        val slot : Slot = (if (found) this.slot(id) else new Slot())
        slot.id = id
        slot.name = name
        slot.key = key
        slot.icon = this.icons.indexOf(icon)
        if (slot.icon < 0) {
            throw new IllegalArgumentException("Missing ability icon " + icon)
        }
        slot.interval = Math.max(0L, Math.round(seconds * 1000))
        slot.maximum = Math.max(0, maximum)
        slot.reset()
        if (!found) {
            this.slots.add(slot)
        }
    }

    def reset() : Unit = {

        {
            val iterator_N74268 = this.slots.iterator()
            while (iterator_N74268.hasNext()) {
                val item : Slot = iterator_N74268.next().asInstanceOf[Slot]
                item.reset()
            }
        }
    }

    def lock(id : String, locked : Boolean) : Unit = {
        this.slot(id).locked = locked
    }

    def highlight(id : String, active : Boolean) : Unit = {
        this.slot(id).highlighted = active
    }

    def triggered(id : String) : Boolean = {
        return this.slot(id).triggered
    }

    def locked(id : String) : Boolean = {
        return this.slot(id).locked
    }

    def charges(id : String) : Int = {
        return this.slot(id).charges
    }

    def count() : Int = {
        return this.slots.size()
    }

    def key(index : Int) : String = {
        return this.slots.get(index).key
    }

    def keys() : Boolean = {
        return this.useKeys
    }

    def remaining(id : String) : Long = {
        return Math.max(0, this.slot(id).deadline - this.time)
    }

    def begin(now : Long) : Unit = {
        this.time = now

        {
            val iterator_N75203 = this.slots.iterator()
            while (iterator_N75203.hasNext()) {
                val item : Slot = iterator_N75203.next().asInstanceOf[Slot]
                item.advance(now)
            }
        }
    }

    def input(index : Int, held : Boolean, pressed : Boolean) : Unit = {
        val slot : Slot = this.slots.get(index)
        if (pressed || (held && !slot.held)) {
            slot.trigger(this.time)
        }
        slot.held = held
    }

    private def at(x : Int, y : Int) : Int = {

        {
            var index : Int = 0
            while (index < this.slots.size()) {
                val dx : Int = (x - this.startX) - (index * this.stepX)
                val dy : Int = (y - this.startY) - (index * this.stepY)
                if ((((dx >= 0) && (dx < this.size)) && (dy >= 0)) && (dy < this.size)) {
                    return index
                }
                index += 1
            }
        }
        return -1
    }

    def click(x1 : Int, y1 : Int, x2 : Int, y2 : Int) : Unit = {
        val index : Int = this.at(x1, y1)
        if ((index >= 0) && (index == this.at(x2, y2))) {
            this.slots.get(index).trigger(this.time)
        }
    }

    private def draw(graphics : Graphics, index : Int, x : Int, y : Int, rows : Int) : Unit = {
        val start : Int = this.size - rows
        if (rows > 0) {
            val offset : Int = (((this.height + ((index / 4) * this.size)) + start) * this.stride) + ((index % 4) * this.size)
            graphics.drawRGB(this.pixels, offset, this.stride, x, y + start, this.size, rows, true)
        }
    }

    private def label(graphics : Graphics, value : String, kind : Int, x : Int, y : Int) : Unit = {
        val first : Int = this.height + (this.size * ((this.icons.size() + 6) / 4))

        {
            var i : Int = 0
            while (i < value.length()) {
                scala.util.boundary { (continue_N76944 : scala.util.boundary.Label[Unit]) ?=>
                    val glyph : Int = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ".indexOf(Character.toUpperCase(value.charAt(i)))
                    if (glyph < 0) {
                        scala.util.boundary.break()(using continue_N76944)
                    }
                    val offset : Int = ((first + ((kind + (glyph / 10)) * 30)) * this.stride) + ((glyph % 10) * 28)
                    graphics.drawRGB(this.pixels, offset, this.stride, x + (i * 16), y, 28, 30, true)
                }
                i += 1
            }
        }
    }

    def paint(graphics : Graphics, x : Int, y : Int) : Unit = {
        graphics.drawRGB(this.pixels, 0, this.stride, x, y, this.width, this.height, true)

        {
            var index : Int = 0
            while (index < this.slots.size()) {
                val slot : Slot = this.slots.get(index)
                val left : Int = (x + this.startX) + (index * this.stepX)
                val top : Int = (y + this.startY) + (index * this.stepY)
                this.draw(graphics, slot.icon, left, top, this.size)
                if (slot.highlighted) {
                    this.draw(graphics, this.icons.size() + 1, left, top, this.size)
                }
                if (slot.locked) {
                    this.draw(graphics, this.icons.size(), left, top, this.size)
                }
                val remaining : Long = Math.max(0, slot.deadline - this.time)
                if ((remaining > 0) && (slot.interval > 0)) {
                    this.draw(graphics, this.icons.size() + 2, left, top, Math.min(this.size, (remaining * this.size) / slot.interval).toInt)
                    this.label(graphics, _root_.java.lang.Long.toString((remaining + 999) / 1000), 5, (left + (this.size / 2)) - 14, (top + (this.size / 2)) - 12)
                }
                if (this.useKeys) {
                    this.label(graphics, slot.key, 0, left, top - 3)
                }
                if (slot.maximum > 0) {
                    this.label(graphics, Integer.toString(slot.charges), 4, (left + this.size) - 29, (top + this.size) - 31)
                }
                index += 1
            }
        }
    }

}

object GDAbilityBar {
    val EMPTY : GDAbilityBar = new GDAbilityBar()

    final class Slot {

        var id : String = ""

        var name : String = ""

        var key : String = ""

        var icon : Int = scala.compiletime.uninitialized

        var interval : Long = scala.compiletime.uninitialized

        var deadline : Long = scala.compiletime.uninitialized

        var maximum : Int = scala.compiletime.uninitialized

        var charges : Int = scala.compiletime.uninitialized

        var locked : Boolean = scala.compiletime.uninitialized

        var highlighted : Boolean = scala.compiletime.uninitialized

        var triggered : Boolean = scala.compiletime.uninitialized

        var held : Boolean = scala.compiletime.uninitialized

        def reset() : Unit = {
            this.deadline = 0
            this.charges = this.maximum
        }

        def advance(now : Long) : Unit = {
            this.triggered = false
            if ((this.deadline == 0) || (this.deadline > now)) {
                return
            }
            if ((this.maximum > 0) && (this.charges < this.maximum)) {
                this.charges += 1
            }
            this.deadline = (if (this.charges < this.maximum) now + this.interval else 0)
        }

        def trigger(now : Long) : Unit = {
            if ((this.locked || this.triggered) || ((if (this.maximum == 0) this.deadline > now else this.charges == 0))) {
                return
            }
            if (this.maximum > 0) {
                this.charges -= 1
            }
            if ((this.interval > 0) && (this.deadline == 0)) {
                this.deadline = now + this.interval
            }
            this.triggered = true
        }

    }

}


