/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.game.layer.GDGameLayer

/** Local weapon HUD. The firing behavior remains the source of ammunition counts. */
final class GDWeaponHud(param_width : Int, param_height : Int, param_hotkeys : Boolean) {
    import _root_.org.allbinary.game.canvas.GDWeaponHud.{EMPTY as _, *}
    def EMPTY : GDWeaponHud = _root_.org.allbinary.game.canvas.GDWeaponHud.EMPTY

    private val slots : ArrayList[Slot] = new ArrayList()

    private var hotkeys : Boolean = scala.compiletime.uninitialized

    private var width : Int = scala.compiletime.uninitialized

    private var height : Int = scala.compiletime.uninitialized

    private var bounds : Array[Int] = new Array[Int](2)

    private var selected_GDWeaponHud : Int = scala.compiletime.uninitialized

    private var changedFrame : Long = -1

    private var lastInput : Long = -1

    private var flashUntil : Long = scala.compiletime.uninitialized

    private var flashColor : Int = scala.compiletime.uninitialized

    private var remaining : Double = scala.compiletime.uninitialized

    private var duration : Double = scala.compiletime.uninitialized

    //Constructor
    {
        val width : Int = param_width
        val height : Int = param_height
        val hotkeys : Boolean = param_hotkeys
        this.width = width
        this.height = height
        this.hotkeys = hotkeys
    }

    def setSlot(index : Int, name : String, magazine : Int, capacity : Int, reserve : Int, locked : Boolean) : Unit = {
        if ((index < 1) || (index > 64)) {
            return
        }

        {
            while (this.slots.size() < index) {
                this.slots.add(new Slot())
            }
        }
        val slot : Slot = this.slots.get(index - 1)
        slot.name = name
        slot.locked = locked
        GDWeaponHud.ammo(slot, magazine, capacity, reserve)
        if ((this.selected_GDWeaponHud == 0) && !locked) {
            this.selected_GDWeaponHud = index
        }
        this.bounds = new Array[Int](2 + (this.slots.size() * 4))
        val step : Int = this.width / this.slots.size()

        {
            var i : Int = 0
            while (i < this.slots.size()) {
                val at : Int = 2 + (4 * i)
                this.bounds(at) = step * i
                this.bounds(at + 1) = (this.height * 2) / 3
                this.bounds(at + 2) = step - 2
                this.bounds(at + 3) = this.height / 3
                i += 1
            }
        }
    }

    def select(index : Int, frame : Long) : Unit = {
        if ((((index < 1) || (index > this.slots.size())) || (this.selected_GDWeaponHud == index)) || this.slots.get(index - 1).locked) {
            return
        }
        this.selected_GDWeaponHud = index
        this.changedFrame = frame
    }

    def selected() : Int = {
        return this.selected_GDWeaponHud
    }

    def changed(state : GDInstructionState, layer : GDGameLayer) : Boolean = {
        val frame : Long = state.frameIndex()
        if ((this.lastInput != frame) && state.layerVisible(layer.gdObject.gdLayerName)) {
            this.lastInput = frame
            val hit : Int = state.titleHit(layer, this.bounds)
            if (hit >= 0) {
                this.select(hit + 1, frame)
            } else if (this.hotkeys) {
                if (state.justPressed("q") && !this.slots.isEmpty()) {
                    this.select((this.selected_GDWeaponHud % this.slots.size()) + 1, frame)
                }

                {
                    var i : Int = 1
                    while (i <= this.slots.size()) {
                        if (state.justPressed("Num" + i)) {
                            this.select(i, frame)
                        }
                        i += 1
                    }
                }
            }
        }
        return this.changedFrame == frame
    }

    def ammo(magazine : Int, capacity : Int, reserve : Int) : Unit = {
        if (this.selected_GDWeaponHud > 0) {
            GDWeaponHud.ammo(this.slots.get(this.selected_GDWeaponHud - 1), magazine, capacity, reserve)
        }
    }

    def reload(remaining : Double, duration : Double) : Unit = {
        this.remaining = Math.max(0, remaining)
        this.duration = Math.max(0, duration)
    }

    def flash(now : Long, empty : Boolean) : Unit = {
        this.flashUntil = now + GDWeaponHud.FLASH_MILLIS
        this.flashColor = (if (empty) GDWeaponHud.LOW else GDWeaponHud.TEXT)
    }

    def paint(graphics : Graphics, x : Int, y : Int, now : Long) : Unit = {
        if (this.selected_GDWeaponHud == 0) {
            return
        }
        val slot : Slot = this.slots.get(this.selected_GDWeaponHud - 1)
        val color : Int = graphics.getColor()
        val accent : Int = (if (now < this.flashUntil) this.flashColor else (if ((slot.magazine >= 0) && ((slot.magazine * 4) <= slot.capacity)) GDWeaponHud.LOW else GDWeaponHud.ACTIVE))
        GDSettingsDialog.box(graphics, x, y, this.width, this.height, GDWeaponHud.PANEL)
        val label : String = (if (slot.magazine < 0) "Unlimited" else (String.valueOf(slot.magazine) + " / ") + ((if (slot.reserve < 0) "Unlimited" else slot.reserve)))
        GDSettingsDialog.text(graphics, slot.name, x + 8, y + (this.height / 6), GDWeaponHud.TEXT)
        GDSettingsDialog.text(graphics, label, x + 8, y + ((this.height * 2) / 5), accent)
        val fill : Double = (if ((this.remaining > 0) && (this.duration > 0)) Math.max(0, 1 - (this.remaining / this.duration)) else (if (slot.magazine < 0) 1 else slot.magazine.toDouble / slot.capacity))
        graphics.setColor(0xff000000 | accent)
        graphics.fillRect(x + 8, y + ((this.height * 11) / 20), ((this.width - 16) * fill).toInt, 4)

        {
            var i : Int = 0
            while (i < this.slots.size()) {
                val at : Int = 2 + (4 * i)
                val left : Int = x + this.bounds(at)
                val top : Int = y + this.bounds(at + 1)
                val w : Int = this.bounds(at + 2)
                val h : Int = this.bounds(at + 3)
                GDSettingsDialog.box(graphics, left, top, w, h, (if (this.selected_GDWeaponHud == (i + 1)) accent else GDWeaponHud.DISABLED))
                GDSettingsDialog.text(graphics, (if (this.slots.get(i).locked) "-" else Integer.toString(i + 1)), (left + (w / 2)) - 4, top + (h / 2), (if (this.selected_GDWeaponHud == (i + 1)) GDWeaponHud.PANEL else GDWeaponHud.TEXT))
                i += 1
            }
        }
        graphics.setColor(color)
    }

}

object GDWeaponHud {
    val EMPTY : GDWeaponHud = new GDWeaponHud(0, 0, false)

    private val PANEL : Int = 0x142231

    private val TEXT : Int = 0xf3f6ff

    private val ACTIVE : Int = 0x52dcff

    private val LOW : Int = 0xff9455

    private val DISABLED : Int = 0x405063

    private val FLASH_MILLIS : Int = 120

    final class Slot {

        var name : String = ""

        var magazine : Int = scala.compiletime.uninitialized

        var capacity : Int = scala.compiletime.uninitialized

        var reserve : Int = scala.compiletime.uninitialized

        var locked : Boolean = scala.compiletime.uninitialized

    }

    private def ammo(slot : Slot, magazine : Int, capacity : Int, reserve : Int) : Unit = {
        slot.capacity = Math.max(1, capacity)
        slot.magazine = Math.min(slot.capacity, magazine)
        slot.reserve = reserve
    }

}


