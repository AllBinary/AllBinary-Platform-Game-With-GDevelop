
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import java.util.ArrayList
import java.util.Arrays
import org.allbinary.util.BasicArrayList
import javax.microedition.lcdui.Graphics

open class GDMinimap : java.lang.Object {
    companion object {
        @JvmField val NONE: GDMinimap = GDMinimap()

    }

    constructor() : super()

    private val dots: ArrayList<IntArray?> = ArrayList<IntArray?>()

    private var pixels: IntArray? = IntArray(0)

    private var used: Int = 0

    private var count: Int = 0

    private var width: Int = 0

    private var height: Int = 0

    private var shiftX: Int = 0

    private var shiftY: Int = 0

    private var follow: Boolean = false

    private var round: Boolean = false

    private var rotate: Boolean = false

    private var sweep: Double = 0.0

    private var speed: Double = 0.0

    private var focusX: Double = 0.0

    private var focusY: Double = 0.0

    private var angle: Double = 0.0

    private var radiusX: Double = 0.0

    private var radiusY: Double = 0.0

    private var scaleX: Double = 0.0

    private var scaleY: Double = 0.0

    open fun begin(map: GDGameLayer?, follow: Boolean, round: Boolean, rotate: Boolean, padding: Double, range: Double, speed: Double, left: Double, top: Double, areaWidth: Double, areaHeight: Double, shiftX: Int, shiftY: Int, elapsed: Long) {
        this.used = 0
        this.width = map!!.gdObject.width
        this.height = map!!.gdObject.height
        this.shiftX = shiftX
        this.shiftY = shiftY
        this.follow = follow
        this.round = round
        this.rotate = rotate
        this.speed = speed
        this.sweep = (this.sweep + elapsed.toDouble() * speed * 0.001) % 360.0
        this.focusX = left + areaWidth / 2.0
        this.focusY = top + areaHeight / 2.0
        this.angle = 0.0
        this.radiusX = Math.max(1.0, this.width.toDouble() / 2.0 - padding)
        this.radiusY = Math.max(1.0, this.height.toDouble() / 2.0 - padding)
        this.scaleX = this.radiusX / Math.max(1.0, if (follow) range else areaWidth / 2.0)
        this.scaleY = this.radiusY / Math.max(1.0, if (follow) range else areaHeight / 2.0)
    }

    open fun focus(candidates: BasicArrayList?) {
        if (!this.follow || candidates!!.size() == 0) {
            return
        }
        val target: GDGameLayer = candidates!!.get(0) as GDGameLayer
        this.focusX = (target.gdObject.CenterX() + this.shiftX - target.viewOriginX).toDouble()
        this.focusY = (target.gdObject.CenterY() + this.shiftY - target.viewOriginY).toDouble()
        if (this.rotate) {
            this.angle = (-target.gdObject.Angle().toInt()).toDouble()
        }
    }

