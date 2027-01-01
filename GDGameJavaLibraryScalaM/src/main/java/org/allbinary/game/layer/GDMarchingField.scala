/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.java.util.Arrays
import _root_.javax.microedition.lcdui.Graphics

/** Inverse-square samples in scene space. Render and collision share the same threshold contour. */
final class GDMarchingField(param_width : Int, param_height : Int, param_cellWidth : Int, param_cellHeight : Int) {
    import _root_.org.allbinary.game.layer.GDMarchingField.{EMPTY as _, *}
    def EMPTY : GDMarchingField = _root_.org.allbinary.game.layer.GDMarchingField.EMPTY

    private var cellWidth_GDMarchingField : Double = scala.compiletime.uninitialized

    private var cellHeight_GDMarchingField : Double = scala.compiletime.uninitialized

    private var threshold_GDMarchingField : Double = 1

    private var outside : Boolean = scala.compiletime.uninitialized

    private var interpolated : Boolean = scala.compiletime.uninitialized

    private var territoryBorder : Double = 19

    private var values : Array[Array[Double]] = scala.compiletime.uninitialized

    private var width_GDMarchingField : Int = scala.compiletime.uninitialized

    private var height_GDMarchingField : Int = scala.compiletime.uninitialized

    private var runs : Array[Int] = new Array[Int](0)

    private var bounds : Array[Int] = new Array[Int](0)

    private var dirty : Boolean = scala.compiletime.uninitialized

    private var hitboxesDirty : Boolean = scala.compiletime.uninitialized

    private var pixels : Array[Int] = new Array[Int](0)

    private var fill : Int = scala.compiletime.uninitialized

    private var firstRow : Int = scala.compiletime.uninitialized

    private var lastRow : Int = scala.compiletime.uninitialized

    private var floodQueue : Array[Int] = new Array[Int](0)

    //Constructor
    {
        val width : Int = param_width
        val height : Int = param_height
        val cellWidth : Int = param_cellWidth
        val cellHeight : Int = param_cellHeight
        this.width_GDMarchingField = width
        this.height_GDMarchingField = height
        this.cellWidth_GDMarchingField = Math.max(1, cellWidth)
        this.cellHeight_GDMarchingField = Math.max(1, cellHeight)
        this.values = Array.ofDim[Double](1 + Math.ceil(height / this.cellHeight_GDMarchingField).toInt, 1 + Math.ceil(width / this.cellWidth_GDMarchingField).toInt)
    }

    def setFill(red : Int, green : Int, blue : Int, alpha : Int) : Unit = {
        this.fill = (((alpha << 24) | (red << 16)) | (green << 8)) | blue
        this.pixels = new Array[Int](this.width_GDMarchingField * this.height_GDMarchingField)
        this.dirty = true
    }

    def fillOpacity() : Int = {
        return this.fill >>> 24
    }

    def setFillColor(color : Int) : Unit = {
        val next : Int = (this.fill & 0xff000000) | (color & 0xffffff)
        if ((this.fill != next) && (this ne GDMarchingField.EMPTY)) {
            this.fill = next
            this.dirty = true
        }
    }

    def setFillOpacity(opacity : Int) : Unit = {
        val next : Int = (this.fill & 0xffffff) | (Math.max(0, Math.min(255, opacity)) << 24)
        if ((this.fill != next) && (this ne GDMarchingField.EMPTY)) {
            this.fill = next
            this.dirty = true
        }
    }

    def threshold() : Double = {
        return this.threshold_GDMarchingField
    }

    def cellWidth() : Double = {
        return this.cellWidth_GDMarchingField
    }

    def cellHeight() : Double = {
        return this.cellHeight_GDMarchingField
    }

    def fillOutside() : Boolean = {
        return this.outside
    }

    def setInterpolated(value : Boolean) : Unit = {
        this.interpolated = value
    }

