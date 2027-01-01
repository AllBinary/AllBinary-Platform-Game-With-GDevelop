/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.Arrays
import _root_.javax.microedition.lcdui.Graphics

/** The FlashTransitionPainter object paints in camera space even if its origin is off screen. */
final class GDFlashTransition(param_clock : GDInstructionState, param_color : Int, param_seconds : Double, param_type : String, param_direction : String, param_opacity : Int) {
    import _root_.org.allbinary.game.canvas.GDFlashTransition.{NONE as _, *}
    def NONE : Array[GDFlashTransition] = _root_.org.allbinary.game.canvas.GDFlashTransition.NONE

    private var clock : GDInstructionState = scala.compiletime.uninitialized

    private var start : Long = scala.compiletime.uninitialized

    private var duration : Long = scala.compiletime.uninitialized

    private var color : Int = scala.compiletime.uninitialized

    private var opacity : Int = scala.compiletime.uninitialized

    private var `type` : String = scala.compiletime.uninitialized

    private var direction : String = scala.compiletime.uninitialized

    private var row : Array[Int] = new Array[Int](0)

    //Constructor
    {
        val clock : GDInstructionState = param_clock
        val color : Int = param_color
        val seconds : Double = param_seconds
        val `type` : String = param_type
        val direction : String = param_direction
        val opacity : Int = param_opacity
        this.clock = clock
        this.start = clock.sceneTime()
        this.duration = Math.max(0L, Math.round(seconds * 1000))
        this.color = color & 0xffffff
        this.opacity = (if (opacity <= 0) 255 else Math.min(255, opacity))
        this.`type` = (if (`type`.isEmpty()) "Flash" else `type`)
        this.direction = direction
    }

    def ended() : Boolean = {
        return (this.clock.sceneTime() - this.start) >= this.duration
    }

    def progress() : Double = {
        val elapsed : Long = Math.max(0L, this.clock.sceneTime() - this.start)
        val t : Double = (if (this.duration == 0) 1 else Math.min(1.0, elapsed.toDouble / this.duration))
        if (this.direction.equals("Backward")) {
            return 1 - t
        }
        if (this.direction.equals("Both")) {
            return Math.min(2 * t, 2 * (1 - t))
        }
        return t
    }

    def paint(graphics : Graphics) : Unit = {
        val progress : Double = this.progress()
        if (progress <= 0) {
            return
        }
        val left : Int = graphics.getClipX()
        val top : Int = graphics.getClipY()
        val width : Int = graphics.getClipWidth()
        val height : Int = graphics.getClipHeight()
        if ((width <= 0) || (height <= 0)) {
            return
        }
        val alpha : Int = (if (this.`type`.equals("Flash")) Math.round(progress * this.opacity).toInt else this.opacity)
        if (alpha == 0) {
            return
        }
        val w : Int = (if (this.`type`.equals("Horizontal")) Math.round(progress * width).toInt else width)
        val h : Int = (if (this.`type`.equals("Vertical")) Math.round(progress * height).toInt else height)
        if ((w == 0) || (h == 0)) {
            return
        }
        val circle : Boolean = this.`type`.equals("Circular") && (progress < 1)
        val radius : Int = Math.ceil(((Math.hypot(width, height) * 0.5) + 1) * progress).toInt
        if (alpha == 255) {
            val original : Int = graphics.getColor()
            try {
                graphics.setColor(0xff000000 | this.color)
                if (circle) {
                    graphics.fillArc((left + (width / 2)) - radius, (top + (height / 2)) - radius, radius * 2, radius * 2, 0, 360)
                } else {
                    graphics.fillRect(left, top, w, h)
                }
            } finally {
                graphics.setColor(original)
            }
            return
        }
        if (this.row.length < w) {
            this.row = new Array[Int](w)
        }
        Arrays.fill(this.row, (alpha << 24) | this.color)

        {
            var y : Int = 0
            while (y < h) {
                scala.util.boundary { (continue_N80443 : scala.util.boundary.Label[Unit]) ?=>
                    var inset : Int = 0
                    if (circle) {
                        val dy : Int = y - (height / 2)
                        if (Math.abs(dy) >= radius) {
                            scala.util.boundary.break()(using continue_N80443)
                        }
                        val half : Int = Math.sqrt((radius.toDouble * radius) - (dy.toDouble * dy)).toInt
                        inset = Math.max(0, (width / 2) - half)
                    }
                    graphics.drawRGB(this.row, 0, w, left + inset, top + y, w - (2 * inset), 1, true)
                }
                y += 1
            }
        }
    }

}

object GDFlashTransition {
    val NONE : Array[GDFlashTransition] = new Array[GDFlashTransition](0)

}


