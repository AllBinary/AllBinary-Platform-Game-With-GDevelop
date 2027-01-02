
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import java.util.Arrays
import javax.microedition.lcdui.Image

open class GDMutableGrid : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDMutableGrid = GDMutableGrid()

    }

    private var columns: Int = 0

    private var rows: Int = 0

    private var size: Int = 0

    private var stride: Int = 0

    private var ids: IntArray? = IntArray(0)

    private var source: IntArray? = IntArray(0)

    private var picture: IntArray? = IntArray(0)

    private var solid: BooleanArray? = BooleanArray(0)

    @JvmField var bounds: IntArray? = IntArray(0)

    private constructor() : super() {
    }

    constructor(map: GDGameLayer?, resource: String?, columns: Int, rows: Int, size: Int, cells: String?, collision: String?) : super() {
        this.columns = columns
        this.rows = rows
        this.size = size
        val image: Image? = GDWorldImage.load(resource)
        this.stride = image!!.getWidth()
        this.source = IntArray(this.stride * image!!.getHeight())
        image!!.getRGB(this.source, 0, this.stride, 0, 0, this.stride, image!!.getHeight())
        this.solid = BooleanArray(this.stride / size * (image!!.getHeight() / size))
        for (token in (collision!! as java.lang.String).split(",")) {
            if (!(token!! as java.lang.String).trim().isEmpty()) {
                this.solid!![java.lang.Integer.parseInt((token!! as java.lang.String).trim())] = true
            }
        }
        this.picture = IntArray(columns * rows * size * size)
        val tokens: Array<String?> = (cells!! as java.lang.String).split(",")
        if (tokens.size != columns * rows) {
            throw IllegalArgumentException("Bad grid length")
        }
        this.ids = IntArray(tokens.size)
        var i: Int = 0
        while (i < this.ids!!.size) {
            this.ids!![i] = java.lang.Integer.parseInt(tokens[i])
            this.copyCell(i)
            i++
        }
        this.rebuild(map)
    }

    private fun copyCell(at: Int) {
        val id: Int = this.ids!![at]
        val across: Int = this.stride / this.size
        val from: Int = (id / across * this.stride + id % across) * this.size
        val width: Int = this.columns * this.size
        val to: Int = (at / this.columns * width + at % this.columns) * this.size
        var y: Int = 0
        while (y < this.size) {
            if (id < 0) {
                Arrays.fill(this.picture, to + y * width, to + y * width + this.size, 0)
            } else {
                System.arraycopy(this.source, from + y * this.stride, this.picture, to + y * width, this.size)
            }
            y++
        }
    }

    private fun rebuild(map: GDGameLayer?) {
        map!!.worldImage!![0]!!.setFrame(this.picture)
        val rectangles: IntArray = IntArray(this.ids!!.size * 4)
        var used: Int = 0
        var i: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                i++
            }
            if (!(i < this.ids!!.size)) {
                break
            }
            val id: Int = this.ids!![i]
            if (id < 0 || !this.solid!![id]) {
                continue
            }
            val x: Int = i % this.columns
            val y: Int = i / this.columns
            val left: Int = x * map!!.gdObject.width / this.columns
            val top: Int = y * map!!.gdObject.height / this.rows
            rectangles[used++] = left
            rectangles[used++] = top
            rectangles[used++] = (x + 1) * map!!.gdObject.width / this.columns - left
            rectangles[used++] = (y + 1) * map!!.gdObject.height / this.rows - top
        }
        this.bounds = Arrays.copyOf(rectangles, used)
        map!!.tileSurfaces = Arrays.copyOf(this.bounds, this.bounds!!.size)!!
        var r: Int = 0
        while (r < used) {
            map!!.tileSurfaces[r + 2] += map!!.tileSurfaces[r]
            map!!.tileSurfaces[r + 3] += map!!.tileSurfaces[r + 1]
            r += 4
        }
    }

    open fun at(map: GDGameLayer?, cursor: GDGameLayer?): Int {
        val x: Int = cursor!!.gdObject.CenterX() - map!!.gdObject.X()
        val y: Int = cursor!!.gdObject.CenterY() - map!!.gdObject.Y()
        if (x < 0 || y < 0 || x >= map!!.gdObject.width || y >= map!!.gdObject.height) {
            return -1
        }
        return y * this.rows / map!!.gdObject.height * this.columns + x * this.columns / map!!.gdObject.width
    }

    open fun id(cell: Int): Int {
        return if (cell < 0 || cell >= this.ids!!.size) -1 else this.ids!![cell]
    }

    open fun set(map: GDGameLayer?, cell: Int, value: Int) {
        if (cell < 0 || cell >= this.ids!!.size || value < -1 || value >= this.solid!!.size || this.ids!![cell] == value) {
            return
        }
        this.ids!![cell] = value
        this.copyCell(cell)
        this.rebuild(map)
    }

    open fun snap(map: GDGameLayer?, cursor: GDGameLayer?, cell: Int) {
        if (cell < 0) {
            return
        }
        val x: Int = map!!.gdObject.X() + (2 * (cell % this.columns) + 1) * map!!.gdObject.width / (2 * this.columns)
        val y: Int = map!!.gdObject.Y() + (2 * (cell / this.columns) + 1) * map!!.gdObject.height / (2 * this.rows)
        cursor!!.setPosition(x - cursor!!.gdObject.width / 2, y - cursor!!.gdObject.height / 2, cursor!!.getZP())
        cursor!!.updateGDObject(0L)
    }

}