    def setThreshold(threshold : Double) : Unit = {
        if ((this ne GDMarchingField.EMPTY) && (this.threshold_GDMarchingField != threshold)) {
            this.threshold_GDMarchingField = threshold
            this.dirty = true
            this.hitboxesDirty = true
        }
    }

    def setFillOutside(value : Boolean) : Unit = {
        if ((this ne GDMarchingField.EMPTY) && (this.outside != value)) {
            this.outside = value
            this.dirty = true
        }
    }

    def setCellSize(width : Double, height : Double) : Unit = {
        if (((((this eq GDMarchingField.EMPTY) || (width < 1)) || (height < 1)) || _root_.java.lang.Double.isNaN(width)) || _root_.java.lang.Double.isNaN(height)) {
            return
        }
        if ((width != this.cellWidth_GDMarchingField) || (height != this.cellHeight_GDMarchingField)) {
            this.cellWidth_GDMarchingField = width
            this.cellHeight_GDMarchingField = height
            if (this.interpolated) {
                this.clear()
            }
            this.dirty = true
            this.hitboxesDirty = true
        }
    }

    // Early versions used the cell's first vertex. Height-map versions interpolate four samples.
    def valueAt(x : Double, y : Double) : Double = {
        val column : Int = Math.floor(x / this.cellWidth_GDMarchingField).toInt
        val row : Int = Math.floor(y / this.cellHeight_GDMarchingField).toInt
        if ((((row < 0) || (column < 0)) || (row >= this.values.length)) || (column >= this.values(0).length)) {
            return 0
        }
        if (!this.interpolated) {
            return this.values(row)(column)
        }
        if (((row + 1) >= this.rows()) || ((column + 1) >= this.columns())) {
            return 0
        }
        val gridX : Double = x / this.cellWidth_GDMarchingField
        val gridY : Double = y / this.cellHeight_GDMarchingField
        var weighted : Double = 0
        var total : Double = 0

        {
            var v : Int = row
            while (v <= (row + 1)) {

                {
                    var u : Int = column
                    while (u <= (column + 1)) {
                        val distance : Double = Math.hypot(u - gridX, v - gridY)
                        if (distance == 0) {
                            return this.values(v)(u)
                        }
                        weighted += this.values(v)(u) / distance
                        total += 1 / distance
                        u += 1
                    }
                }
                v += 1
            }
        }
        return weighted / total
    }

    def contains(x : Double, y : Double) : Boolean = {
        if (this.interpolated && this.outside) {
            return this.valueAt(x, y) < this.threshold_GDMarchingField
        }
        return this.valueAt(x, y) > this.threshold_GDMarchingField
    }

    def initializeTerritory(border : Double) : Unit = {
        if (this eq GDMarchingField.EMPTY) {
            return
        }
        this.territoryBorder = border
        this.clear()
        this.stroke(0, 0, this.width_GDMarchingField, 0, border, 1.5, false)
        this.stroke(this.width_GDMarchingField, 0, this.width_GDMarchingField, this.height_GDMarchingField, border, 1.5, false)
        this.stroke(this.width_GDMarchingField, this.height_GDMarchingField, 0, this.height_GDMarchingField, border, 1.5, false)
        this.stroke(0, this.height_GDMarchingField, 0, 0, border, 1.5, false)
        this.draw()
        this.updateHitboxes()
    }

    def completion() : Int = {
        val start : Double = this.territoryBorder * 1.5
        val strideX : Double = (this.width_GDMarchingField - (2 * start)) / 9
        val strideY : Double = (this.height_GDMarchingField - (2 * start)) / 9
        var count : Int = 0

        {
            var y : Int = 0
            while (y < 10) {

                {
                    var x : Int = 0
                    while (x < 10) {
                        if (this.valueAt(start + (x * strideX), start + (y * strideY)) > 1) {
                            count += 1
                        }
                        x += 1
                    }
                }
                y += 1
            }
        }
        return count
    }

