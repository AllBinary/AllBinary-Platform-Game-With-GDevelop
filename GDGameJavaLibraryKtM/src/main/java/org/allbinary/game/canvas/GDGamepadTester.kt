
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import javax.microedition.lcdui.Font
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layer.GDWorldImage
import javax.microedition.lcdui.Graphics
import javax.microedition.lcdui.Image

open class GDGamepadTester : java.lang.Object {
    companion object {
        @JvmField val NONE: Array<GDGamepadTester?> = arrayOfNulls<GDGamepadTester>(0)

        private val CELL: Int = 100

        private val MARKER: Int = 16

        private val TRAVEL: Int = 34

        private val WHITE: Int = 16777215

    }

    private var state: GDInstructionState? = null

    private val controls: ArrayList<GDGamepadTester.Control?> = ArrayList<GDGamepadTester.Control?>()

    private var sceneWidth: Int = 0

    private var sceneHeight: Int = 0

    private var width: Int = 0

    private var height: Int = 0

    @JvmField var player: Int = 0

    open class Control : java.lang.Object {
        @JvmField var name: String? = null

        @JvmField var frame: String? = null

        @JvmField var button: String? = null

        @JvmField var x: Int = 0

        @JvmField var y: Int = 0

        @JvmField var image: GDWorldImage? = null

        constructor(state: GDInstructionState?, spec: Array<String?>?) : super() {
            this.name = spec!![0]
            this.frame = spec!![1]
            this.image = state!!.worldImage(spec!![2])!![0]
            this.x = java.lang.Double.parseDouble(spec!![3]).toInt()
            this.y = java.lang.Double.parseDouble(spec!![4]).toInt()
            if (this.name!!.endsWith("_Button")) {
                this.button = this.name!!.substring(0, this.name!!.length - 7)
            } else if ("LeftTrigger".equals(this.name)) {
                this.button = "LT"
            } else if ("RightTrigger".equals(this.name)) {
                this.button = "RT"
            } else {
                this.button = this.name
            }
        }

    }

    constructor(state: GDInstructionState?, player: Int, specs: Array<Array<String?>?>?, width: Int, height: Int, sceneWidth: Int, sceneHeight: Int) : super() {
        this.state = state
        this.player = player
        this.width = width
        this.height = height
        this.sceneWidth = sceneWidth
        this.sceneHeight = sceneHeight
        for (spec in specs!!) {
            if (spec!!.size == 5 && !spec!![2]!!.isEmpty()) {
                this.controls.add(GDGamepadTester.Control(state, spec))
            }
        }
    }

    open fun connected(): Boolean {
        return !this.state!!.gamepadType(this.player)!!.isEmpty()
    }

    open fun direction(): String? {
        if (this.state!!.buttonHeld(this.player, "Right")) {
            return "Right"
        }
        if (this.state!!.buttonHeld(this.player, "Left")) {
            return "Left"
        }
        if (this.state!!.buttonHeld(this.player, "Down")) {
            return "Down"
        }
        if (this.state!!.buttonHeld(this.player, "Up")) {
            return "Up"
        }
        return "Default"
    }

    open fun offset(right: Boolean, vertical: Boolean): Int {
        return Math.round(GDGamepadTester.TRAVEL.toFloat() * this.state!!.axisValue(this.player, if (right) "Right" else "Left", if (vertical) "Vertical" else "Horizontal"))
    }

    private fun draw(graphics: Graphics?, control: GDGamepadTester.Control?, left: Int, top: Int, scale: Double, alpha: Int, direction: String?) {
        if ("Dpad".equals(control!!.name) && !direction!!.equals(control!!.frame)) {
            return
        }
        val down: Boolean = this.state!!.buttonHeld(this.player, control!!.button)
        var x: Int = control!!.x
        var y: Int = control!!.y
        var w: Int = GDGamepadTester.CELL
        var h: Int = GDGamepadTester.CELL
        if ("Cursor".equals(control!!.frame)) {
            val right: Boolean = "RightStick".equals(control!!.name)
            w = GDGamepadTester.MARKER
            h = GDGamepadTester.MARKER
            x += (GDGamepadTester.CELL - w) / 2 + this.offset(right, false)
            y += (GDGamepadTester.CELL - h) / 2 + this.offset(right, true)
        } else if ("Bar".equals(control!!.frame)) {
            if (!down) {
                return
            }
            x += 14
            y += 90
            w = 72
            h = 6
        }
        val screenX: Int = left + Math.round(x.toDouble() * scale).toInt()
        val screenY: Int = top + Math.round(y.toDouble() * scale).toInt()
        val screenW: Int = Math.round(w.toDouble() * scale).toInt()
        val screenH: Int = Math.round(h.toDouble() * scale).toInt()
        if (down && !"Bar".equals(control!!.frame)) {
            graphics!!.setColor(-541357)
            graphics!!.fillRect(screenX, screenY, screenW, screenH)
        }
        if (alpha == 255 && screenW == control!!.image!!.getSource()!!.getWidth() && screenH == control!!.image!!.getSource()!!.getHeight()) {
            graphics!!.drawImage(control!!.image!!.getSource()!!, screenX, screenY, Graphics.LEFT or Graphics.TOP)
        } else {
            control!!.image!!.draw(graphics, screenX, screenY, 0, screenW, screenH, (alpha shl 24) or GDGamepadTester.WHITE)
        }
    }

    open fun paint(graphics: Graphics?, layer: GDGameLayer?, x: Int, y: Int) {
        val alpha: Int = layer!!.gdObject.opacity.toInt()
        if (alpha <= 0) {
            return
        }
        val availableWidth: Int = graphics!!.getClipWidth()
        val availableHeight: Int = graphics!!.getClipHeight()
        val scale: Double = if (this.sceneWidth > 0 && this.sceneHeight > 0 && availableWidth > 0 && availableHeight > 0) Math.min(1.0, Math.min(availableWidth.toDouble() / this.sceneWidth.toDouble(), availableHeight.toDouble() / this.sceneHeight.toDouble())) else 1.0
        val left: Int = Math.round(x.toDouble() * scale).toInt()
        val top: Int = Math.round(y.toDouble() * scale).toInt()
        val oldColor: Int = graphics!!.getColor()
        val oldFont: Font? = graphics!!.getFont()
        try {
            val online: Boolean = this.connected()
            graphics!!.setColor(if (online) -12566464 else -14079703)
            graphics!!.fillRect(left, top, Math.round(this.width.toDouble() * scale).toInt(), Math.round(this.height.toDouble() * scale).toInt())
            val direction: String? = this.direction()
            for (control in this.controls) {
                this.draw(graphics, control, left, top, scale, alpha, direction)
            }
            val center: Int = left + Math.round(65.0 * scale).toInt()
            graphics!!.setColor(if (online) -1776412 else -6776680)
            graphics!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(12, (46.0 * scale).toInt()))!!)
            graphics!!.drawString("P" + this.player, center, top + (53.0 * scale).toInt(), Graphics.HCENTER or Graphics.TOP)
            graphics!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(9, (16.0 * scale).toInt()))!!)
            graphics!!.drawString(if (online) "Connected" else "Disconnected", center, top + (123.0 * scale).toInt(), Graphics.HCENTER or Graphics.TOP)
        } finally {
            graphics!!.setFont(oldFont!!)
            graphics!!.setColor(oldColor)
        }
    }

}


