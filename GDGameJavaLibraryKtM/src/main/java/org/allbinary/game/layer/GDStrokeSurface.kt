
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import java.util.Arrays
import javax.microedition.lcdui.Graphics

open class GDStrokeSurface : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDStrokeSurface = GDStrokeSurface(0, 0)

    }

    private var stride: Int = 0

    private var rows: Int = 0

    private var pixels: IntArray? = null

    private var left: Int = 0

    private var top: Int = 0

    private var right: Int = 0

    private var bottom: Int = 0

    private var color: Int = -16777216

    constructor(width: Int, height: Int) : super() {
        this.stride = width
        this.rows = height
        this.pixels = IntArray(width * height)
        this.left = width
        this.top = height
    }

    open fun width(): Int {
        return Math.max(0, this.right - this.left)
    }

    open fun height(): Int {
        return Math.max(0, this.bottom - this.top)
    }

    open fun left(): Int {
        return this.left
    }

    open fun top(): Int {
        return this.top
    }

    open fun setColor(rgb: Int) {
        if (this !== GDStrokeSurface.EMPTY) {
            this.color = -16777216 or rgb
        }
    }

    open fun clear() {
        if (this.width() == 0) {
            return
        }
        var y: Int = this.top
        while (y < this.bottom) {
            Arrays.fill(this.pixels, y * this.stride + this.left, y * this.stride + this.right, 0)
            y++
        }
        this.left = this.stride
        this.right = 0
        this.top = this.rows
        this.bottom = 0
    }

    open fun stroke(x1: Double, y1: Double, x2: Double, y2: Double, diameter: Double) {
        if (diameter <= 0.0 || this === GDStrokeSurface.EMPTY) {
            return
        }
        val radius: Double = Math.max(0.5, diameter / 2.0)
        val minX: Int = Math.max(0, Math.floor(Math.min(x1, x2) - radius).toInt())
        val minY: Int = Math.max(0, Math.floor(Math.min(y1, y2) - radius).toInt())
        val maxX: Int = Math.min(this.stride - 1, Math.ceil(Math.max(x1, x2) + radius).toInt())
        val maxY: Int = Math.min(this.rows - 1, Math.ceil(Math.max(y1, y2) + radius).toInt())
        val dx: Double = x2 - x1
        val dy: Double = y2 - y1
        val squared: Double = dx * dx + dy * dy
        var y: Int = minY
        while (y <= maxY) {
            var x: Int = minX
            while (x <= maxX) {
                val t: Double = if (squared == 0.0) 0.0 else Math.max(0.0, Math.min(1.0, ((x.toDouble() - x1) * dx + (y.toDouble() - y1) * dy) / squared))
                val rx: Double = x.toDouble() - x1 - t * dx
                val ry: Double = y.toDouble() - y1 - t * dy
                if (rx * rx + ry * ry <= radius * radius) {
                    this.pixels!![y * this.stride + x] = this.color
                    this.left = Math.min(this.left, x)
                    this.top = Math.min(this.top, y)
                    this.right = Math.max(this.right, x + 1)
                    this.bottom = Math.max(this.bottom, y + 1)
                }
                x++
            }
            y++
        }
    }

    open fun pixel(x: Int, y: Int): Int {
        if (x < this.left || x >= this.right || y < this.top || y >= this.bottom) {
            return 0
        }
        return this.pixels!![y * this.stride + x]
    }

    open fun snapshot(): GDStrokeSurface? {
        if (this.width() == 0) {
            return GDStrokeSurface.EMPTY
        }
        val image: GDStrokeSurface = GDStrokeSurface(this.width(), this.height())
        image.left = 0
        image.top = 0
        image.right = image.stride
        image.bottom = image.rows
        var row: Int = 0
        while (row < image.rows) {
            System.arraycopy(this.pixels, (row + this.top) * this.stride + this.left, image.pixels, row * image.stride, image.stride)
            row++
        }
        return image
    }

    open fun paint(graphics: Graphics?, x: Int, y: Int) {
        if (this.width() > 0 && this.height() > 0) {
            graphics!!.drawRGB(this.pixels!!, this.top * this.stride + this.left, this.stride, x + this.left, y + this.top, this.width(), this.height(), true)
        }
    }

}


