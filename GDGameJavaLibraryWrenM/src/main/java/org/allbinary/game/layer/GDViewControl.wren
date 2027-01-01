// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, IllegalArgumentException

// Screen controls and outline for a primitive drawing object. 
class GDViewControl is JObject {
  javaClassName { "org.allbinary.game.layer.GDViewControl" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDViewControl.new()
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  width { _width }
  width=(value) { _width = value }
  size { _size }
  size=(value) { _size = value }
  color { _color }
  color=(value) { _color = value }
  trackHeight { _trackHeight }
  trackHeight=(value) { _trackHeight = value }
  low { _low }
  low=(value) { _low = value }
  high { _high }
  high=(value) { _high = value }
  spacing { _spacing }
  spacing=(value) { _spacing = value }
  value { _value }
  value=(value) { _value = value }
  checkbox { _checkbox }
  checkbox=(value) { _checkbox = value }
  checked { _checked }
  checked=(value) { _checked = value }
  readOnly { _readOnly }
  readOnly=(value) { _readOnly = value }
  topAligned { _topAligned }
  topAligned=(value) { _topAligned = value }
  border { _border }
  border=(value) { _border = value }
  left { _left }
  left=(value) { _left = value }
  top { _top }
  top=(value) { _top = value }
  right { _right }
  right=(value) { _right = value }
  bottom { _bottom }
  bottom=(value) { _bottom = value }
  outline { _outline }
  outline=(value) { _outline = value }
  thickness { _thickness }
  thickness=(value) { _thickness = value }
  drawBorder { _drawBorder }
  drawBorder=(value) { _drawBorder = value }
  pixels { _pixels }
  pixels=(value) { _pixels = value }
  lineColor { _lineColor }
  lineColor=(value) { _lineColor = value }
  filledWidth { _filledWidth }
  filledWidth=(value) { _filledWidth = value }

  initZeroes_GDViewControl() {
    _width = 0
    _size = 0
    _color = 0
    _trackHeight = 0
    _low = 0.0
    _high = 0.0
    _spacing = 0.0
    _value = 0.0
    _checkbox = false
    _checked = false
    _readOnly = false
    _topAligned = false
    _border = false
    _left = 0
    _top = 0
    _right = 0
    _bottom = 0
    _outline = 0
    _thickness = 0
    _drawBorder = false
    _pixels = null
    _lineColor = 0
    _filledWidth = 0
  }
  initFields_GDViewControl() {
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        _thickness = 1
        
        _pixels = List.filled(0, 0)
        
        _filledWidth = -1
  }

  construct new() {
    initZeroes_GDViewControl()
    super()
    initFields_GDViewControl()
  }
    

    meter(width, height, maximum, value) {
        if ((((((width < 1) || (height < 1)) || (width > 4096)) || (height > 4096)) || (JR.imul(width, height) > 4194304))) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Invalid continuous bar dimensions"))
        }
        this.slider(width, height, 1, 0x1877d3, 0, maximum, 0, value)
        _readOnly = true
        _topAligned = true
    }
    

    maximum() {
        return _high
    }
    

    isMeter() {
        return _topAligned
    }
    

    parseColor(tint) {
        return GDRichText.rgb(JR.replace(tint, " ", ""))
    }
    

    slider(length, height, thumb, tint, minimum, maximum, interval, initial) {
        _width = (1).max(length)
        _trackHeight = (1).max(height)
        _size = (1).max(thumb)
        _color = tint
        _low = minimum
        _high = maximum
        _spacing = interval
        this.setValue(initial)
    }
    

    checkbox(side, tint, initial) {
        _checkbox = true
        _color = tint
        _size = side
        _checked = initial
    }
    

    setChecked(value) {
        _checked = value
    }
    

    setReadOnly(readOnly) {
        _readOnly = readOnly
    }
    

    checked() {
        return _checked
    }
    

    setValue(next) {
        _value = JR.dmin(_high, JR.dmax(_low, next))
    }
    

    setMaximum(maximum) {
        _high = JR.dmax(_low, maximum)
        this.setValue(_value)
    }
    

    value() {
        return _value
    }
    

    contains(x, y) {
        if (_readOnly) {
            return false
        }
        if (_checkbox) {
            return ((((x >= 0) && (y >= 0)) && (x < _size)) && (y < _size))
        }
        return (((!_border && (x >= JR.idiv(JR.i32(-_size), 2))) && (x <= JR.i32(_width + JR.idiv(_size, 2)))) && (JR.i32((y).abs) <= _size))
    }
    

    input(x, press) {
        if (_readOnly) {
            return
        }
        if (_checkbox) {
            if (press) {
                _checked = !_checked
            }
            return
        }
        var offset = ((x * ((_high - _low))) / _width)
        if ((_spacing > 0)) {
            var ticks = JR.round((offset / _spacing))
            var inverse = (1.0 / _spacing)
            this.setValue((_low + (((inverse == JR.rint(inverse)) ? (ticks / inverse) : (ticks * _spacing)))))
        } else {
            this.setValue((_low + offset))
        }
    }
    

    rectangle(x1, y1, x2, y2, tint) {
        _border = true
        _drawBorder = true
        _left = x1
        _top = y1
        _right = x2
        _bottom = y2
        _color = tint
    }
    

    beginFrame() {
        _drawBorder = false
    }
    