    private def visit(x : Int, y : Int, threshold : Double, fillValue : Double, erase : Boolean, count : Int) : Int = {
        if ((((x < 0) || (x >= this.columns())) || (y < 0)) || (y >= this.rows())) {
            return count
        }
        val old : Double = this.values(y)(x)
        if ((old == fillValue) || ((if (erase) old <= threshold else old >= threshold))) {
            return count
        }
        this.values(y)(x) = fillValue
        this.floodQueue(count) = (y * this.columns()) + x
        return count + 1
    }

    // Four-neighbour fill, marking on enqueue so each sample occupies at most one queue slot.
    def flood(originX : Double, originY : Double, limit : Double, thickness : Double, cappingRatio : Double, erase : Boolean) : Unit = {
        if (this eq GDMarchingField.EMPTY) {
            return
        }
        val columns : Int = this.columns()
        val rows : Int = this.rows()
        if (this.floodQueue.length < (rows * columns)) {
            this.floodQueue = new Array[Int](rows * columns)
        }
        val radius : Double = thickness / this.cellWidth_GDMarchingField
        val fillValue : Double = (if (erase) 0 else Math.max(limit, ((radius * radius) * 1024) * 1024))
        var count : Int = this.visit(Math.round(originX / this.cellWidth_GDMarchingField).toInt, Math.round(originY / this.cellHeight_GDMarchingField).toInt, limit, fillValue, erase, 0)
        if (count == 0) {
            return
        }

        {
            var i : Int = 0
            while (i < count) {
                val x : Int = this.floodQueue(i) % columns
                val y : Int = this.floodQueue(i) / columns
                count = this.visit(x - 1, y, limit, fillValue, erase, count)
                count = this.visit(x + 1, y, limit, fillValue, erase, count)
                count = this.visit(x, y - 1, limit, fillValue, erase, count)
                count = this.visit(x, y + 1, limit, fillValue, erase, count)
                i += 1
            }
        }
        if ((cappingRatio > 0) && (thickness > 0)) {

            {
                var i : Int = 0
                while (i < count) {
                    val x : Int = this.floodQueue(i) % columns
                    val y : Int = this.floodQueue(i) / columns
                    if (((((x > 0) && (this.values(y)(x - 1) != fillValue)) || (((x + 1) < columns) && (this.values(y)(x + 1) != fillValue))) || ((y > 0) && (this.values(y - 1)(x) != fillValue))) || (((y + 1) < rows) && (this.values(y + 1)(x) != fillValue))) {
                        this.stroke(x * this.cellWidth_GDMarchingField, y * this.cellHeight_GDMarchingField, x * this.cellWidth_GDMarchingField, y * this.cellHeight_GDMarchingField, thickness, cappingRatio, erase)
                        this.values(y)(x) = fillValue
                    }
                    i += 1
                }
            }
        }
        this.dirty = true
        this.hitboxesDirty = true
    }

    def width() : Int = {
        return this.width_GDMarchingField
    }

    def height() : Int = {
        return this.height_GDMarchingField
    }

    def columns() : Int = {
        return this.values(0).length
    }

    def rows() : Int = {
        return this.values.length
    }

    def setGridValue(column : Int, row : Int, value : Double) : Unit = {
        if (((((this eq GDMarchingField.EMPTY) || (column < 0)) || (row < 0)) || (column >= this.columns())) || (row >= this.rows())) {
            return
        }
        if (this.values(row)(column) != value) {
            this.values(row)(column) = value
            this.dirty = true
            this.hitboxesDirty = true
        }
    }

    def transform(coefficient : Double, offset : Double) : Unit = {
        if (this eq GDMarchingField.EMPTY) {
            return
        }

        {
            val array_N77623 = this.values
            var index_N77623 : Int = 0
            while (index_N77623 < array_N77623.length) {
                val row : Array[Double] = array_N77623(index_N77623)
                index_N77623 += 1

                {
                    var x : Int = 0
                    while (x < row.length) {
                        row(x) = (if (coefficient == 0) offset else (coefficient * row(x)) + offset)
                        x += 1
                    }
                }
            }
        }
        this.dirty = true
        this.hitboxesDirty = true
    }

