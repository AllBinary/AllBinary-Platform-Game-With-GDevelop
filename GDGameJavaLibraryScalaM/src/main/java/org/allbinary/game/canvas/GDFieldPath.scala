/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.Arrays
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layer.GDMarchingField
import _root_.org.allbinary.game.layer.GDPrimitiveDrawing

/** A PathPainter stroke advances once per scene frame, even when several conditions inspect it. */
final class GDFieldPath(param_width : Double, param_height : Double, param_minimumLength : Double) {

    private var width : Double = scala.compiletime.uninitialized

    private var height : Double = scala.compiletime.uninitialized

    private var minimumLength : Double = scala.compiletime.uninitialized

    private var x : Array[Double] = new Array[Double](32)

    private var y : Array[Double] = new Array[Double](32)

    private var count : Int = scala.compiletime.uninitialized

    private var frame : Long = -1

    private var length : Double = scala.compiletime.uninitialized

    private var start : Boolean = scala.compiletime.uninitialized

    private var vertex : Boolean = scala.compiletime.uninitialized

    private var done : Boolean = scala.compiletime.uninitialized

    private var drawing : Boolean = scala.compiletime.uninitialized

    var hitX : Double = scala.compiletime.uninitialized

    var hitY : Double = scala.compiletime.uninitialized

    //Constructor
    {
        val width : Double = param_width
        val height : Double = param_height
        val minimumLength : Double = param_minimumLength
        this.width = Math.max(1, width)
        this.height = Math.max(1, height)
        this.minimumLength = minimumLength
    }

    private def append(x : Double, y : Double) : Unit = {
        if (this.count == this.x.length) {
            this.x = Arrays.copyOf(this.x, this.count * 2)
            this.y = Arrays.copyOf(this.y, this.count * 2)
        }
        if (this.count > 0) {
            this.length += Math.hypot(this.x(this.count - 1) - x, this.y(this.count - 1) - y)
        }
        this.x(this.count) = x
        this.y(this.count) = y
        this.count += 1
    }

    def reset(down : Boolean, x : Double, y : Double) : Unit = {
        this.start = false
        this.vertex = false
        this.done = false
        this.drawing = down
        this.count = 0
        this.length = 0
        if (down) {
            this.append(x, y)
        }
    }

    def step(frame : Long, down : Boolean, x : Double, y : Double) : Boolean = {
        if (this.frame == frame) {
            return false
        }
        this.frame = frame
        this.start = false
        this.vertex = false
        this.done = false
        if (!this.drawing && down) {
            this.reset(true, x, y)
            this.start = true
        } else if (this.drawing) {
            val last : Int = this.count - 1
            if ((Math.floor(x / this.width) != Math.floor(this.x(last) / this.width)) || (Math.floor(y / this.height) != Math.floor(this.y(last) / this.height))) {
                this.append(x, y)
                this.vertex = true
            }
            if (!down) {
                this.drawing = false
                this.done = this.length >= this.minimumLength
                this.vertex = false
            }
        }
        return true
    }

    def condition(`type` : String) : Boolean = {
        if (`type`.endsWith("::PathIsStarted")) {
            return this.start
        }
        if (`type`.endsWith("::VertexIsAdded")) {
            return this.vertex
        }
        if (`type`.endsWith("::PathIsDone")) {
            return this.done
        }
        if (`type`.endsWith("::IsDrawingPath")) {
            return this.drawing
        }
        if (`type`.endsWith("::PathIsLongEnough")) {
            return this.length >= this.minimumLength
        }
        if (`type`.endsWith("::HasIntersection")) {
            return this.crossed()
        }
        return false
    }

    private def crossed() : Boolean = {
        val last : Int = this.count - 1
        if (last < 3) {
            return false
        }
        val ax : Double = this.x(last - 1)
        val ay : Double = this.y(last - 1)
        val dx : Double = this.x(last) - ax
        val dy : Double = this.y(last) - ay

        {
            var i : Int = 1
            while (i < (last - 1)) {
                scala.util.boundary { (continue_N82501 : scala.util.boundary.Label[Unit]) ?=>
                    val ex : Double = this.x(i) - this.x(i - 1)
                    val ey : Double = this.y(i) - this.y(i - 1)
                    val divisor : Double = (dx * ey) - (dy * ex)
                    if (divisor == 0) {
                        scala.util.boundary.break()(using continue_N82501)
                    }
                    val ux : Double = this.x(i - 1) - ax
                    val uy : Double = this.y(i - 1) - ay
                    val t : Double = ((ux * ey) - (uy * ex)) / divisor
                    val u : Double = ((ux * dy) - (uy * dx)) / divisor
                    if ((((t >= 0) && (t <= 1)) && (u >= 0)) && (u <= 1)) {
                        this.hitX = ax + (t * dx)
                        this.hitY = ay + (t * dy)
                        return true
                    }
                }
                i += 1
            }
        }
        return false
    }

    def intersects(field : GDMarchingField, x : Double, y : Double) : Boolean = {

        {
            var i : Int = 0
            while (i <= this.count) {
                val px : Double = (if (i == this.count) x else this.x(i))
                val py : Double = (if (i == this.count) y else this.y(i))
                if (field.contains(px, py)) {
                    this.hitX = px
                    this.hitY = py
                    return true
                }
                i += 1
            }
        }
        return false
    }

    def deposit(field : GDMarchingField) : Unit = {

        {
            var i : Int = 1
            while (i < this.count) {
                field.stroke(this.x(i - 1), this.y(i - 1), this.x(i), this.y(i), 10, 1.5, false)
                i += 1
            }
        }
    }

    def display(layer : GDGameLayer, x : Double, y : Double) : Unit = {
        if (!(layer.primitiveDrawing.isInstanceOf[GDPrimitiveDrawing])) {
            return
        }
        val painter : GDPrimitiveDrawing = layer.primitiveDrawing.asInstanceOf[GDPrimitiveDrawing]
        painter.clearShapes()
        if (!this.drawing) {
            return
        }

        {
            var i : Int = 1
            while (i <= this.count) {
                val px : Double = (if (i == this.count) x else this.x(i))
                val py : Double = (if (i == this.count) y else this.y(i))
                painter.draw(false, this.x(i - 1).toInt - layer.getXP(), this.y(i - 1).toInt - layer.getYP(), px.toInt - layer.getXP(), py.toInt - layer.getYP(), 4)
                i += 1
            }
        }
    }

}

object GDFieldPath {
}