    paintMeter(graphics, x, y) {
        var filled = ((_high > _low) ? JR.i32(JR.round(((_width * ((_value - _low))) / ((_high - _low))))) : 0)
        var length = JR.imul(_width, _trackHeight)
        if ((((length != _pixels.count) || (filled != _filledWidth)) || (_lineColor != _color))) {
            if ((_pixels.count != length)) {
                _pixels = List.filled(length, 0)
            }
            _lineColor = _color
            _filledWidth = filled
            var paint = JR.or(0xff000000, _color)
            if (true) {
                var column = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        column = JR.i32(column + 1)
                    }
                    jfirst = false
                    if (!((column < _width))) break
                _pixels[column] = ((column < filled) ? paint : 0x609ba9b8)
                }
            }
            if (true) {
                var offset = _width
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        offset = JR.i32(offset + _width)
                    }
                    jfirst = false
                    if (!((offset < length))) break
                JR.arraycopy(_pixels, 0, _pixels, offset, _width)
                }
            }
        }
        graphics.drawRGB(_pixels, 0, _width, x, (_topAligned ? y : JR.i32(y - JR.idiv(_trackHeight, 2))), _width, _trackHeight, true)
    }
    

    edge(graphics, x, y, width, height) {
        var left = (x).max(graphics.getClipX())
        var top = (y).max(graphics.getClipY())
        var right = (JR.i32(x + width)).min(JR.i32(graphics.getClipX() + graphics.getClipWidth()))
        var bottom = (JR.i32(y + height)).min(JR.i32(graphics.getClipY() + graphics.getClipHeight()))
        if (((left >= right) || (top >= bottom))) {
            return
        }
        var length = JR.imul((JR.i32(right - left)), (JR.i32(bottom - top)))
        if (((length > _pixels.count) || (_lineColor != _color))) {
            _pixels = List.filled(length, 0)
            _lineColor = _color
            Arrays.fill(_pixels, JR.or(0xff000000, _color))
        }
        graphics.drawRGB(_pixels, 0, JR.i32(right - left), left, top, JR.i32(right - left), JR.i32(bottom - top), true)
    }
    

    paint(graphics, x, y) {
        if (_border) {
            if (_drawBorder) {
                var width = JR.i32(_right - _left)
                var height = JR.i32(_bottom - _top)
                this.edge(graphics, JR.i32(x + _left), JR.i32(y + _top), width, _thickness)
                this.edge(graphics, JR.i32(x + _left), JR.i32(JR.i32(y + _bottom) - _thickness), width, _thickness)
                this.edge(graphics, JR.i32(x + _left), JR.i32(y + _top), _thickness, height)
                this.edge(graphics, JR.i32(JR.i32(x + _right) - _thickness), JR.i32(y + _top), _thickness, height)
            }
            return
        }
        if (((_readOnly && !_checkbox) && ((_topAligned || (_trackHeight >= _size))))) {
            this.paintMeter(graphics, x, y)
            return
        }
        var radius = JR.idiv(_size, 2)
        var width = (_checkbox ? _size : JR.i32(_width + _size))
        if (((width <= 0) || (_size <= 0))) {
            return
        }
        if ((_pixels.count != JR.imul(width, _size))) {
            _pixels = List.filled(JR.imul(width, _size), 0)
        }
        var thumb = JR.i32(radius + (((_high > _low) ? JR.i32(JR.round(((_width * ((_value - _low))) / ((_high - _low))))) : 0)))
        var ink = JR.or(0xff000000, _color)
        if (true) {
            var row = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    row = JR.i32(row + 1)
                }
                jfirst = false
                if (!((row < _size))) break
            if (true) {
                var column = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        column = JR.i32(column + 1)
                    }
                    jfirst = false
                    if (!((column < width))) break
                var pixel = 0
                if (_checkbox) {
                    var edge = ((((row < 2) || (column < 2)) || (row >= JR.i32(_size - 2))) || (column >= JR.i32(_size - 2)))
                    var tick = (((JR.i32((JR.i32(JR.i32(row + JR.i32((JR.i32(column - JR.idiv(_size, 3))).abs)) - JR.idiv(JR.imul(_size, 2), 3))).abs) <= 1) && (column >= JR.idiv(_size, 6))) && (column < JR.idiv(JR.imul(_size, 5), 6)))
                    pixel = ((edge || ((_checked && !tick))) ? ink : 0xffffffff)
                } else {
                    var dx = JR.i32(column - thumb)
                    var dy = JR.i32(row - radius)
                    if ((JR.i32(JR.imul(dx, dx) + JR.imul(dy, dy)) <= JR.imul(radius, radius))) {
                        pixel = ink
                    } else if (((((column >= radius) && (column < JR.i32(width - radius))) && (row >= JR.i32(radius - JR.idiv(_trackHeight, 2)))) && (row < JR.i32(JR.i32(radius - JR.idiv(_trackHeight, 2)) + _trackHeight)))) {
                        pixel = ((column < thumb) ? ink : 0xff9ba9b8)
                    }
                }
                _pixels[JR.i32(JR.imul(row, width) + column)] = pixel
                }
            }
            }
        }
        graphics.drawRGB(_pixels, 0, width, (_checkbox ? x : JR.i32(x - radius)), (_checkbox ? y : JR.i32(y - radius)), width, _size, true)
    }
}

import "../../../../java/util/Arrays" for Arrays
import "./GDRichText" for GDRichText