    def clamp(minimum : Double, maximum : Double) : Unit = {
        if (this eq GDMarchingField.EMPTY) {
            return
        }

        {
            val array_N78016 = this.values
            var index_N78016 : Int = 0
            while (index_N78016 < array_N78016.length) {
                val row : Array[Double] = array_N78016(index_N78016)
                index_N78016 += 1

                {
                    var x : Int = 0
                    while (x < row.length) {
                        row(x) = Math.max(minimum, Math.min(maximum, row(x)))
                        x += 1
                    }
                }
            }
        }
        this.dirty = true
        this.hitboxesDirty = true
    }

    // A hill has strength height * opacity at its peak and opacity one radius away.
    def hill(centerX : Double, centerY : Double, height : Double, radius : Double, opacity : Double, cappingRatio : Double, operation : String) : Unit = {
        if ((this eq GDMarchingField.EMPTY) || (radius <= 0)) {
            return
        }
        val peak : Double = Math.max(1, height)
        val scale : Double = ((Math.log(peak) * this.cellWidth_GDMarchingField) * this.cellWidth_GDMarchingField) / (radius * radius)
        val reach : Double = radius * cappingRatio
        val firstX : Int = Math.max(0, Math.floor((centerX - reach) / this.cellWidth_GDMarchingField).toInt)
        val lastX : Int = Math.min(this.columns() - 1, Math.ceil((centerX + reach) / this.cellWidth_GDMarchingField).toInt)
        val firstY : Int = Math.max(0, Math.floor((centerY - reach) / this.cellHeight_GDMarchingField).toInt)
        val lastY : Int = Math.min(this.rows() - 1, Math.ceil((centerY + reach) / this.cellHeight_GDMarchingField).toInt)

        {
            var y : Int = firstY
            while (y <= lastY) {
                val dy : Double = y - (centerY / this.cellHeight_GDMarchingField)

                {
                    var x : Int = firstX
                    while (x <= lastX) {
                        val dx : Double = x - (centerX / this.cellWidth_GDMarchingField)
                        val distanceSquared : Double = Math.max(1.0 / (1024 * 1024), (dx * dx) + (dy * dy))
                        val strength : Double = (opacity * peak) * Math.exp(-distanceSquared * scale)
                        this.setGridValue(x, y, GDMarchingField.combine(this.values(y)(x), strength, operation))
                        x += 1
                    }
                }
                y += 1
            }
        }
    }

    // of the differences between opposite unit edges.
    def normal(pointX : Double, pointY : Double, component : Int) : Double = {
        if ((((pointX < 0) || (pointY < 0)) || (pointX > this.width_GDMarchingField)) || (pointY > this.height_GDMarchingField)) {
            return 0
        }
        if ((this.rows() < 3) || (this.columns() < 3)) {
            return (if (component == 2) 1 else 0)
        }
        val gridX : Double = Math.max(1, Math.min(this.columns() - 2, pointX / this.cellWidth_GDMarchingField))
        val gridY : Double = Math.max(1, Math.min(this.rows() - 2, pointY / this.cellHeight_GDMarchingField))
        val column : Int = gridX.toInt
        val row : Int = gridY.toInt
        var nx : Double = 0
        var ny : Double = 0
        var nz : Double = 0

        {
            var y : Int = row
            while (y <= Math.ceil(gridY)) {

                {
                    var x : Int = column
                    while (x <= Math.ceil(gridX)) {
                        val z : Double = this.values(y)(x)
                        val left : Double = this.values(y)(x - 1) - z
                        val right : Double = this.values(y)(x + 1) - z
                        val top : Double = this.values(y - 1)(x) - z
                        val bottom : Double = this.values(y + 1)(x) - z
                        val l : Double = 1 / Math.hypot(1, left)
                        val r : Double = 1 / Math.hypot(1, right)
                        val t : Double = 1 / Math.hypot(1, top)
                        val b : Double = 1 / Math.hypot(1, bottom)
                        val distance : Double = Math.hypot(gridX - x, gridY - y)
                        val weight : Double = (if (distance == 0) 1 else 1 / distance)
                        nx += (((left * l) - (right * r)) * (t + b)) * weight
                        ny += (((top * t) - (bottom * b)) * (l + r)) * weight
                        nz += ((l + r) * (t + b)) * weight
                        x += 1
                    }
                }
                y += 1
            }
        }
        val length : Double = Math.sqrt(((nx * nx) + (ny * ny)) + (nz * nz))
        if (length == 0) {
            return (if (component == 2) 1 else 0)
        }
        return ((if (component == 0) nx else (if (component == 1) ny else nz))) / length
    }

