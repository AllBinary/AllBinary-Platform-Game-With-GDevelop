/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.javax.microedition.lcdui.Font
import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.game.layer.GDGameLayer

/** Score and retry controls for the GameOverDialog extension. */
final class GDGameOverDialog(param_header : String, param_highScore : String, param_retry : String, param_maximum : Int, param_bounds : Array[Int]) {
    import _root_.org.allbinary.game.canvas.GDGameOverDialog.{EMPTY as _, *}
    def EMPTY : GDGameOverDialog = _root_.org.allbinary.game.canvas.GDGameOverDialog.EMPTY

    private var header : String = scala.compiletime.uninitialized

    private var highScore : String = scala.compiletime.uninitialized

    private var retry : String = scala.compiletime.uninitialized

    private var maximum : Int = scala.compiletime.uninitialized

    private var bounds : Array[Int] = scala.compiletime.uninitialized

    private var ready : Boolean = scala.compiletime.uninitialized

    private var scoreLabel : String = ""

    private var challenge : String = ""

    //Constructor
    {
        val header : String = param_header
        val highScore : String = param_highScore
        val retry : String = param_retry
        val maximum : Int = param_maximum
        val bounds : Array[Int] = param_bounds
        this.header = header
        this.highScore = highScore
        this.retry = retry
        this.maximum = maximum
        this.bounds = bounds
    }

    def reset() : Unit = {
        this.ready = false
    }

    def setScore(score : Int) : Unit = {
        this.scoreLabel = ("You got " + score) + " points!"
        this.challenge = (if (score < this.maximum) ("Can you get " + this.maximum) + " points?" else this.highScore)
        this.ready = true
    }

    def retryClicked(state : GDInstructionState, layer : GDGameLayer) : Boolean = {
        return (this.ready && layer.isVisible()) && (state.titleHit(layer, this.bounds) == 0)
    }

    def paint(graphics : Graphics, x : Int, y : Int, width : Int, height : Int) : Unit = {
        if ((((!this.ready || (width <= 0)) || (height <= 0)) || (this.bounds(0) <= 0)) || (this.bounds(1) <= 0)) {
            return
        }
        val font : Font = graphics.getFont()
        val color : Int = graphics.getColor()
        try {
            val center : Int = x + (width / 2)
            GDSettingsDialog.box(graphics, x, y, width, height, 0x20213b)
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(12, height / 11)))
            GDSettingsDialog.center(graphics, this.header, center, y + (height / 4))
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, height / 16)))
            GDSettingsDialog.center(graphics, this.scoreLabel, center, y + ((height * 2) / 5))
            GDSettingsDialog.center(graphics, this.challenge, center, y + ((height * 3) / 5))
            val left : Int = x + ((this.bounds(2) * width) / this.bounds(0))
            val top : Int = y + ((this.bounds(3) * height) / this.bounds(1))
            val w : Int = (this.bounds(4) * width) / this.bounds(0)
            val h : Int = (this.bounds(5) * height) / this.bounds(1)
            GDSettingsDialog.box(graphics, left, top, w, h, 0x783ac2)
            GDSettingsDialog.center(graphics, this.retry, left + (w / 2), top + (h / 2))
        } finally {
            graphics.setFont(font)
            graphics.setColor(color)
        }
    }

}

object GDGameOverDialog {
    val EMPTY : GDGameOverDialog = new GDGameOverDialog("", "", "", 0, new Array[Int](0))

}


