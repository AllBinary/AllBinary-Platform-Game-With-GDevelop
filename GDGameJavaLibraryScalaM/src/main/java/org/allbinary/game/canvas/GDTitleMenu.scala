/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.game.layer.GDGameLayer

/** Selection and hit areas for a sprite-backed GDevelop title menu. */
final class GDTitleMenu(param_horizontal : Boolean, param_keyboard : Boolean, param_names : Array[String], param_bounds : Array[Int]) {
    import _root_.org.allbinary.game.canvas.GDTitleMenu.{EMPTY as _, *}
    def EMPTY : GDTitleMenu = _root_.org.allbinary.game.canvas.GDTitleMenu.EMPTY

    private var horizontal : Boolean = scala.compiletime.uninitialized

    private var keyboard : Boolean = scala.compiletime.uninitialized

    private var names : Array[String] = scala.compiletime.uninitialized

    private var disabled : Array[Boolean] = scala.compiletime.uninitialized

    private var bounds : Array[Int] = scala.compiletime.uninitialized

    private var selected : Int = scala.compiletime.uninitialized

    private var clicked_GDTitleMenu : String = ""

    private var lastFrame : Long = -1

    private var focused : Boolean = scala.compiletime.uninitialized

    private var initialized : Boolean = scala.compiletime.uninitialized

    private var initialVisibility : Boolean = scala.compiletime.uninitialized

    //Constructor
    {
        val horizontal : Boolean = param_horizontal
        val keyboard : Boolean = param_keyboard
        val names : Array[String] = param_names
        val bounds : Array[Int] = param_bounds
        this.horizontal = horizontal
        this.keyboard = keyboard
        this.names = names
        this.disabled = new Array[Boolean](names.length)
        this.bounds = bounds
    }

    def clicked() : String = {
        return this.clicked_GDTitleMenu
    }

    private def move(step : Int) : Unit = {

        {
            var i : Int = 0
            scala.util.boundary { (break_N84718 : scala.util.boundary.Label[Unit]) ?=>
                while (i < this.names.length) {
                    this.selected = ((this.selected + step) + this.names.length) % this.names.length
                    if (!this.disabled(this.selected)) {
                        scala.util.boundary.break()(using break_N84718)
                    }
                    i += 1
                }
            }
        }
    }

    def enable(name : String, enabled : Boolean) : Unit = {

        {
            var i : Int = 0
            while (i < this.names.length) {
                if (this.names(i).equals(name)) {
                    this.disabled(i) = !enabled
                    if (!enabled && (this.selected == i)) {
                        this.move(1)
                    }
                }
                i += 1
            }
        }
    }

    def show(layer : GDGameLayer, visible : Boolean) : Unit = {
        if (!this.initialized) {
            this.initialVisibility = visible
            this.initialized = true
        }
        layer.setVisible(visible)
        this.clicked_GDTitleMenu = ""
        this.focused = false
        this.selected = 0
        if ((this.disabled.length > 0) && this.disabled(0)) {
            this.move(1)
        }
    }

    def reset(layer : GDGameLayer) : Unit = {
        this.lastFrame = -1

        {
            var i : Int = 0
            while (i < this.disabled.length) {
                this.disabled(i) = false
                i += 1
            }
        }
        this.show(layer, this.initialVisibility)
    }

    def input(state : GDInstructionState, layer : GDGameLayer) : Boolean = {
        if (!layer.isVisible() || (this.names.length == 0)) {
            return false
        }
        if (this.lastFrame == state.frameIndex()) {
            return !this.clicked_GDTitleMenu.isEmpty()
        }
        this.lastFrame = state.frameIndex()
        this.clicked_GDTitleMenu = ""
        val hit : Int = state.titleHit(layer, this.bounds)
        if ((hit >= 0) && !this.disabled(hit)) {
            this.selected = hit
            this.focused = true
            this.clicked_GDTitleMenu = this.names(hit)
        } else if (this.keyboard) {
            val next : Boolean = state.justPressed((if (this.horizontal) "Right" else "Down")) || state.justPressed((if (this.horizontal) "d" else "s"))
            val previous : Boolean = state.justPressed((if (this.horizontal) "Left" else "Up")) || state.justPressed((if (this.horizontal) "a" else "w"))
            if (next || previous) {
                this.move((if (next) 1 else -1))
                this.focused = true
            }
            if (!this.disabled(this.selected) && (state.justPressed("Return") || state.justPressed("Space"))) {
                this.clicked_GDTitleMenu = this.names(this.selected)
            }
        }
        return !this.clicked_GDTitleMenu.isEmpty()
    }

    def paint(graphics : Graphics, x : Int, y : Int) : Unit = {

        {
            var i : Int = 0
            while (i < this.names.length) {
                val index : Int = 2 + (4 * i)
                val left : Int = x + this.bounds(index)
                val top : Int = y + this.bounds(index + 1)
                val width : Int = this.bounds(index + 2)
                val height : Int = this.bounds(index + 3)
                if (this.disabled(i)) {
                    graphics.setColor(0x393939)

                    {
                        var row : Int = 0
                        while (row < height) {
                            graphics.fillRect(left, top + row, width, 1)
                            row += 3
                        }
                    }
                } else if (this.focused && (i == this.selected)) {
                    graphics.setColor(0xffffff)
                    graphics.drawRect(left - 2, top - 2, width + 3, height + 3)
                }
                i += 1
            }
        }
    }

}

object GDTitleMenu {
    val EMPTY : GDTitleMenu = new GDTitleMenu(false, false, new Array[String](0), new Array[Int](0))

}


