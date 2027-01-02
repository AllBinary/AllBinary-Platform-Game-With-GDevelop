
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.Arrays
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layer.GDMarchingField
import org.allbinary.game.layer.GDPrimitiveDrawing

open class GDFieldPath : java.lang.Object {
    private var width: Double = 0.0

    private var height: Double = 0.0

    private var minimumLength: Double = 0.0

    private var x: DoubleArray? = DoubleArray(32)

    private var y: DoubleArray? = DoubleArray(32)

    private var count: Int = 0

    private var frame: Long = -1L

    private var length: Double = 0.0

    private var start: Boolean = false

    private var vertex: Boolean = false

    private var done: Boolean = false

    private var drawing: Boolean = false

    @JvmField var hitX: Double = 0.0

    @JvmField var hitY: Double = 0.0

    constructor(width: Double, height: Double, minimumLength: Double) : super() {
        this.width = Math.max(1.0, width)
        this.height = Math.max(1.0, height)
        this.minimumLength = minimumLength
    }

    private fun append(x: Double, y: Double) {
        if (this.count == this.x!!.size) {
            this.x = Arrays.copyOf(this.x, this.count * 2)
            this.y = Arrays.copyOf(this.y, this.count * 2)
        }
        if (this.count > 0) {
            this.length += Math.hypot(this.x!![this.count - 1] - x, this.y!![this.count - 1] - y)
        }
        this.x!![this.count] = x
        this.y!![this.count] = y
        this.count++
    }

    open fun reset(down: Boolean, x: Double, y: Double) {
        this.start = false
        this.vertex = false
        this.done = false
        this.drawing = down
        this.count = 0
        this.length = 0.0
        if (down) {
            this.append(x, y)
        }
    }

    open fun step(frame: Long, down: Boolean, x: Double, y: Double): Boolean {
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
            val last: Int = this.count - 1
            if (Math.floor(x / this.width) != Math.floor(this.x!![last] / this.width) || Math.floor(y / this.height) != Math.floor(this.y!![last] / this.height)) {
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

    open fun condition(type: String?): Boolean {
        if (type!!.endsWith("::PathIsStarted")) {
            return this.start
        }
        if (type!!.endsWith("::VertexIsAdded")) {
            return this.vertex
        }
        if (type!!.endsWith("::PathIsDone")) {
            return this.done
        }
        if (type!!.endsWith("::IsDrawingPath")) {
            return this.drawing
        }
        if (type!!.endsWith("::PathIsLongEnough")) {
            return this.length >= this.minimumLength
        }
        if (type!!.endsWith("::HasIntersection")) {
            return this.crossed()
        }
        return false
    }

    private fun crossed(): Boolean {
        val last: Int = this.count - 1
        if (last < 3) {
            return false
        }
        val ax: Double = this.x!![last - 1]
        val ay: Double = this.y!![last - 1]
        val dx: Double = this.x!![last] - ax
        val dy: Double = this.y!![last] - ay
        var i: Int = 1
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                i++
            }
            if (!(i < last - 1)) {
                break
            }
            val ex: Double = this.x!![i] - this.x!![i - 1]
            val ey: Double = this.y!![i] - this.y!![i - 1]
            val divisor: Double = dx * ey - dy * ex
            if (divisor == 0.0) {
                continue
            }
            val ux: Double = this.x!![i - 1] - ax
            val uy: Double = this.y!![i - 1] - ay
            val t: Double = (ux * ey - uy * ex) / divisor
            val u: Double = (ux * dy - uy * dx) / divisor
            if (t >= 0.0 && t <= 1.0 && u >= 0.0 && u <= 1.0) {
                this.hitX = ax + t * dx
                this.hitY = ay + t * dy
                return true
            }
        }
        return false
    }

    open fun intersects(field: GDMarchingField?, x: Double, y: Double): Boolean {
        var i: Int = 0
        while (i <= this.count) {
            val px: Double = if (i == this.count) x else this.x!![i]
            val py: Double = if (i == this.count) y else this.y!![i]
            if (field!!.contains(px, py)) {
                this.hitX = px
                this.hitY = py
                return true
            }
            i++
        }
        return false
    }

    open fun deposit(field: GDMarchingField?) {
        var i: Int = 1
        while (i < this.count) {
            field!!.stroke(this.x!![i - 1], this.y!![i - 1], this.x!![i], this.y!![i], 10.0, 1.5, false)
            i++
        }
    }

    open fun display(layer: GDGameLayer?, x: Double, y: Double) {
        if (!(layer!!.primitiveDrawing is GDPrimitiveDrawing)) {
            return
        }
        val painter: GDPrimitiveDrawing = layer!!.primitiveDrawing as GDPrimitiveDrawing
        painter.clearShapes()
        if (!this.drawing) {
            return
        }
        var i: Int = 1
        while (i <= this.count) {
            val px: Double = if (i == this.count) x else this.x!![i]
            val py: Double = if (i == this.count) y else this.y!![i]
            painter.draw(false, this.x!![i - 1].toInt() - layer!!.getXP(), this.y!![i - 1].toInt() - layer!!.getYP(), px.toInt() - layer!!.getXP(), py.toInt() - layer!!.getYP(), 4)
            i++
        }
    }

}