    def merge(source : GDMarchingField, operation : String) : Unit = {
        if ((this eq GDMarchingField.EMPTY) || (source eq GDMarchingField.EMPTY)) {
            return
        }
        val rows : Int = Math.min(this.values.length, source.values.length)
        val columns : Int = Math.min(this.values(0).length, source.values(0).length)

        {
            var row : Int = 0
            while (row < rows) {
                val output : Array[Double] = this.values(row)
                val input : Array[Double] = source.values(row)

                {
                    var column : Int = 0
                    while (column < columns) {
                        val old : Double = output(column)
                        val value : Double = input(column)
                        output(column) = GDMarchingField.combine(old, value, operation)
                        if (output(column) != old) {
                            this.dirty = true
                            this.hitboxesDirty = true
                        }
                        column += 1
                    }
                }
                row += 1
            }
        }
    }

    def clear() : Unit = {
        val columns : Int = 1 + Math.ceil(this.width_GDMarchingField / this.cellWidth_GDMarchingField).toInt
        val rows : Int = 1 + Math.ceil(this.height_GDMarchingField / this.cellHeight_GDMarchingField).toInt
        if ((this.values.length != rows) || (this.values(0).length != columns)) {
            this.values = Array.ofDim[Double](rows, columns)
        } else {

            {
                val array_N83790 = this.values
                var index_N83790 : Int = 0
                while (index_N83790 < array_N83790.length) {
                    val row : Array[Double] = array_N83790(index_N83790)
                    index_N83790 += 1
                    Arrays.fill(row, 0.0)
                }
            }
        }
        this.dirty = true
        this.hitboxesDirty = true
    }

    def stroke(startX : Double, startY : Double, endX : Double, endY : Double, radius : Double, cap : Double, erase : Boolean) : Unit = {
        this.stroke(startX, startY, endX, endY, radius, cap, erase, false)
    }

