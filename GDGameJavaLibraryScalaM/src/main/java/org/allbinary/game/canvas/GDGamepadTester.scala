/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.javax.microedition.lcdui.Font
import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layer.GDWorldImage

/** Passive GamepadTester row. Only the local input adapter updates controller state. */
final class GDGamepadTester(param_state : GDInstructionState, param_player : Int, param_specs : Array[Array[String]], param_width : Int, param_height : Int, param_sceneWidth : Int, param_sceneHeight : Int) {
    import _root_.org.allbinary.game.canvas.GDGamepadTester.{NONE as _, *}
    def NONE : Array[GDGamepadTester] = _root_.org.allbinary.game.canvas.GDGamepadTester.NONE

    private var state : GDInstructionState = scala.compiletime.uninitialized

    private val controls : ArrayList[Control] = new ArrayList()

    private var sceneWidth : Int = scala.compiletime.uninitialized

    private var sceneHeight : Int = scala.compiletime.uninitialized

    private var width : Int = scala.compiletime.uninitialized

    private var height : Int = scala.compiletime.uninitialized

    var player : Int = scala.compiletime.uninitialized

    //Constructor
    {
        val state : GDInstructionState = param_state
        val player : Int = param_player
        val specs : Array[Array[String]] = param_specs
        val width : Int = param_width
        val height : Int = param_height
        val sceneWidth : Int = param_sceneWidth
        val sceneHeight : Int = param_sceneHeight
        this.state = state
        this.player = player
        this.width = width
        this.height = height
        this.sceneWidth = sceneWidth
        this.sceneHeight = sceneHeight

        {
            val array_N87890 = specs
            var index_N87890 : Int = 0
            while (index_N87890 < array_N87890.length) {
                val spec : Array[String] = array_N87890(index_N87890)
                index_N87890 += 1
                if ((spec.length == 5) && !spec(2).isEmpty()) {
                    this.controls.add(new Control(state, spec))
                }
            }
        }
    }

    def connected() : Boolean = {
        return !this.state.gamepadType(this.player).isEmpty()
    }

    def direction() : String = {
        if (this.state.buttonHeld(this.player, "Right")) {
            return "Right"
        }
        if (this.state.buttonHeld(this.player, "Left")) {
            return "Left"
        }
        if (this.state.buttonHeld(this.player, "Down")) {
            return "Down"
        }
        if (this.state.buttonHeld(this.player, "Up")) {
            return "Up"
        }
        return "Default"
    }

    def offset(right : Boolean, vertical : Boolean) : Int = {
        return Math.round(GDGamepadTester.TRAVEL * this.state.axisValue(this.player, (if (right) "Right" else "Left"), (if (vertical) "Vertical" else "Horizontal")))
    }

    private def draw(graphics : Graphics, control : Control, left : Int, top : Int, scale : Double, alpha : Int, direction : String) : Unit = {
        if ("Dpad".equals(control.name) && !direction.equals(control.frame)) {
            return
        }
        val down : Boolean = this.state.buttonHeld(this.player, control.button)
        var x : Int = control.x
        var y : Int = control.y
        var w : Int = GDGamepadTester.CELL
        var h : Int = GDGamepadTester.CELL
        if ("Cursor".equals(control.frame)) {
            val right : Boolean = "RightStick".equals(control.name)
            w = GDGamepadTester.MARKER
            h = GDGamepadTester.MARKER
            x += ((GDGamepadTester.CELL - w) / 2) + this.offset(right, false)
            y += ((GDGamepadTester.CELL - h) / 2) + this.offset(right, true)
        } else if ("Bar".equals(control.frame)) {
            // The AllBinary adapter supplies digital trigger state.
            if (!down) {
                return
            }
            x += 14
            y += 90
            w = 72
            h = 6
        }
        val screenX : Int = left + Math.round(x * scale).toInt
        val screenY : Int = top + Math.round(y * scale).toInt
        val screenW : Int = Math.round(w * scale).toInt
        val screenH : Int = Math.round(h * scale).toInt
        if (down && !"Bar".equals(control.frame)) {
            graphics.setColor(0xfff7bd53)
            graphics.fillRect(screenX, screenY, screenW, screenH)
        }
        if (((alpha == 255) && (screenW == control.image.getSource().getWidth())) && (screenH == control.image.getSource().getHeight())) {
            graphics.drawImage(control.image.getSource(), screenX, screenY, Graphics.LEFT | Graphics.TOP)
        } else {
            control.image.draw(graphics, screenX, screenY, 0, screenW, screenH, (alpha << 24) | GDGamepadTester.WHITE)
        }
    }

