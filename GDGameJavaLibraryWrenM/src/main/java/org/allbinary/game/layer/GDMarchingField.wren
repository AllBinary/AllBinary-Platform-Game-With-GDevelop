// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR

// Inverse-square samples in scene space. Render and collision share the same threshold contour. 
class GDMarchingField is JObject {
  javaClassName { "org.allbinary.game.layer.GDMarchingField" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDMarchingField.new(0, 0, 1, 1)
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  cellWidth { _cellWidth }
  cellWidth=(value) { _cellWidth = value }
  cellHeight { _cellHeight }
  cellHeight=(value) { _cellHeight = value }
  threshold { _threshold }
  threshold=(value) { _threshold = value }
  outside { _outside }
  outside=(value) { _outside = value }
  interpolated { _interpolated }
  interpolated=(value) { _interpolated = value }
  territoryBorder { _territoryBorder }
  territoryBorder=(value) { _territoryBorder = value }
  values { _values }
  values=(value) { _values = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  runs { _runs }
  runs=(value) { _runs = value }
  bounds { _bounds }
  bounds=(value) { _bounds = value }
  dirty { _dirty }
  dirty=(value) { _dirty = value }
  hitboxesDirty { _hitboxesDirty }
  hitboxesDirty=(value) { _hitboxesDirty = value }
  pixels { _pixels }
  pixels=(value) { _pixels = value }
  fill { _fill }
  fill=(value) { _fill = value }
  firstRow { _firstRow }
  firstRow=(value) { _firstRow = value }
  lastRow { _lastRow }
  lastRow=(value) { _lastRow = value }
  floodQueue { _floodQueue }
  floodQueue=(value) { _floodQueue = value }

  initZeroes_GDMarchingField() {
    _cellWidth = 0.0
    _cellHeight = 0.0
    _threshold = 0.0
    _outside = false
    _interpolated = false
    _territoryBorder = 0.0
    _values = null
    _width = 0
    _height = 0
    _runs = null
    _bounds = null
    _dirty = false
    _hitboxesDirty = false
    _pixels = null
    _fill = 0
    _firstRow = 0
    _lastRow = 0
    _floodQueue = null
  }
  initFields_GDMarchingField() {
        
        
        _threshold = 1
        
        
        _territoryBorder = 19
        
        
        
        _runs = List.filled(0, 0)
        _bounds = List.filled(0, 0)
        
        
        _pixels = List.filled(0, 0)
        
        
        
        _floodQueue = List.filled(0, 0)
  }
    

    setFill(red, green, blue, alpha) {
        _fill = JR.or(JR.or(JR.or((JR.shl(alpha, 24)), (JR.shl(red, 16))), (JR.shl(green, 8))), blue)
        _pixels = List.filled(JR.imul(_width, _height), 0)
        _dirty = true
    }
    

    fillOpacity() {
        return JR.ushr(_fill, 24)
    }
    

    setFillColor(color) {
        var next = JR.or((JR.and(_fill, 0xff000000)), (JR.and(color, 0xffffff)))
        if (((_fill != next) && (this != GDMarchingField.EMPTY))) {
            _fill = next
            _dirty = true
        }
    }
    

    setFillOpacity(opacity) {
        var next = JR.or((JR.and(_fill, 0xffffff)), (JR.shl((0).max((255).min(opacity)), 24)))
        if (((_fill != next) && (this != GDMarchingField.EMPTY))) {
            _fill = next
            _dirty = true
        }
    }
    

    threshold() {
        return _threshold
    }
    

    cellWidth() {
        return _cellWidth
    }
    

    cellHeight() {
        return _cellHeight
    }
    

    fillOutside() {
        return _outside
    }
    

    setInterpolated(value) {
        _interpolated = value
    }
    

    setThreshold(threshold) {
        if (((this != GDMarchingField.EMPTY) && (_threshold != threshold))) {
            _threshold = threshold
            _dirty = true
            _hitboxesDirty = true
        }
    }
    

    setFillOutside(value) {
        if (((this != GDMarchingField.EMPTY) && (_outside != value))) {
            _outside = value
            _dirty = true
        }
    }
    

    setCellSize(width, height) {
        if ((((((this == GDMarchingField.EMPTY) || (width < 1)) || (height < 1)) || Double.isNaN(width)) || Double.isNaN(height))) {
            return
        }
        if (((width != _cellWidth) || (height != _cellHeight))) {
            _cellWidth = width
            _cellHeight = height
            if (_interpolated) {
                this.clear()
            }
            _dirty = true
            _hitboxesDirty = true
        }
    }
    

    valueAt(x, y) {
        var column = JR.d2i(((x / _cellWidth)).floor)
        var row = JR.d2i(((y / _cellHeight)).floor)
        if (((((row < 0) || (column < 0)) || (row >= _values.count)) || (column >= _values[0].count))) {
            return 0
        }
        if (!_interpolated) {
            return _values[row][column]
        }
        if (((JR.i32(row + 1) >= this.rows()) || (JR.i32(column + 1) >= this.columns()))) {
            return 0
        }
        var gridX = (x / _cellWidth)
        var gridY = (y / _cellHeight)
        var weighted = 0
        var total = 0
        if (true) {
            var v = row
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    v = JR.i32(v + 1)
                }
                jfirst = false
                if (!((v <= JR.i32(row + 1)))) break
            if (true) {
                var u = column
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        u = JR.i32(u + 1)
                    }
                    jfirst = false
                    if (!((u <= JR.i32(column + 1)))) break
                var distance = JR.hypot((u - gridX), (v - gridY))
                if ((distance == 0)) {
                    return _values[v][u]
                }
                weighted = (weighted + (_values[v][u] / distance))
                total = (total + (1 / distance))
                }
            }
            }
        }
        return (weighted / total)
    }
    

    contains(x, y) {
        if ((_interpolated && _outside)) {
            return (this.valueAt(x, y) < _threshold)
        }
        return (this.valueAt(x, y) > _threshold)
    }
    

    initializeTerritory(border) {
        if ((this == GDMarchingField.EMPTY)) {
            return
        }
        _territoryBorder = border
        this.clear()
        this.stroke(0, 0, _width, 0, border, 1.5, false)
        this.stroke(_width, 0, _width, _height, border, 1.5, false)
        this.stroke(_width, _height, 0, _height, border, 1.5, false)
        this.stroke(0, _height, 0, 0, border, 1.5, false)
        this.draw()
        this.updateHitboxes()
    }
    

    completion() {
        var start = (_territoryBorder * 1.5)
        var strideX = (((_width - (2 * start))) / 9)
        var strideY = (((_height - (2 * start))) / 9)
        var count = 0
        if (true) {
            var y = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    y = JR.i32(y + 1)
                }
                jfirst = false
                if (!((y < 10))) break
            if (true) {
                var x = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        x = JR.i32(x + 1)
                    }
                    jfirst = false
                    if (!((x < 10))) break
                if ((this.valueAt((start + (x * strideX)), (start + (y * strideY))) > 1)) {
                    count = JR.i32(count + 1)
                }
                }
            }
            }
        }
        return count
    }
    

    visit(x, y, threshold, fillValue, erase, count) {
        if (((((x < 0) || (x >= this.columns())) || (y < 0)) || (y >= this.rows()))) {
            return count
        }
        var old = _values[y][x]
        if (((old == fillValue) || ((erase ? (old <= threshold) : (old >= threshold))))) {
            return count
        }
        _values[y][x] = fillValue
        _floodQueue[count] = JR.i32(JR.imul(y, this.columns()) + x)
        return JR.i32(count + 1)
    }
    

    flood(originX, originY, limit, thickness, cappingRatio, erase) {
        if ((this == GDMarchingField.EMPTY)) {
            return
        }
        var columns = this.columns()
        var rows = this.rows()
        if ((_floodQueue.count < JR.imul(rows, columns))) {
            _floodQueue = List.filled(JR.imul(rows, columns), 0)
        }
        var radius = (thickness / _cellWidth)
        var fillValue = (erase ? 0 : JR.dmax(limit, (((radius * radius) * 1024) * 1024)))
        var count = this.visit(JR.i32(JR.round((originX / _cellWidth))), JR.i32(JR.round((originY / _cellHeight))), limit, fillValue, erase, 0)
        if ((count == 0)) {
            return
        }
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < count))) break
            var x = JR.irem(_floodQueue[i], columns)
            var y = JR.idiv(_floodQueue[i], columns)
            count = this.visit(JR.i32(x - 1), y, limit, fillValue, erase, count)
            count = this.visit(JR.i32(x + 1), y, limit, fillValue, erase, count)
            count = this.visit(x, JR.i32(y - 1), limit, fillValue, erase, count)
            count = this.visit(x, JR.i32(y + 1), limit, fillValue, erase, count)
            }
        }
        if (((cappingRatio > 0) && (thickness > 0))) {
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < count))) break
                var x = JR.irem(_floodQueue[i], columns)
                var y = JR.idiv(_floodQueue[i], columns)
                if (((((((x > 0) && (_values[y][JR.i32(x - 1)] != fillValue))) || (((JR.i32(x + 1) < columns) && (_values[y][JR.i32(x + 1)] != fillValue)))) || (((y > 0) && (_values[JR.i32(y - 1)][x] != fillValue)))) || (((JR.i32(y + 1) < rows) && (_values[JR.i32(y + 1)][x] != fillValue))))) {
                    this.stroke((x * _cellWidth), (y * _cellHeight), (x * _cellWidth), (y * _cellHeight), thickness, cappingRatio, erase)
                    _values[y][x] = fillValue
                }
                }
            }
        }
        _dirty = true
        _hitboxesDirty = true
    }
    

    width() {
        return _width
    }
    

    height() {
        return _height
    }
    

    columns() {
        return _values[0].count
    }
    

    rows() {
        return _values.count
    }
    

    setGridValue(column, row, value) {
        if ((((((this == GDMarchingField.EMPTY) || (column < 0)) || (row < 0)) || (column >= this.columns())) || (row >= this.rows()))) {
            return
        }
        if ((_values[row][column] != value)) {
            _values[row][column] = value
            _dirty = true
            _hitboxesDirty = true
        }
    }
    

    transform(coefficient, offset) {
        if ((this == GDMarchingField.EMPTY)) {
            return
        }
        for (row in JR.iterable(_values)) {
            if (true) {
                var x = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        x = JR.i32(x + 1)
                    }
                    jfirst = false
                    if (!((x < row.count))) break
                row[x] = ((coefficient == 0) ? offset : ((coefficient * row[x]) + offset))
                }
            }
        }
        _dirty = true
        _hitboxesDirty = true
    }
    

    clamp(minimum, maximum) {
        if ((this == GDMarchingField.EMPTY)) {
            return
        }
        for (row in JR.iterable(_values)) {
            if (true) {
                var x = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        x = JR.i32(x + 1)
                    }
                    jfirst = false
                    if (!((x < row.count))) break
                row[x] = JR.dmax(minimum, JR.dmin(maximum, row[x]))
                }
            }
        }
        _dirty = true
        _hitboxesDirty = true
    }
    

    static combine(old, value, operation) {
        var jswitch0 = operation
        if (jswitch0 == "Addition") {
                return (old + value)
        } else if (jswitch0 == "Subtraction") {
                return (old - value)
        } else if (jswitch0 == "Multiplication") {
                return (old * value)
        } else if (jswitch0 == "Minimum") {
                return JR.dmin(old, value)
        } else {
                return JR.dmax(old, value)
        }
    }
    

    hill(centerX, centerY, height, radius, opacity, cappingRatio, operation) {
        if (((this == GDMarchingField.EMPTY) || (radius <= 0))) {
            return
        }
        var peak = JR.dmax(1, height)
        var scale = ((((peak).log * _cellWidth) * _cellWidth) / ((radius * radius)))
        var reach = (radius * cappingRatio)
        var firstX = (0).max(JR.d2i(((((centerX - reach)) / _cellWidth)).floor))
        var lastX = (JR.i32(this.columns() - 1)).min(JR.d2i(((((centerX + reach)) / _cellWidth)).ceil))
        var firstY = (0).max(JR.d2i(((((centerY - reach)) / _cellHeight)).floor))
        var lastY = (JR.i32(this.rows() - 1)).min(JR.d2i(((((centerY + reach)) / _cellHeight)).ceil))
        if (true) {
            var y = firstY
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    y = JR.i32(y + 1)
                }
                jfirst = false
                if (!((y <= lastY))) break
            var dy = (y - (centerY / _cellHeight))
            if (true) {
                var x = firstX
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        x = JR.i32(x + 1)
                    }
                    jfirst = false
                    if (!((x <= lastX))) break
                var dx = (x - (centerX / _cellWidth))
                var distanceSquared = JR.dmax((1.0 / (JR.imul(1024, 1024))), ((dx * dx) + (dy * dy)))
                var strength = ((opacity * peak) * ((-distanceSquared * scale)).exp)
                this.setGridValue(x, y, GDMarchingField.combine(_values[y][x], strength, operation))
                }
            }
            }
        }
    }
    

    normal(pointX, pointY, component) {
        if (((((pointX < 0) || (pointY < 0)) || (pointX > _width)) || (pointY > _height))) {
            return 0
        }
        if (((this.rows() < 3) || (this.columns() < 3))) {
            return ((component == 2) ? 1 : 0)
        }
        var gridX = JR.dmax(1, JR.dmin(JR.i32(this.columns() - 2), (pointX / _cellWidth)))
        var gridY = JR.dmax(1, JR.dmin(JR.i32(this.rows() - 2), (pointY / _cellHeight)))
        var column = JR.d2i(gridX)
        var row = JR.d2i(gridY)
        var nx = 0
        var ny = 0
        var nz = 0
        if (true) {
            var y = row
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    y = JR.i32(y + 1)
                }
                jfirst = false
                if (!((y <= (gridY).ceil))) break
            if (true) {
                var x = column
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        x = JR.i32(x + 1)
                    }
                    jfirst = false
                    if (!((x <= (gridX).ceil))) break
                var z = _values[y][x]
                var left = (_values[y][JR.i32(x - 1)] - z)
                var right = (_values[y][JR.i32(x + 1)] - z)
                var top = (_values[JR.i32(y - 1)][x] - z)
                var bottom = (_values[JR.i32(y + 1)][x] - z)
                var l = (1 / JR.hypot(1, left))
                var r = (1 / JR.hypot(1, right))
                var t = (1 / JR.hypot(1, top))
                var b = (1 / JR.hypot(1, bottom))
                var distance = JR.hypot((gridX - x), (gridY - y))
                var weight = ((distance == 0) ? 1 : (1 / distance))
                nx = (nx + (((((left * l) - (right * r))) * ((t + b))) * weight))
                ny = (ny + (((((top * t) - (bottom * b))) * ((l + r))) * weight))
                nz = (nz + ((((l + r)) * ((t + b))) * weight))
                }
            }
            }
        }
        var length = ((((nx * nx) + (ny * ny)) + (nz * nz))).sqrt
        if ((length == 0)) {
            return ((component == 2) ? 1 : 0)
        }
        return ((((component == 0) ? nx : ((component == 1) ? ny : nz))) / length)
    }
    

    merge(source, operation) {
        if (((this == GDMarchingField.EMPTY) || (source == GDMarchingField.EMPTY))) {
            return
        }
        var rows = (_values.count).min(source.values.count)
        var columns = (_values[0].count).min(source.values[0].count)
        if (true) {
            var row = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    row = JR.i32(row + 1)
                }
                jfirst = false
                if (!((row < rows))) break
            var output = _values[row]
            var input = source.values[row]
            if (true) {
                var column = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        column = JR.i32(column + 1)
                    }
                    jfirst = false
                    if (!((column < columns))) break
                var old = output[column]
                var value = input[column]
                output[column] = GDMarchingField.combine(old, value, operation)
                if ((output[column] != old)) {
                    _dirty = true
                    _hitboxesDirty = true
                }
                }
            }
            }
        }
    }
    

    clear() {
        var columns = JR.i32(1 + JR.d2i(((_width / _cellWidth)).ceil))
        var rows = JR.i32(1 + JR.d2i(((_height / _cellHeight)).ceil))
        if (((_values.count != rows) || (_values[0].count != columns))) {
            _values = JR.listOf(rows, Fn.new { List.filled(columns, 0.0) })
        } else {
            for (row in JR.iterable(_values)) {
                Arrays.fill(row, 0.0)
            }
        }
        _dirty = true
        _hitboxesDirty = true
    }
    
    construct new(width, height, cellWidth, cellHeight) {
    initZeroes_GDMarchingField()
        super()
        initFields_GDMarchingField()
        _width = width
        _height = height
        _cellWidth = (1).max(cellWidth)
        _cellHeight = (1).max(cellHeight)
        _values = JR.listOf(JR.i32(1 + JR.d2i(((height / _cellHeight)).ceil)), Fn.new { List.filled(JR.i32(1 + JR.d2i(((width / _cellWidth)).ceil)), 0.0) })
    }
    

    stroke(startX, startY, endX, endY, radius, cap, erase) {
        this.stroke(startX, startY, endX, endY, radius, cap, erase, false)
    }
    

    stroke(startX, startY, endX, endY, radius, cap, erase, additive) {
        if (((radius <= 0) || (this == GDMarchingField.EMPTY))) {
            return
        }
        var dx = (endX - startX)
        var dy = (endY - startY)
        var length2 = ((dx * dx) + (dy * dy))
        var r2 = (radius * radius)
        var reach = ((cap <= 0) ? Double.POSITIVE_INFINITY : (cap * radius))
        var firstX = (0).max(JR.d2i(((((JR.dmin(startX, endX) - reach)) / _cellWidth)).ceil))
        var lastX = (JR.i32(_values[0].count - 1)).min(JR.d2i(((((JR.dmax(startX, endX) + reach)) / _cellWidth)).floor))
        var firstY = (0).max(JR.d2i(((((JR.dmin(startY, endY) - reach)) / _cellHeight)).ceil))
        var lastY = (JR.i32(_values.count - 1)).min(JR.d2i(((((JR.dmax(startY, endY) + reach)) / _cellHeight)).floor))
        if (true) {
            var row = firstY
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    row = JR.i32(row + 1)
                }
                jfirst = false
                if (!((row <= lastY))) break
            var y = ((row * _cellHeight) - startY)
            if (true) {
                var col = firstX
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        col = JR.i32(col + 1)
                    }
                    jfirst = false
                    if (!((col <= lastX))) break
                var x = ((col * _cellWidth) - startX)
                var t = ((length2 == 0) ? 0 : JR.dmax(0, JR.dmin(1, ((((x * dx) + (y * dy))) / length2))))
                var a = (x - (t * dx))
                var b = (y - (t * dy))
                var d2 = ((a * a) + (b * b))
                if (((cap > 0) && (d2 > ((cap * cap) * r2)))) {
                    continue
                }
                var old = _values[row][col]
                var strength = (r2 / JR.dmax(d2, 0.000001))
                var value = (erase ? JR.dmin(old, (d2 / r2)) : (additive ? (old + strength) : JR.dmax(old, strength)))
                if ((old != value)) {
                    _values[row][col] = value
                    _dirty = true
                    _hitboxesDirty = true
                }
                }
            }
            }
        }
    }
    

    spans(vertical) {
        var across = (vertical ? _height : _width)
        var along = (vertical ? _width : _height)
        var step = (vertical ? _cellHeight : _cellWidth)
        var stride = (vertical ? _cellWidth : _cellHeight)
        var axis = (vertical ? 1 : 0)
        var cells = JR.i32(((vertical ? _values.count : _values[0].count)) - 1)
        var strips = JR.i32(((vertical ? _values[0].count : _values.count)) - 1)
        var inverse = (!vertical && _outside)
        var result = List.filled(128, 0)
        var size = 0
        if (true) {
            var offset = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    offset = JR.i32(offset + 2)
                }
                jfirst = false
                if (!((offset < along))) break
            var index = JR.d2i(((offset / stride)))
            if ((index >= strips)) {
                break
            }
            var fraction = JR.dmin(1, ((((offset % stride) + 0.5)) / stride))
            var start = -1
            var previous = 0
            var wasInside = false
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i <= cells))) break
                var lo = (vertical ? _values[i][index] : _values[index][i])
                var hi = (vertical ? _values[i][JR.i32(index + 1)] : _values[JR.i32(index + 1)][i])
                var value = (lo + (((hi - lo)) * fraction))
                var inside = (inverse != ((value >= _threshold)))
                if (((inside != wasInside) || ((inside && (i == cells))))) {
                    var edge = 0
                    if ((inside && wasInside)) {
                        edge = across
                    } else if ((i == 0)) {
                        edge = 0
                    } else {
                        edge = (across).min(JR.i32(JR.round((((JR.i32(i - 1) + (((_threshold - previous)) / ((value - previous))))) * step))))
                    }
                    if ((inside && !wasInside)) {
                        start = edge
                    }
                    wasInside = inside
                    if ((!inside || (i == cells))) {
                        if ((JR.i32(size + 4) > result.count)) {
                            result = Arrays.copyOf(result, JR.imul(result.count, 2))
                        }
                        var end = (inside ? across : edge)
                        var thickness = (2).min(JR.i32(along - offset))
                        if ((end == start)) {
                            previous = value
                            continue
                        }
                        if (((((size >= 4) && (result[JR.i32(JR.i32(size - 4) + axis)] == start)) && (result[JR.i32(JR.i32(size - 2) + axis)] == JR.i32(end - start))) && (JR.i32(result[JR.i32(JR.i32(size - 3) - axis)] + result[JR.i32(JR.i32(size - 1) - axis)]) == offset))) {
                            result[JR.i32(JR.i32(size - 1) - axis)] = JR.i32(result[JR.i32(JR.i32(size - 1) - axis)] + thickness)
                            previous = value
                            continue
                        }
                        result[Fn.new {
var jold = size
size = JR.i32(jold + 1)
return jold
}.call()] = (vertical ? offset : start)
                        result[Fn.new {
var jold = size
size = JR.i32(jold + 1)
return jold
}.call()] = (vertical ? start : offset)
                        result[Fn.new {
var jold = size
size = JR.i32(jold + 1)
return jold
}.call()] = (vertical ? thickness : JR.i32(end - start))
                        result[Fn.new {
var jold = size
size = JR.i32(jold + 1)
return jold
}.call()] = (vertical ? JR.i32(end - start) : thickness)
                    }
                }
                previous = value
                }
            }
            }
        }
        return Arrays.copyOf(result, size)
    }
    

    draw() {
        if (_dirty) {
            _runs = this.spans(false)
            if ((_pixels.count > 0)) {
                Arrays.fill(_pixels, 0)
                _firstRow = _height
                _lastRow = 0
                if (true) {
                    var i = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 4)
                        }
                        jfirst = false
                        if (!((i < _runs.count))) break
                    var top = _runs[JR.i32(i + 1)]
                    var bottom = JR.i32(top + _runs[JR.i32(i + 3)])
                    _firstRow = (_firstRow).min(top)
                    _lastRow = (_lastRow).max(bottom)
                    if (true) {
                        var y = top
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                y = JR.i32(y + 1)
                            }
                            jfirst = false
                            if (!((y < bottom))) break
                        var start = JR.i32(JR.imul(_width, y) + _runs[i])
                        Arrays.fill(_pixels, start, JR.i32(start + _runs[JR.i32(i + 2)]), _fill)
                        }
                    }
                    }
                }
            }
            _dirty = false
        }
    }
    

    updateHitboxes() {
        if (_hitboxesDirty) {
            _bounds = this.spans(true)
            _hitboxesDirty = false
        }
    }
    

    hitboxes() {
        return _bounds
    }
    

    paintFill(graphics) {
        if ((_lastRow > _firstRow)) {
            graphics.drawRGB(_pixels, JR.imul(_firstRow, _width), _width, 0, _firstRow, _width, JR.i32(_lastRow - _firstRow), true)
        }
    }
    

    paint(graphics, image, x, y) {
        var spans = _runs
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 4)
                }
                jfirst = false
                if (!((i < spans.count))) break
            image.region(graphics, x, y, spans[i], spans[JR.i32(i + 1)], spans[JR.i32(i + 2)], spans[JR.i32(i + 3)])
            }
        }
    }
}

import "../../../../java/util/Arrays" for Arrays
import "../../../../java/lang/Double" for Double

