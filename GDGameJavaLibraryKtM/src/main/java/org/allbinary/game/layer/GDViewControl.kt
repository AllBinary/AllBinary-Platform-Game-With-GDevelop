
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import java.util.Arrays
import javax.microedition.lcdui.Graphics

open class GDViewControl : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDViewControl = GDViewControl()

    }

    constructor() : super()

    private var width: Int = 0

    private var size: Int = 0

    private var color: Int = 0

    private var trackHeight: Int = 0

    private var low: Double = 0.0

    private var high: Double = 0.0

    private var spacing: Double = 0.0

    private var value: Double = 0.0

    private var checkbox: Boolean = false

    private var checked: Boolean = false

    private var readOnly: Boolean = false

    private var topAligned: Boolean = false

    open fun meter(width: Int, height: Int, maximum: Double, value: Double) {
        if (width < 1 || height < 1 || width > 4096 || height > 4096 || width * height > 4194304) {
            throw IllegalArgumentException("Invalid continuous bar dimensions")
        }
        this.slider(width, height, 1, 1603539, 0.0, maximum, 0.0, value)
        this.readOnly = true
        this.topAligned = true
    }

    open fun maximum(): Double {
        return this.high
    }

    open fun isMeter(): Boolean {
        return this.topAligned
    }

    private var border: Boolean = false

    private var left: Int = 0

    private var top: Int = 0

    private var right: Int = 0

    private var bottom: Int = 0

    @JvmField var outline: Int = 0

    @JvmField var thickness: Int = 1

    private var drawBorder: Boolean = false

    open fun parseColor(tint: String?): Int {
        return GDRichText.rgb((tint!! as java.lang.String).replace(" ", ""))
    }

    open fun slider(length: Int, height: Int, thumb: Int, tint: Int, minimum: Double, maximum: Double, interval: Double, initial: Double) {
        this.width = Math.max(1, length)
        this.trackHeight = Math.max(1, height)
        this.size = Math.max(1, thumb)
        this.color = tint
        this.low = minimum
        this.high = maximum
        this.spacing = interval
        this.setValue(initial)
    }

    open fun checkbox(side: Int, tint: Int, initial: Boolean) {
        this.checkbox = true
        this.color = tint
        this.size = side
        this.checked = initial
    }

    open fun setChecked(value: Boolean) {
        this.checked = value
    }

    open fun setReadOnly(readOnly: Boolean) {
        this.readOnly = readOnly
    }

    open fun checked(): Boolean {
        return this.checked
    }

    open fun setValue(next: Double) {
        this.value = Math.min(this.high, Math.max(this.low, next))
    }

    open fun setMaximum(maximum: Double) {
        this.high = Math.max(this.low, maximum)
        this.setValue(this.value)
    }

    open fun value(): Double {
        return this.value
    }

    open fun contains(x: Int, y: Int): Boolean {
        if (this.readOnly) {
            return false
        }
        if (this.checkbox) {
            return x >= 0 && y >= 0 && x < this.size && y < this.size
        }
        return !this.border && x >= -this.size / 2 && x <= this.width + this.size / 2 && Math.abs(y) <= this.size
    }

    open fun input(x: Int, press: Boolean) {
        if (this.readOnly) {
            return
        }
        if (this.checkbox) {
            if (press) {
                this.checked = !this.checked
            }
            return
        }
        val offset: Double = x.toDouble() * (this.high - this.low) / this.width.toDouble()
        if (this.spacing > 0.0) {
            val ticks: Long = Math.round(offset / this.spacing)
            val inverse: Double = 1.0 / this.spacing
            this.setValue(this.low + (if (inverse == Math.rint(inverse)) ticks.toDouble() / inverse else ticks.toDouble() * this.spacing))
        } else {
            this.setValue(this.low + offset)
        }
    }

    open fun rectangle(x1: Int, y1: Int, x2: Int, y2: Int, tint: Int) {
        this.border = true
        this.drawBorder = true
        this.left = x1
        this.top = y1
        this.right = x2
        this.bottom = y2
        this.color = tint
    }

    open fun beginFrame() {
        this.drawBorder = false
    }

    private var pixels: IntArray? = IntArray(0)

    private var lineColor: Int = 0

    private var filledWidth: Int = -1

    private fun paintMeter(graphics: Graphics?, x: Int, y: Int) {
        val filled: Int = if (this.high > this.low) Math.round(this.width.toDouble() * (this.value - this.low) / (this.high - this.low)).toInt() else 0
        val length: Int = this.width * this.trackHeight
        if (length != this.pixels!!.size || filled != this.filledWidth || this.lineColor != this.color) {
            if (this.pixels!!.size != length) {
                this.pixels = IntArray(length)
            }
            this.lineColor = this.color
            this.filledWidth = filled
            val paint: Int = -16777216 or this.color
            var column: Int = 0
            while (column < this.width) {
                this.pixels!![column] = if (column < filled) paint else 1620814264
                column++
            }
            var offset: Int = this.width
            while (offset < length) {
                System.arraycopy(this.pixels, 0, this.pixels, offset, this.width)
                offset += this.width
            }
        }
        graphics!!.drawRGB(this.pixels!!, 0, this.width, x, if (this.topAligned) y else y - this.trackHeight / 2, this.width, this.trackHeight, true)
    }

    private fun edge(graphics: Graphics?, x: Int, y: Int, width: Int, height: Int) {
        val left: Int = Math.max(x, graphics!!.getClipX())
        val top: Int = Math.max(y, graphics!!.getClipY())
        val right: Int = Math.min(x + width, graphics!!.getClipX() + graphics!!.getClipWidth())
        val bottom: Int = Math.min(y + height, graphics!!.getClipY() + graphics!!.getClipHeight())
        if (left >= right || top >= bottom) {
            return
        }
        val length: Int = (right - left) * (bottom - top)
        if (length > this.pixels!!.size || this.lineColor != this.color) {
            this.pixels = IntArray(length)
            this.lineColor = this.color
            Arrays.fill(this.pixels, -16777216 or this.color)
        }
        graphics!!.drawRGB(this.pixels!!, 0, right - left, left, top, right - left, bottom - top, true)
    }

    open fun paint(graphics: Graphics?, x: Int, y: Int) {
        if (this.border) {
            if (this.drawBorder) {
                val width: Int = this.right - this.left
                val height: Int = this.bottom - this.top
                this.edge(graphics, x + this.left, y + this.top, width, this.thickness)
                this.edge(graphics, x + this.left, y + this.bottom - this.thickness, width, this.thickness)
                this.edge(graphics, x + this.left, y + this.top, this.thickness, height)
                this.edge(graphics, x + this.right - this.thickness, y + this.top, this.thickness, height)
            }
            return
        }
        if (this.readOnly && !this.checkbox && (this.topAligned || this.trackHeight >= this.size)) {
            this.paintMeter(graphics, x, y)
            return
        }
        val radius: Int = this.size / 2
        val width_1: Int = if (this.checkbox) this.size else this.width + this.size
        if (width_1 <= 0 || this.size <= 0) {
            return
        }
        if (this.pixels!!.size != width_1 * this.size) {
            this.pixels = IntArray(width_1 * this.size)
        }
        val thumb: Int = radius + (if (this.high > this.low) Math.round(this.width.toDouble() * (this.value - this.low) / (this.high - this.low)).toInt() else 0)
        val ink: Int = -16777216 or this.color
        var row: Int = 0
        while (row < this.size) {
            var column: Int = 0
            while (column < width_1) {
                var pixel: Int = 0
                if (this.checkbox) {
                    val edge: Boolean = row < 2 || column < 2 || row >= this.size - 2 || column >= this.size - 2
                    val tick: Boolean = Math.abs(row + Math.abs(column - this.size / 3) - this.size * 2 / 3) <= 1 && column >= this.size / 6 && column < this.size * 5 / 6
                    pixel = if (edge || this.checked && !tick) ink else -1
                } else {
                    val dx: Int = column - thumb
                    val dy: Int = row - radius
                    if (dx * dx + dy * dy <= radius * radius) {
                        pixel = ink
                    } else if (column >= radius && column < width_1 - radius && row >= radius - this.trackHeight / 2 && row < radius - this.trackHeight / 2 + this.trackHeight) {
                        pixel = if (column < thumb) ink else -6575688
                    }
                }
                this.pixels!![row * width_1 + column] = pixel
                column++
            }
            row++
        }
        graphics!!.drawRGB(this.pixels!!, 0, width_1, if (this.checkbox) x else x - radius, if (this.checkbox) y else y - radius, width_1, this.size, true)
    }

}