    def paint(graphics : Graphics, layer : GDGameLayer, x : Int, y : Int) : Unit = {
        val alpha : Int = layer.gdObject.opacity.toInt
        if (alpha <= 0) {
            return
        }
        val availableWidth : Int = graphics.getClipWidth()
        val availableHeight : Int = graphics.getClipHeight()
        val scale : Double = (if ((((this.sceneWidth > 0) && (this.sceneHeight > 0)) && (availableWidth > 0)) && (availableHeight > 0)) Math.min(1.0, Math.min(availableWidth.toDouble / this.sceneWidth, availableHeight.toDouble / this.sceneHeight)) else 1)
        val left : Int = Math.round(x * scale).toInt
        val top : Int = Math.round(y * scale).toInt
        val oldColor : Int = graphics.getColor()
        val oldFont : Font = graphics.getFont()
        try {
            val online : Boolean = this.connected()
            // already carries the row opacity, so leave the graphics context opaque.
            graphics.setColor((if (online) 0xff404040 else 0xff292929))
            graphics.fillRect(left, top, Math.round(this.width * scale).toInt, Math.round(this.height * scale).toInt)
            val direction : String = this.direction()

            {
                val iterator_N91621 = this.controls.iterator()
                while (iterator_N91621.hasNext()) {
                    val control : Control = iterator_N91621.next().asInstanceOf[Control]
                    this.draw(graphics, control, left, top, scale, alpha, direction)
                }
            }
            val center : Int = left + Math.round(65 * scale).toInt
            graphics.setColor((if (online) 0xffe4e4e4 else 0xff989898))
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(12, (46 * scale).toInt)))
            graphics.drawString("P" + this.player, center, top + (53 * scale).toInt, Graphics.HCENTER | Graphics.TOP)
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(9, (16 * scale).toInt)))
            graphics.drawString((if (online) "Connected" else "Disconnected"), center, top + (123 * scale).toInt, Graphics.HCENTER | Graphics.TOP)
        } finally {
            graphics.setFont(oldFont)
            graphics.setColor(oldColor)
        }
    }

}

object GDGamepadTester {
    val NONE : Array[GDGamepadTester] = new Array[GDGamepadTester](0)

    private val CELL : Int = 100

    private val MARKER : Int = 16

    private val TRAVEL : Int = 34

    private val WHITE : Int = 0xffffff

    final class Control(param_state : GDInstructionState, param_spec : Array[String]) {

        var name : String = scala.compiletime.uninitialized

        var frame : String = scala.compiletime.uninitialized

        var button : String = scala.compiletime.uninitialized

        var x : Int = scala.compiletime.uninitialized

        var y : Int = scala.compiletime.uninitialized

        var image : GDWorldImage = scala.compiletime.uninitialized

        //Constructor
        {
            val state : GDInstructionState = param_state
            val spec : Array[String] = param_spec
            this.name = spec(0)
            this.frame = spec(1)
            this.image = state.worldImage(spec(2))(0)
            this.x = _root_.java.lang.Double.parseDouble(spec(3)).toInt
            this.y = _root_.java.lang.Double.parseDouble(spec(4)).toInt
            if (this.name.endsWith("_Button")) {
                this.button = this.name.substring(0, this.name.length() - 7)
            } else if ("LeftTrigger".equals(this.name)) {
                this.button = "LT"
            } else if ("RightTrigger".equals(this.name)) {
                this.button = "RT"
            } else {
                this.button = this.name
            }
        }

    }

}


