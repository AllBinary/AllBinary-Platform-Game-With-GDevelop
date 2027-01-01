// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Projects live layer positions into a fixed map or a player-relative radar. 
class GDMinimap is JObject {
  javaClassName { "org.allbinary.game.layer.GDMinimap" }

    static NONE {
    if (__NONE_set == null) {
      __NONE_set = true
      __NONE = GDMinimap.new()
    }
    return __NONE
  }
  static NONE=(value) {
    __NONE_set = true
    __NONE = value
  }
  dots { _dots }
  dots=(value) { _dots = value }
  pixels { _pixels }
  pixels=(value) { _pixels = value }
  used { _used }
  used=(value) { _used = value }
  count { _count }
  count=(value) { _count = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  shiftX { _shiftX }
  shiftX=(value) { _shiftX = value }
  shiftY { _shiftY }
  shiftY=(value) { _shiftY = value }
  follow { _follow }
  follow=(value) { _follow = value }
  round { _round }
  round=(value) { _round = value }
  rotate { _rotate }
  rotate=(value) { _rotate = value }
  sweep { _sweep }
  sweep=(value) { _sweep = value }
  speed { _speed }
  speed=(value) { _speed = value }
  focusX { _focusX }
  focusX=(value) { _focusX = value }
  focusY { _focusY }
  focusY=(value) { _focusY = value }
  angle { _angle }
  angle=(value) { _angle = value }
  radiusX { _radiusX }
  radiusX=(value) { _radiusX = value }
  radiusY { _radiusY }
  radiusY=(value) { _radiusY = value }
  scaleX { _scaleX }
  scaleX=(value) { _scaleX = value }
  scaleY { _scaleY }
  scaleY=(value) { _scaleY = value }

  initZeroes_GDMinimap() {
    _dots = null
    _pixels = null
    _used = 0
    _count = 0
    _width = 0
    _height = 0
    _shiftX = 0
    _shiftY = 0
    _follow = false
    _round = false
    _rotate = false
    _sweep = 0.0
    _speed = 0.0
    _focusX = 0.0
    _focusY = 0.0
    _angle = 0.0
    _radiusX = 0.0
    _radiusY = 0.0
    _scaleX = 0.0
    _scaleY = 0.0
  }
  initFields_GDMinimap() {
        _dots = ArrayList.new()
        _pixels = List.filled(0, 0)
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
  }

  construct new() {
    initZeroes_GDMinimap()
    super()
    initFields_GDMinimap()
  }
    

    begin(map, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed) {
        _used = 0
        _width = map.gdObject.width
        _height = map.gdObject.height
        _shiftX = shiftX
        _shiftY = shiftY
        _follow = follow
        _round = round
        _rotate = rotate
        _speed = speed
        _sweep = (((_sweep + ((elapsed * speed) * 0.001))) % 360)
        _focusX = (left + (areaWidth / 2))
        _focusY = (top + (areaHeight / 2))
        _angle = 0
        _radiusX = JR.dmax(1, ((_width / 2.0) - padding))
        _radiusY = JR.dmax(1, ((_height / 2.0) - padding))
        _scaleX = (_radiusX / JR.dmax(1, (follow ? range : (areaWidth / 2))))
        _scaleY = (_radiusY / JR.dmax(1, (follow ? range : (areaHeight / 2))))
    }
    

    focus(candidates) {
        if ((!_follow || (candidates.size() == 0))) {
            return
        }
        var target = candidates.get(0)
        _focusX = JR.i32(JR.i32(target.gdObject.CenterX() + _shiftX) - target.viewOriginX)
        _focusY = JR.i32(JR.i32(target.gdObject.CenterY() + _shiftY) - target.viewOriginY)
        if (_rotate) {
            _angle = -target.gdObject.Angle()
        }
    }
    

    mark(layers, color, shape, size, edge, rotateMarker) {
        var rgb = GDRichText.rgb(color)
        var cos = (((_angle) * Num.pi / 180)).cos
        var sin = (((_angle) * Num.pi / 180)).sin
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < layers.size()))) break
            var layer = layers.get(i)
            if (layer.isDestroyed()) {
                continue
            }
            var dx = (JR.i32(JR.i32(layer.gdObject.CenterX() + _shiftX) - layer.viewOriginX) - _focusX)
            var dy = (JR.i32(JR.i32(layer.gdObject.CenterY() + _shiftY) - layer.viewOriginY) - _focusY)
            var x = ((((dx * cos) - (dy * sin))) * _scaleX)
            var y = ((((dy * cos) + (dx * sin))) * _scaleY)
            var distance = (_round ? JR.hypot((x / _radiusX), (y / _radiusY)) : JR.dmax(((x / _radiusX)).abs, ((y / _radiusY)).abs))
            if ((distance > 1)) {
                if (!edge) {
                    continue
                }
                x = (x / distance)
                y = (y / distance)
            }
            if ((_used == _dots.size())) {
                _dots.add(List.filled(6, 0))
            }
            var dot = _dots.get(Fn.new {
var jold = _used
_used = JR.i32(jold + 1)
return jold
}.call())
            dot[0] = JR.i32(JR.round(x))
            dot[1] = JR.i32(JR.round(y))
            dot[2] = rgb
            dot[3] = (1).max(JR.i32(JR.round((size / 2))))
            dot[4] = (JR.objectEquals("Square", shape) ? 4 : (JR.objectEquals("Triangle", shape) ? 3 : (JR.objectEquals("Star", shape) ? 10 : (JR.objectEquals("Diamond", shape) ? 8 : 0))))
            dot[5] = JR.i32(JR.d2i(_angle) + ((rotateMarker ? layer.gdObject.Angle() : 0)))
            }
        }
    }
    

    finish() {
        _count = _used
    }
    

    line(x1, y1, x2, y2, rgb) {
        var length = (1).max((JR.i32((JR.i32(x2 - x1)).abs)).max(JR.i32((JR.i32(y2 - y1)).abs)))
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i <= length))) break
            var x = JR.i32(x1 + JR.roundf((((JR.i32(x2 - x1)) * i) / length)))
            var y = JR.i32(y1 + JR.roundf((((JR.i32(y2 - y1)) * i) / length)))
            if (((((x >= 0) && (x < _width)) && (y >= 0)) && (y < _height))) {
                _pixels[JR.i32(JR.imul(y, _width) + x)] = JR.or(0xff000000, rgb)
            }
            }
        }
    }
    

    paint(graphics, left, top) {
        if (((_width <= 0) || (_height <= 0))) {
            return
        }
        if ((_pixels.count != JR.imul(_width, _height))) {
            _pixels = List.filled(JR.imul(_width, _height), 0)
        } else {
            Arrays.fill(_pixels, 0)
        }
        var cx = JR.idiv(_width, 2)
        var cy = JR.idiv(_height, 2)
        if ((_speed != 0)) {
            this.line(cx, cy, JR.i32(cx + JR.d2i(((_radiusX * (((_sweep) * Num.pi / 180)).cos)))), JR.i32(cy + JR.d2i(((_radiusY * (((_sweep) * Num.pi / 180)).sin)))), 0x55bb99)
        }
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _count))) break
            var dot = _dots.get(i)
            var x = JR.i32(cx + dot[0])
            var y = JR.i32(cy + dot[1])
            var r = dot[3]
            if (((dot[4] == 0) || (dot[4] == 4))) {
                if (true) {
                    var row = JR.i32(-r)
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            row = JR.i32(row + 1)
                        }
                        jfirst = false
                        if (!((row <= r))) break
                    var extent = ((dot[4] == 4) ? r : JR.d2i((JR.i32(JR.imul(r, r) - JR.imul(row, row))).sqrt))
                    this.line(JR.i32(x - extent), JR.i32(y + row), JR.i32(x + extent), JR.i32(y + row), dot[2])
                    }
                }
            } else {
                var sides = ((dot[4] == 8) ? 4 : dot[4])
                var previousX = x
                var previousY = y
                if (true) {
                    var point = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            point = JR.i32(point + 1)
                        }
                        jfirst = false
                        if (!((point <= sides))) break
                    var angle = (((dot[5] + ((point * 360.0) / sides))) * Num.pi / 180)
                    var radius = (((sides == 10) && (JR.irem(point, 2) == 1)) ? JR.idiv(r, 2) : r)
                    var nextX = JR.i32(x + JR.i32(JR.round((radius * (angle).cos))))
                    var nextY = JR.i32(y + JR.i32(JR.round((radius * (angle).sin))))
                    if ((point > 0)) {
                        this.line(previousX, previousY, nextX, nextY, dot[2])
                    }
                    previousX = nextX
                    previousY = nextY
                    }
                }
            }
            }
        }
        graphics.drawRGB(_pixels, 0, _width, left, top, _width, _height, true)
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/Arrays" for Arrays
import "./GDRichText" for GDRichText

