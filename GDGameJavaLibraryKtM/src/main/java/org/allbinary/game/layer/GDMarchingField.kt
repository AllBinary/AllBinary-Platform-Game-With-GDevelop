
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import java.util.Arrays
import javax.microedition.lcdui.Graphics

open class GDMarchingField : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDMarchingField = GDMarchingField(0, 0, 1, 1)

        private fun combine(old: Double, value: Double, operation: String?): Double {
            when (operation!!) {
                "Addition" -> {
                    return old + value
                }
                "Subtraction" -> {
                    return old - value
                }
                "Multiplication" -> {
                    return old * value
                }
                "Minimum" -> {
                    return Math.min(old, value)
                }
                else -> {
                    return Math.max(old, value)
                }
            }
            throw IllegalStateException()
        }

    }

    private var cellWidth: Double = 0.0

    private var cellHeight: Double = 0.0

    private var threshold: Double = 1.0

    private var outside: Boolean = false

    private var interpolated: Boolean = false

    private var territoryBorder: Double = 19.0

    private var values: Array<DoubleArray?>? = null

    private var width: Int = 0

    private var height: Int = 0

    private var runs: IntArray? = IntArray(0)

    private var bounds: IntArray? = IntArray(0)

    private var dirty: Boolean = false

    private var hitboxesDirty: Boolean = false

    private var pixels: IntArray? = IntArray(0)

    private var fill: Int = 0

    private var firstRow: Int = 0

    private var lastRow: Int = 0

    open fun setFill(red: Int, green: Int, blue: Int, alpha: Int) {
        this.fill = (((alpha shl 24) or (red shl 16)) or (green shl 8)) or blue
        this.pixels = IntArray(this.width * this.height)
        this.dirty = true
    }

    open fun fillOpacity(): Int {
        return this.fill ushr 24
    }

    open fun setFillColor(color: Int) {
        val next: Int = (this.fill and -16777216) or (color and 16777215)
        if (this.fill != next && this !== GDMarchingField.EMPTY) {
            this.fill = next
            this.dirty = true
        }
    }

    open fun setFillOpacity(opacity: Int) {
        val next: Int = (this.fill and 16777215) or (Math.max(0, Math.min(255, opacity)) shl 24)
        if (this.fill != next && this !== GDMarchingField.EMPTY) {
            this.fill = next
            this.dirty = true
        }
    }

    open fun threshold(): Double {
        return this.threshold
    }

    open fun cellWidth(): Double {
        return this.cellWidth
    }

    open fun cellHeight(): Double {
        return this.cellHeight
    }

    open fun fillOutside(): Boolean {
        return this.outside
    }

    open fun setInterpolated(value: Boolean) {
        this.interpolated = value
    }

    open fun setThreshold(threshold: Double) {
        if (this !== GDMarchingField.EMPTY && this.threshold != threshold) {
            this.threshold = threshold
            this.dirty = true
            this.hitboxesDirty = true
        }
    }

    open fun setFillOutside(value: Boolean) {
        if (this !== GDMarchingField.EMPTY && this.outside != value) {
            this.outside = value
            this.dirty = true
        }
    }

    open fun setCellSize(width: Double, height: Double) {
        if (this === GDMarchingField.EMPTY || width < 1.0 || height < 1.0 || java.lang.Double.isNaN(width) || java.lang.Double.isNaN(height)) {
            return
        }
        if (width != this.cellWidth || height != this.cellHeight) {
            this.cellWidth = width
            this.cellHeight = height
            if (this.interpolated) {
                this.clear()
            }
            this.dirty = true
            this.hitboxesDirty = true
        }
    }

    open fun valueAt(x: Double, y: Double): Double {
        val column: Int = Math.floor(x / this.cellWidth).toInt()
        val row: Int = Math.floor(y / this.cellHeight).toInt()
        if (row < 0 || column < 0 || row >= this.values!!.size || column >= this.values!![0]!!.size) {
            return 0.0
        }
        if (!this.interpolated) {
            return this.values!![row]!![column]
        }
        if (row + 1 >= this.rows() || column + 1 >= this.columns()) {
            return 0.0
        }
        val gridX: Double = x / this.cellWidth
        val gridY: Double = y / this.cellHeight
        var weighted: Double = 0.0
        var total: Double = 0.0
        var v: Int = row
        while (v <= row + 1) {
            var u: Int = column
            while (u <= column + 1) {
                val distance: Double = Math.hypot(u.toDouble() - gridX, v.toDouble() - gridY)
                if (distance == 0.0) {
                    return this.values!![v]!![u]
                }
                weighted += this.values!![v]!![u] / distance
                total += 1.0 / distance
                u++
            }
            v++
        }
        return weighted / total
    }

    open fun contains(x: Double, y: Double): Boolean {
        if (this.interpolated && this.outside) {
            return this.valueAt(x, y) < this.threshold
        }
        return this.valueAt(x, y) > this.threshold
    }

    open fun initializeTerritory(border: Double) {
        if (this === GDMarchingField.EMPTY) {
            return
        }
        this.territoryBorder = border
        this.clear()
        this.stroke(0.0, 0.0, this.width.toDouble(), 0.0, border, 1.5, false)
        this.stroke(this.width.toDouble(), 0.0, this.width.toDouble(), this.height.toDouble(), border, 1.5, false)
        this.stroke(this.width.toDouble(), this.height.toDouble(), 0.0, this.height.toDouble(), border, 1.5, false)
        this.stroke(0.0, this.height.toDouble(), 0.0, 0.0, border, 1.5, false)
        this.draw()
        this.updateHitboxes()
    }

    open fun completion(): Int {
        val start: Double = this.territoryBorder * 1.5
        val strideX: Double = (this.width.toDouble() - 2.0 * start) / 9.0
        val strideY: Double = (this.height.toDouble() - 2.0 * start) / 9.0
        var count: Int = 0
        var y: Int = 0
        while (y < 10) {
            var x: Int = 0
            while (x < 10) {
                if (this.valueAt(start + x.toDouble() * strideX, start + y.toDouble() * strideY) > 1.0) {
                    count++
                }
                x++
            }
            y++
        }
        return count
    }

    private var floodQueue: IntArray? = IntArray(0)

    private fun visit(x: Int, y: Int, threshold: Double, fillValue: Double, erase: Boolean, count: Int): Int {
        if (x < 0 || x >= this.columns() || y < 0 || y >= this.rows()) {
            return count
        }
        val old: Double = this.values!![y]!![x]
        if (old == fillValue || (if (erase) old <= threshold else old >= threshold)) {
            return count
        }
        this.values!![y]!![x] = fillValue
        this.floodQueue!![count] = y * this.columns() + x
        return count + 1
    }

    open fun flood(originX: Double, originY: Double, limit: Double, thickness: Double, cappingRatio: Double, erase: Boolean) {
        if (this === GDMarchingField.EMPTY) {
            return
        }
        val columns: Int = this.columns()
        val rows: Int = this.rows()
        if (this.floodQueue!!.size < rows * columns) {
            this.floodQueue = IntArray(rows * columns)
        }
        val radius: Double = thickness / this.cellWidth
        val fillValue: Double = if (erase) 0.0 else Math.max(limit, radius * radius * 1024.0 * 1024.0)
        var count: Int = this.visit(Math.round(originX / this.cellWidth).toInt(), Math.round(originY / this.cellHeight).toInt(), limit, fillValue, erase, 0)
        if (count == 0) {
            return
        }
        var i: Int = 0
        while (i < count) {
            val x: Int = this.floodQueue!![i] % columns
            val y: Int = this.floodQueue!![i] / columns
            count = this.visit(x - 1, y, limit, fillValue, erase, count)
            count = this.visit(x + 1, y, limit, fillValue, erase, count)
            count = this.visit(x, y - 1, limit, fillValue, erase, count)
            count = this.visit(x, y + 1, limit, fillValue, erase, count)
            i++
        }
        if (cappingRatio > 0.0 && thickness > 0.0) {
            var i_1: Int = 0
            while (i_1 < count) {
                val x_1: Int = this.floodQueue!![i_1] % columns
                val y_1: Int = this.floodQueue!![i_1] / columns
                if (x_1 > 0 && this.values!![y_1]!![x_1 - 1] != fillValue || x_1 + 1 < columns && this.values!![y_1]!![x_1 + 1] != fillValue || y_1 > 0 && this.values!![y_1 - 1]!![x_1] != fillValue || y_1 + 1 < rows && this.values!![y_1 + 1]!![x_1] != fillValue) {
                    this.stroke(x_1.toDouble() * this.cellWidth, y_1.toDouble() * this.cellHeight, x_1.toDouble() * this.cellWidth, y_1.toDouble() * this.cellHeight, thickness, cappingRatio, erase)
                    this.values!![y_1]!![x_1] = fillValue
                }
                i_1++
            }
        }
        this.dirty = true
        this.hitboxesDirty = true
    }

    open fun width(): Int {
        return this.width
    }

    open fun height(): Int {
        return this.height
    }

    open fun columns(): Int {
        return this.values!![0]!!.size
    }

    open fun rows(): Int {
        return this.values!!.size
    }

    open fun setGridValue(column: Int, row: Int, value: Double) {
        if (this === GDMarchingField.EMPTY || column < 0 || row < 0 || column >= this.columns() || row >= this.rows()) {
            return
        }
        if (this.values!![row]!![column] != value) {
            this.values!![row]!![column] = value
            this.dirty = true
            this.hitboxesDirty = true
        }
    }

    open fun transform(coefficient: Double, offset: Double) {
        if (this === GDMarchingField.EMPTY) {
            return
        }
        for (row in this.values!!) {
            var x: Int = 0
            while (x < row!!.size) {
                row!![x] = if (coefficient == 0.0) offset else coefficient * row!![x] + offset
                x++
            }
        }
        this.dirty = true
        this.hitboxesDirty = true
    }

    open fun clamp(minimum: Double, maximum: Double) {
        if (this === GDMarchingField.EMPTY) {
            return
        }
        for (row in this.values!!) {
            var x: Int = 0
            while (x < row!!.size) {
                row!![x] = Math.max(minimum, Math.min(maximum, row!![x]))
                x++
            }
        }
        this.dirty = true
        this.hitboxesDirty = true
    }

    open fun hill(centerX: Double, centerY: Double, height: Double, radius: Double, opacity: Double, cappingRatio: Double, operation: String?) {
        if (this === GDMarchingField.EMPTY || radius <= 0.0) {
            return
        }
        val peak: Double = Math.max(1.0, height)
        val scale: Double = Math.log(peak) * this.cellWidth * this.cellWidth / (radius * radius)
        val reach: Double = radius * cappingRatio
        val firstX: Int = Math.max(0, Math.floor((centerX - reach) / this.cellWidth).toInt())
        val lastX: Int = Math.min(this.columns() - 1, Math.ceil((centerX + reach) / this.cellWidth).toInt())
        val firstY: Int = Math.max(0, Math.floor((centerY - reach) / this.cellHeight).toInt())
        val lastY: Int = Math.min(this.rows() - 1, Math.ceil((centerY + reach) / this.cellHeight).toInt())
        var y: Int = firstY
        while (y <= lastY) {
            val dy: Double = y.toDouble() - centerY / this.cellHeight
            var x: Int = firstX
            while (x <= lastX) {
                val dx: Double = x.toDouble() - centerX / this.cellWidth
                val distanceSquared: Double = Math.max(1.0 / (1024 * 1024).toDouble(), dx * dx + dy * dy)
                val strength: Double = opacity * peak * Math.exp(-distanceSquared * scale)
                this.setGridValue(x, y, GDMarchingField.combine(this.values!![y]!![x], strength, operation))
                x++
            }
            y++
        }
    }

    open fun normal(pointX: Double, pointY: Double, component: Int): Double {
        if (pointX < 0.0 || pointY < 0.0 || pointX > this.width.toDouble() || pointY > this.height.toDouble()) {
            return 0.0
        }
        if (this.rows() < 3 || this.columns() < 3) {
            return (if (component == 2) 1 else 0).toDouble()
        }
        val gridX: Double = Math.max(1.0, Math.min((this.columns() - 2).toDouble(), pointX / this.cellWidth))
        val gridY: Double = Math.max(1.0, Math.min((this.rows() - 2).toDouble(), pointY / this.cellHeight))
        val column: Int = gridX.toInt()
        val row: Int = gridY.toInt()
        var nx: Double = 0.0
        var ny: Double = 0.0
        var nz: Double = 0.0
        var y: Int = row
        while (y.toDouble() <= Math.ceil(gridY)) {
            var x: Int = column
            while (x.toDouble() <= Math.ceil(gridX)) {
                val z: Double = this.values!![y]!![x]
                val left: Double = this.values!![y]!![x - 1] - z
                val right: Double = this.values!![y]!![x + 1] - z
                val top: Double = this.values!![y - 1]!![x] - z
                val bottom: Double = this.values!![y + 1]!![x] - z
                val l: Double = 1.0 / Math.hypot(1.0, left)
                val r: Double = 1.0 / Math.hypot(1.0, right)
                val t: Double = 1.0 / Math.hypot(1.0, top)
                val b: Double = 1.0 / Math.hypot(1.0, bottom)
                val distance: Double = Math.hypot(gridX - x.toDouble(), gridY - y.toDouble())
                val weight: Double = if (distance == 0.0) 1.0 else 1.0 / distance
                nx += (left * l - right * r) * (t + b) * weight
                ny += (top * t - bottom * b) * (l + r) * weight
                nz += (l + r) * (t + b) * weight
                x++
            }
            y++
        }
        val length: Double = Math.sqrt(nx * nx + ny * ny + nz * nz)
        if (length == 0.0) {
            return (if (component == 2) 1 else 0).toDouble()
        }
        return (if (component == 0) nx else if (component == 1) ny else nz) / length
    }

    open fun merge(source: GDMarchingField?, operation: String?) {
        if (this === GDMarchingField.EMPTY || source === GDMarchingField.EMPTY) {
            return
        }
        val rows: Int = Math.min(this.values!!.size, source!!.values!!.size)
        val columns: Int = Math.min(this.values!![0]!!.size, source!!.values!![0]!!.size)
        var row: Int = 0
        while (row < rows) {
            val output: DoubleArray? = this.values!![row]
            val input: DoubleArray? = source!!.values!![row]
            var column: Int = 0
            while (column < columns) {
                val old: Double = output!![column]
                val value: Double = input!![column]
                output!![column] = GDMarchingField.combine(old, value, operation)
                if (output!![column] != old) {
                    this.dirty = true
                    this.hitboxesDirty = true
                }
                column++
            }
            row++
        }
    }

    open fun clear() {
        val columns: Int = 1 + Math.ceil(this.width.toDouble() / this.cellWidth).toInt()
        val rows: Int = 1 + Math.ceil(this.height.toDouble() / this.cellHeight).toInt()
        if (this.values!!.size != rows || this.values!![0]!!.size != columns) {
            this.values = Array<DoubleArray?>(rows) { DoubleArray(columns) }
        } else {
            for (row in this.values!!) {
                Arrays.fill(row, 0.0)
            }
        }
        this.dirty = true
        this.hitboxesDirty = true
    }

    constructor(width: Int, height: Int, cellWidth: Int, cellHeight: Int) : super() {
        this.width = width
        this.height = height
        this.cellWidth = Math.max(1, cellWidth).toDouble()
        this.cellHeight = Math.max(1, cellHeight).toDouble()
        this.values = kotlin.run { val size_23 = 1 + Math.ceil(height.toDouble() / this.cellHeight).toInt(); val size_24 = 1 + Math.ceil(width.toDouble() / this.cellWidth).toInt(); Array<DoubleArray?>(size_23) { DoubleArray(size_24) } }
    }

    open fun stroke(startX: Double, startY: Double, endX: Double, endY: Double, radius: Double, cap: Double, erase: Boolean) {
        this.stroke(startX, startY, endX, endY, radius, cap, erase, false)
    }

    open fun stroke(startX: Double, startY: Double, endX: Double, endY: Double, radius: Double, cap: Double, erase: Boolean, additive: Boolean) {
        if (radius <= 0.0 || this === GDMarchingField.EMPTY) {
            return
        }
        val dx: Double = endX - startX
        val dy: Double = endY - startY
        val length2: Double = dx * dx + dy * dy
        val r2: Double = radius * radius
        val reach: Double = if (cap <= 0.0) java.lang.Double.POSITIVE_INFINITY else cap * radius
        val firstX: Int = Math.max(0, Math.ceil((Math.min(startX, endX) - reach) / this.cellWidth).toInt())
        val lastX: Int = Math.min(this.values!![0]!!.size - 1, Math.floor((Math.max(startX, endX) + reach) / this.cellWidth).toInt())
        val firstY: Int = Math.max(0, Math.ceil((Math.min(startY, endY) - reach) / this.cellHeight).toInt())
        val lastY: Int = Math.min(this.values!!.size - 1, Math.floor((Math.max(startY, endY) + reach) / this.cellHeight).toInt())
        var row: Int = firstY
        while (row <= lastY) {
            val y: Double = row.toDouble() * this.cellHeight - startY
            var col: Int = firstX
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    col++
                }
                if (!(col <= lastX)) {
                    break
                }
                val x: Double = col.toDouble() * this.cellWidth - startX
                val t: Double = if (length2 == 0.0) 0.0 else Math.max(0.0, Math.min(1.0, (x * dx + y * dy) / length2))
                val a: Double = x - t * dx
                val b: Double = y - t * dy
                val d2: Double = a * a + b * b
                if (cap > 0.0 && d2 > cap * cap * r2) {
                    continue
                }
                val old: Double = this.values!![row]!![col]
                val strength: Double = r2 / Math.max(d2, 1.0E-6)
                val value: Double = if (erase) Math.min(old, d2 / r2) else if (additive) old + strength else Math.max(old, strength)
                if (old != value) {
                    this.values!![row]!![col] = value
                    this.dirty = true
                    this.hitboxesDirty = true
                }
            }
            row++
        }
    }

    private fun spans(vertical: Boolean): IntArray? {
        val across: Int = if (vertical) this.height else this.width
        val along: Int = if (vertical) this.width else this.height
        val step: Double = if (vertical) this.cellHeight else this.cellWidth
        val stride: Double = if (vertical) this.cellWidth else this.cellHeight
        val axis: Int = if (vertical) 1 else 0
        val cells: Int = (if (vertical) this.values!!.size else this.values!![0]!!.size) - 1
        val strips: Int = (if (vertical) this.values!![0]!!.size else this.values!!.size) - 1
        val inverse: Boolean = !vertical && this.outside
        var result: IntArray? = IntArray(128)
        var size: Int = 0
        var offset: Int = 0
        while (offset < along) {
            val index: Int = (offset.toDouble() / stride).toInt()
            if (index >= strips) {
                break
            }
            val fraction: Double = Math.min(1.0, (offset.toDouble() % stride + 0.5) / stride)
            var start: Int = -1
            var previous: Double = 0.0
            var wasInside: Boolean = false
            var i: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    i++
                }
                if (!(i <= cells)) {
                    break
                }
                val lo: Double = if (vertical) this.values!![i]!![index] else this.values!![index]!![i]
                val hi: Double = if (vertical) this.values!![i]!![index + 1] else this.values!![index + 1]!![i]
                val value: Double = lo + (hi - lo) * fraction
                val inside: Boolean = inverse != value >= this.threshold
                if (inside != wasInside || inside && i == cells) {
                    var edge: Int = 0
                    if (inside && wasInside) {
                        edge = across
                    } else if (i == 0) {
                        edge = 0
                    } else {
                        edge = Math.min(across, Math.round(((i - 1).toDouble() + (this.threshold - previous) / (value - previous)) * step).toInt())
                    }
                    if (inside && !wasInside) {
                        start = edge
                    }
                    wasInside = inside
                    if (!inside || i == cells) {
                        if (size + 4 > result!!.size) {
                            result = Arrays.copyOf(result, result!!.size * 2)
                        }
                        val end: Int = if (inside) across else edge
                        val thickness: Int = Math.min(2, along - offset)
                        if (end == start) {
                            previous = value
                            continue
                        }
                        if (size >= 4 && result!![size - 4 + axis] == start && result!![size - 2 + axis] == end - start && result!![size - 3 - axis] + result!![size - 1 - axis] == offset) {
                            result!![size - 1 - axis] += thickness
                            previous = value
                            continue
                        }
                        result!![size++] = if (vertical) offset else start
                        result!![size++] = if (vertical) start else offset
                        result!![size++] = if (vertical) thickness else end - start
                        result!![size++] = if (vertical) end - start else thickness
                    }
                }
                previous = value
            }
            offset += 2
        }
        return Arrays.copyOf(result, size)
    }

    open fun draw() {
        if (this.dirty) {
            this.runs = this.spans(false)
            if (this.pixels!!.size > 0) {
                Arrays.fill(this.pixels, 0)
                this.firstRow = this.height
                this.lastRow = 0
                var i: Int = 0
                while (i < this.runs!!.size) {
                    val top: Int = this.runs!![i + 1]
                    val bottom: Int = top + this.runs!![i + 3]
                    this.firstRow = Math.min(this.firstRow, top)
                    this.lastRow = Math.max(this.lastRow, bottom)
                    var y: Int = top
                    while (y < bottom) {
                        val start: Int = this.width * y + this.runs!![i]
                        Arrays.fill(this.pixels, start, start + this.runs!![i + 2], this.fill)
                        y++
                    }
                    i += 4
                }
            }
            this.dirty = false
        }
    }

    open fun updateHitboxes() {
        if (this.hitboxesDirty) {
            this.bounds = this.spans(true)
            this.hitboxesDirty = false
        }
    }

    open fun hitboxes(): IntArray? {
        return this.bounds
    }

    open fun paintFill(graphics: Graphics?) {
        if (this.lastRow > this.firstRow) {
            graphics!!.drawRGB(this.pixels!!, this.firstRow * this.width, this.width, 0, this.firstRow, this.width, this.lastRow - this.firstRow, true)
        }
    }

    open fun paint(graphics: Graphics?, image: GDWorldImage?, x: Int, y: Int) {
        val spans: IntArray? = this.runs
        var i: Int = 0
        while (i < spans!!.size) {
            image!!.region(graphics, x, y, spans!![i], spans!![i + 1], spans!![i + 2], spans!![i + 3])
            i += 4
        }
    }

}