    open fun mark(layers: BasicArrayList?, color: String?, shape: String?, size: Double, edge: Boolean, rotateMarker: Boolean) {
        val rgb: Int = GDRichText.rgb(color)
        val cos: Double = Math.cos(Math.toRadians(this.angle))
        val sin: Double = Math.sin(Math.toRadians(this.angle))
        var i: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                i++
            }
            if (!(i < layers!!.size())) {
                break
            }
            val layer: GDGameLayer = layers!!.get(i) as GDGameLayer
            if (layer.isDestroyed()) {
                continue
            }
            val dx: Double = (layer.gdObject.CenterX() + this.shiftX - layer.viewOriginX).toDouble() - this.focusX
            val dy: Double = (layer.gdObject.CenterY() + this.shiftY - layer.viewOriginY).toDouble() - this.focusY
            var x: Double = (dx * cos - dy * sin) * this.scaleX
            var y: Double = (dy * cos + dx * sin) * this.scaleY
            val distance: Double = if (this.round) Math.hypot(x / this.radiusX, y / this.radiusY) else Math.max(Math.abs(x / this.radiusX), Math.abs(y / this.radiusY))
            if (distance > 1.0) {
                if (!edge) {
                    continue
                }
                x /= distance
                y /= distance
            }
            if (this.used == this.dots.size) {
                this.dots.add(IntArray(6))
            }
            val dot: IntArray? = this.dots.get(this.used++)
            dot!![0] = Math.round(x).toInt()
            dot!![1] = Math.round(y).toInt()
            dot!![2] = rgb
            dot!![3] = Math.max(1, Math.round(size / 2.0).toInt())
            dot!![4] = if ("Square".equals(shape)) 4 else if ("Triangle".equals(shape)) 3 else if ("Star".equals(shape)) 10 else if ("Diamond".equals(shape)) 8 else 0
            dot!![5] = this.angle.toInt() + (if (rotateMarker) layer.gdObject.Angle() else 0).toInt()
        }
    }

    open fun finish() {
        this.count = this.used
    }

    private fun line(x1: Int, y1: Int, x2: Int, y2: Int, rgb: Int) {
        val length: Int = Math.max(1, Math.max(Math.abs(x2 - x1), Math.abs(y2 - y1)))
        var i: Int = 0
        while (i <= length) {
            val x: Int = x1 + Math.round((x2 - x1).toFloat() * i.toFloat() / length.toFloat())
            val y: Int = y1 + Math.round((y2 - y1).toFloat() * i.toFloat() / length.toFloat())
            if (x >= 0 && x < this.width && y >= 0 && y < this.height) {
                this.pixels!![y * this.width + x] = -16777216 or rgb
            }
            i++
        }
    }

    open fun paint(graphics: Graphics?, left: Int, top: Int) {
        if (this.width <= 0 || this.height <= 0) {
            return
        }
        if (this.pixels!!.size != this.width * this.height) {
            this.pixels = IntArray(this.width * this.height)
        } else {
            Arrays.fill(this.pixels, 0)
        }
        val cx: Int = this.width / 2
        val cy: Int = this.height / 2
        if (this.speed != 0.0) {
            this.line(cx, cy, cx + (this.radiusX * Math.cos(Math.toRadians(this.sweep))).toInt(), cy + (this.radiusY * Math.sin(Math.toRadians(this.sweep))).toInt(), 5618585)
        }
        var i: Int = 0
        while (i < this.count) {
            val dot: IntArray? = this.dots.get(i)
            val x: Int = cx + dot!![0]
            val y: Int = cy + dot!![1]
            val r: Int = dot!![3]
            if (dot!![4] == 0 || dot!![4] == 4) {
                var row: Int = -r
                while (row <= r) {
                    val extent: Int = if (dot!![4] == 4) r else Math.sqrt((r * r - row * row).toDouble()).toInt()
                    this.line(x - extent, y + row, x + extent, y + row, dot!![2])
                    row++
                }
            } else {
                val sides: Int = if (dot!![4] == 8) 4 else dot!![4]
                var previousX: Int = x
                var previousY: Int = y
                var point: Int = 0
                while (point <= sides) {
                    val angle: Double = Math.toRadians(dot!![5].toDouble() + point.toDouble() * 360.0 / sides.toDouble())
                    val radius: Int = if (sides == 10 && point % 2 == 1) r / 2 else r
                    val nextX: Int = x + Math.round(radius.toDouble() * Math.cos(angle)).toInt()
                    val nextY: Int = y + Math.round(radius.toDouble() * Math.sin(angle)).toInt()
                    if (point > 0) {
                        this.line(previousX, previousY, nextX, nextY, dot!![2])
                    }
                    previousX = nextX
                    previousY = nextY
                    point++
                }
            }
            i++
        }
        graphics!!.drawRGB(this.pixels!!, 0, this.width, left, top, this.width, this.height, true)
    }

}


