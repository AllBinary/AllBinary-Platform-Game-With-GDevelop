
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import javax.microedition.lcdui.Graphics
import javax.microedition.lcdui.Image

open class GDScrollView : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDScrollView = GDScrollView()

    }

    private var width: Int = 0

    private var height: Int = 0

    private var track: Int = 0

    private var thumb: Int = 0

    private var stride: Int = 0

    private var limit: Int = 0

    private var pixels: IntArray? = IntArray(0)

    private var view: IntArray? = IntArray(0)

    private var pointer: Int = -1

    private var start: Int = 0

    private var initial: Int = 0

    private var thumbDrag: Boolean = false

    private var page: Boolean = false

    private var offset: Int = 0

    private constructor() : super() {
    }

    constructor(asset: String?, width: Int, height: Int, track: Int, thumb: Int) : super() {
        val atlas: Image? = GDWorldImage.load(asset)
        this.width = width
        this.height = height
        this.track = track
        this.thumb = thumb
        this.stride = atlas!!.getWidth()
        this.limit = atlas!!.getHeight() - height
        if (this.limit < 0 || this.stride < width + track || thumb > height) {
            throw IllegalArgumentException(asset)
        }
        this.pixels = IntArray(this.stride * atlas!!.getHeight())
        this.view = IntArray(width * height)
        atlas!!.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, atlas!!.getHeight())
    }

    open fun position(): Int {
        return this.offset
    }

    open fun range(): Int {
        return this.limit
    }

    private fun thumbY(position: Int): Int {
        return if (this.limit == 0) 0 else Math.round(position.toFloat() * (this.height - this.thumb).toFloat() / this.limit.toFloat())
    }

    open fun drag(id: Int, x: Int, y: Int, currentY: Int, released: Boolean) {
        if (this.limit == 0 || x < 0 || y < 0 || x >= this.width || y >= this.height) {
            return
        }
        if (this.pointer == -1) {
            this.pointer = id
            this.initial = this.offset
            this.start = y
            this.thumbDrag = this.track > 0 && x >= this.width - this.track
            val top: Int = this.thumbY(this.offset)
            this.page = this.thumbDrag && (y < top || y >= top + this.thumb)
        }
        if (this.pointer != id) {
            return
        }
        if (this.page) {
            if (released) {
                this.offset = if (currentY < this.thumbY(this.initial)) 0 else this.limit
            }
        } else {
            val delta: Int = currentY - this.start
            val change: Int = if (this.thumbDrag) Math.round(delta.toFloat() * this.limit.toFloat() / Math.max(1, this.height - this.thumb).toFloat()) else -delta
            this.offset = Math.max(0, Math.min(this.limit, this.initial + change))
        }
        if (released) {
            this.pointer = -1
        }
    }

    open fun end() {
        this.pointer = -1
    }

    open fun paint(graphics: Graphics?, x: Int, y: Int) {
        val position: Int = this.offset
        val top: Int = this.thumbY(position)
        val textWidth: Int = this.width - this.track
        var row: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                row++
            }
            if (!(row < this.height)) {
                break
            }
            val dest: Int = row * this.width
            System.arraycopy(this.pixels, (position + row) * this.stride, this.view, dest, textWidth)
            if (this.track == 0) {
                continue
            }
            System.arraycopy(this.pixels, row * this.stride + textWidth, this.view, dest + textWidth, this.track)
            if (row >= top && row < top + this.thumb) {
                val start: Int = (row - top) * this.stride + this.width
                var col: Int = 0
                while (col < this.track) {
                    val color: Int = this.pixels!![start + col]
                    if (color ushr 24 > 127) {
                        this.view!![dest + textWidth + col] = color
                    }
                    col++
                }
            }
        }
        graphics!!.drawRGB(this.view!!, 0, this.width, x, y, this.width, this.height, true)
    }

}


