// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
class GDFieldPath is JObject {
  javaClassName { "org.allbinary.game.canvas.GDFieldPath" }

  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  minimumLength { _minimumLength }
  minimumLength=(value) { _minimumLength = value }
  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }
  count { _count }
  count=(value) { _count = value }
  frame { _frame }
  frame=(value) { _frame = value }
  length { _length }
  length=(value) { _length = value }
  start { _start }
  start=(value) { _start = value }
  vertex { _vertex }
  vertex=(value) { _vertex = value }
  done { _done }
  done=(value) { _done = value }
  drawing { _drawing }
  drawing=(value) { _drawing = value }
  hitX { _hitX }
  hitX=(value) { _hitX = value }
  hitY { _hitY }
  hitY=(value) { _hitY = value }

  initZeroes_GDFieldPath() {
    _width = 0.0
    _height = 0.0
    _minimumLength = 0.0
    _x = null
    _y = null
    _count = 0
    _frame = 0
    _length = 0.0
    _start = false
    _vertex = false
    _done = false
    _drawing = false
    _hitX = 0.0
    _hitY = 0.0
  }
  initFields_GDFieldPath() {
        
        
        
        _x = List.filled(32, 0.0)
        _y = List.filled(32, 0.0)
        
        _frame = -1
        
        
        
        
        
        
        
  }
    
    construct new(width, height, minimumLength) {
    initZeroes_GDFieldPath()
        super()
        initFields_GDFieldPath()
        _width = JR.dmax(1, width)
        _height = JR.dmax(1, height)
        _minimumLength = minimumLength
    }
    

    append(x, y) {
        if ((_count == _x.count)) {
            _x = Arrays.copyOf(_x, JR.imul(_count, 2))
            _y = Arrays.copyOf(_y, JR.imul(_count, 2))
        }
        if ((_count > 0)) {
            _length = (_length + JR.hypot((_x[JR.i32(_count - 1)] - x), (_y[JR.i32(_count - 1)] - y)))
        }
        _x[_count] = x
        _y[_count] = y
        _count = JR.i32(_count + 1)
    }
    

    reset(down, x, y) {
        _start = false
        _vertex = false
        _done = false
        _drawing = down
        _count = 0
        _length = 0
        if (down) {
            this.append(x, y)
        }
    }
    

    step(frame, down, x, y) {
        if ((_frame == frame)) {
            return false
        }
        _frame = frame
        _start = false
        _vertex = false
        _done = false
        if ((!_drawing && down)) {
            this.reset(true, x, y)
            _start = true
        } else if (_drawing) {
            var last = JR.i32(_count - 1)
            if (((((x / _width)).floor != ((_x[last] / _width)).floor) || (((y / _height)).floor != ((_y[last] / _height)).floor))) {
                this.append(x, y)
                _vertex = true
            }
            if (!down) {
                _drawing = false
                _done = (_length >= _minimumLength)
                _vertex = false
            }
        }
        return true
    }
    

    condition(type) {
        if (type.endsWith("::PathIsStarted")) {
            return _start
        }
        if (type.endsWith("::VertexIsAdded")) {
            return _vertex
        }
        if (type.endsWith("::PathIsDone")) {
            return _done
        }
        if (type.endsWith("::IsDrawingPath")) {
            return _drawing
        }
        if (type.endsWith("::PathIsLongEnough")) {
            return (_length >= _minimumLength)
        }
        if (type.endsWith("::HasIntersection")) {
            return this.crossed()
        }
        return false
    }
    

    crossed() {
        var last = JR.i32(_count - 1)
        if ((last < 3)) {
            return false
        }
        var ax = _x[JR.i32(last - 1)]
        var ay = _y[JR.i32(last - 1)]
        var dx = (_x[last] - ax)
        var dy = (_y[last] - ay)
        if (true) {
            var i = 1
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < JR.i32(last - 1)))) break
            var ex = (_x[i] - _x[JR.i32(i - 1)])
            var ey = (_y[i] - _y[JR.i32(i - 1)])
            var divisor = ((dx * ey) - (dy * ex))
            if ((divisor == 0)) {
                continue
            }
            var ux = (_x[JR.i32(i - 1)] - ax)
            var uy = (_y[JR.i32(i - 1)] - ay)
            var t = ((((ux * ey) - (uy * ex))) / divisor)
            var u = ((((ux * dy) - (uy * dx))) / divisor)
            if (((((t >= 0) && (t <= 1)) && (u >= 0)) && (u <= 1))) {
                _hitX = (ax + (t * dx))
                _hitY = (ay + (t * dy))
                return true
            }
            }
        }
        return false
    }
    

    intersects(field, x, y) {
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i <= _count))) break
            var px = ((i == _count) ? x : _x[i])
            var py = ((i == _count) ? y : _y[i])
            if (field.contains(px, py)) {
                _hitX = px
                _hitY = py
                return true
            }
            }
        }
        return false
    }
    

    deposit(field) {
        if (true) {
            var i = 1
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _count))) break
            field.stroke(_x[JR.i32(i - 1)], _y[JR.i32(i - 1)], _x[i], _y[i], 10, 1.5, false)
            }
        }
    }
    

    display(layer, x, y) {
        if (!((layer.primitiveDrawing is GDPrimitiveDrawing))) {
            return
        }
        var painter = layer.primitiveDrawing
        painter.clearShapes()
        if (!_drawing) {
            return
        }
        if (true) {
            var i = 1
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i <= _count))) break
            var px = ((i == _count) ? x : _x[i])
            var py = ((i == _count) ? y : _y[i])
            painter.draw(false, JR.i32(JR.d2i(_x[JR.i32(i - 1)]) - layer.getXP()), JR.i32(JR.d2i(_y[JR.i32(i - 1)]) - layer.getYP()), JR.i32(JR.d2i(px) - layer.getXP()), JR.i32(JR.d2i(py) - layer.getYP()), 4)
            }
        }
    }
}

import "../../../../java/util/Arrays" for Arrays
import "../../../../org/allbinary/game/layer/GDPrimitiveDrawing" for GDPrimitiveDrawing