    def stroke(startX : Double, startY : Double, endX : Double, endY : Double, radius : Double, cap : Double, erase : Boolean, additive : Boolean) : Unit = {
        if ((radius <= 0) || (this eq GDMarchingField.EMPTY)) {
            return
        }
        val dx : Double = endX - startX
        val dy : Double = endY - startY
        val length2 : Double = (dx * dx) + (dy * dy)
        val r2 : Double = radius * radius
        val reach : Double = (if (cap <= 0) _root_.java.lang.Double.POSITIVE_INFINITY else cap * radius)
        val firstX : Int = Math.max(0, Math.ceil((Math.min(startX, endX) - reach) / this.cellWidth_GDMarchingField).toInt)
        val lastX : Int = Math.min(this.values(0).length - 1, Math.floor((Math.max(startX, endX) + reach) / this.cellWidth_GDMarchingField).toInt)
        val firstY : Int = Math.max(0, Math.ceil((Math.min(startY, endY) - reach) / this.cellHeight_GDMarchingField).toInt)
        val lastY : Int = Math.min(this.values.length - 1, Math.floor((Math.max(startY, endY) + reach) / this.cellHeight_GDMarchingField).toInt)

        {
            var row : Int = firstY
            while (row <= lastY) {
                val y : Double = (row * this.cellHeight_GDMarchingField) - startY

                {
                    var col : Int = firstX
                    while (col <= lastX) {
                        scala.util.boundary { (continue_N85785 : scala.util.boundary.Label[Unit]) ?=>
                            val x : Double = (col * this.cellWidth_GDMarchingField) - startX
                            val t : Double = (if (length2 == 0) 0 else Math.max(0, Math.min(1, ((x * dx) + (y * dy)) / length2)))
                            val a : Double = x - (t * dx)
                            val b : Double = y - (t * dy)
                            val d2 : Double = (a * a) + (b * b)
                            if ((cap > 0) && (d2 > ((cap * cap) * r2))) {
                                scala.util.boundary.break()(using continue_N85785)
                            }
                            val old : Double = this.values(row)(col)
                            val strength : Double = r2 / Math.max(d2, 0.000001)
                            val value : Double = (if (erase) Math.min(old, d2 / r2) else (if (additive) old + strength else Math.max(old, strength)))
                            if (old != value) {
                                this.values(row)(col) = value
                                this.dirty = true
                                this.hitboxesDirty = true
                            }
                        }
                        col += 1
                    }
                }
                row += 1
            }
        }
    }

    private def spans(vertical : Boolean) : Array[Int] = {
        val across : Int = (if (vertical) this.height_GDMarchingField else this.width_GDMarchingField)
        val along : Int = (if (vertical) this.width_GDMarchingField else this.height_GDMarchingField)
        val step : Double = (if (vertical) this.cellHeight_GDMarchingField else this.cellWidth_GDMarchingField)
        val stride : Double = (if (vertical) this.cellWidth_GDMarchingField else this.cellHeight_GDMarchingField)
        val axis : Int = (if (vertical) 1 else 0)
        val cells : Int = ((if (vertical) this.values.length else this.values(0).length)) - 1
        val strips : Int = ((if (vertical) this.values(0).length else this.values.length)) - 1
        val inverse : Boolean = !vertical && this.outside
        var result : Array[Int] = new Array[Int](128)
        var size : Int = 0

        {
            var offset : Int = 0
            scala.util.boundary { (break_N87711 : scala.util.boundary.Label[Unit]) ?=>
                while (offset < along) {
                    val index : Int = (offset / stride).toInt
                    if (index >= strips) {
                        scala.util.boundary.break()(using break_N87711)
                    }
                    val fraction : Double = Math.min(1, ((offset % stride) + 0.5) / stride)
                    var start : Int = -1
                    var previous : Double = 0
                    var wasInside : Boolean = false

                    {
                        var i : Int = 0
                        while (i <= cells) {
                            scala.util.boundary { (continue_N88003 : scala.util.boundary.Label[Unit]) ?=>
                                val lo : Double = (if (vertical) this.values(i)(index) else this.values(index)(i))
                                val hi : Double = (if (vertical) this.values(i)(index + 1) else this.values(index + 1)(i))
                                val value : Double = lo + ((hi - lo) * fraction)
                                val inside : Boolean = inverse != (value >= this.threshold_GDMarchingField)
                                if ((inside != wasInside) || (inside && (i == cells))) {
                                    var edge : Int = 0
                                    if (inside && wasInside) {
                                        edge = across
                                    } else if (i == 0) {
                                        edge = 0
                                    } else {
                                        edge = Math.min(across, Math.round(((i - 1) + ((this.threshold_GDMarchingField - previous) / (value - previous))) * step).toInt)
                                    }
                                    if (inside && !wasInside) {
                                        start = edge
                                    }
                                    wasInside = inside
                                    if (!inside || (i == cells)) {
                                        if ((size + 4) > result.length) {
                                            result = Arrays.copyOf(result, result.length * 2)
                                        }
                                        val end : Int = (if (inside) across else edge)
                                        val thickness : Int = Math.min(2, along - offset)
                                        if (end == start) {
                                            previous = value
                                            scala.util.boundary.break()(using continue_N88003)
                                        }
                                        // Merge adjacent equal strips into one rectangle on flat surfaces.
                                        if ((((size >= 4) && (result((size - 4) + axis) == start)) && (result((size - 2) + axis) == (end - start))) && ((result((size - 3) - axis) + result((size - 1) - axis)) == offset)) {
                                            result((size - 1) - axis) += thickness
                                            previous = value
                                            scala.util.boundary.break()(using continue_N88003)
                                        }
                                        result({ val value_N89601 = size; size += 1; value_N89601 }) = (if (vertical) offset else start)
                                        result({ val value_N89663 = size; size += 1; value_N89663 }) = (if (vertical) start else offset)
                                        result({ val value_N89725 = size; size += 1; value_N89725 }) = (if (vertical) thickness else end - start)
                                        result({ val value_N89800 = size; size += 1; value_N89800 }) = (if (vertical) end - start else thickness)
                                    }
                                }
                                previous = value
                            }
                            i += 1
                        }
                    }
                    offset += 2
                }
            }
        }
        return Arrays.copyOf(result, size)
    }

    def draw() : Unit = {
        if (this.dirty) {
            this.runs = this.spans(false)
            if (this.pixels.length > 0) {
                Arrays.fill(this.pixels, 0)
                this.firstRow = this.height_GDMarchingField
                this.lastRow = 0

                {
                    var i : Int = 0
                    while (i < this.runs.length) {
                        val top : Int = this.runs(i + 1)
                        val bottom : Int = top + this.runs(i + 3)
                        this.firstRow = Math.min(this.firstRow, top)
                        this.lastRow = Math.max(this.lastRow, bottom)

                        {
                            var y : Int = top
                            while (y < bottom) {
                                val start : Int = (this.width_GDMarchingField * y) + this.runs(i)
                                Arrays.fill(this.pixels, start, start + this.runs(i + 2), Integer.valueOf(this.fill))
                                y += 1
                            }
                        }
                        i += 4
                    }
                }
            }
            this.dirty = false
        }
    }

    def updateHitboxes() : Unit = {
        if (this.hitboxesDirty) {
            this.bounds = this.spans(true)
            this.hitboxesDirty = false
        }
    }

    def hitboxes() : Array[Int] = {
        return this.bounds
    }

    def paintFill(graphics : Graphics) : Unit = {
        if (this.lastRow > this.firstRow) {
            graphics.drawRGB(this.pixels, this.firstRow * this.width_GDMarchingField, this.width_GDMarchingField, 0, this.firstRow, this.width_GDMarchingField, this.lastRow - this.firstRow, true)
        }
    }

    def paint(graphics : Graphics, image : GDWorldImage, x : Int, y : Int) : Unit = {
        val spans : Array[Int] = this.runs

        {
            var i : Int = 0
            while (i < spans.length) {
                image.region(graphics, x, y, spans(i), spans(i + 1), spans(i + 2), spans(i + 3))
                i += 4
            }
        }
    }

}

object GDMarchingField {
    val EMPTY : GDMarchingField = new GDMarchingField(0, 0, 1, 1)

    private def combine(old : Double, value : Double, operation : String) : Double = {
        operation match {
            case "Addition" => {
                return old + value
            }
            case "Subtraction" => {
                return old - value
            }
            case "Multiplication" => {
                return old * value
            }
            case "Minimum" => {
                return Math.min(old, value)
            }
            case _ => {
                return Math.max(old, value)
            }
        }
        throw new IllegalStateException()
    }

}


