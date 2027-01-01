// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR

// Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
class GDStrokeSurface is JObject {
  javaClassName { "org.allbinary.game.layer.GDStrokeSurface" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDStrokeSurface.new(0, 0)
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  stride { _stride }
  stride=(value) { _stride = value }
  rows { _rows }
  rows=(value) { _rows = value }
  pixels { _pixels }
  pixels=(value) { _pixels = value }
  left { _left }
  left=(value) { _left = value }
  top { _top }
  top=(value) { _top = value }
  right { _right }
  right=(value) { _right = value }
  bottom { _bottom }
  bottom=(value) { _bottom = value }
  color { _color }
  color=(value) { _color = value }

  initZeroes_GDStrokeSurface() {
    _stride = 0
    _rows = 0
    _pixels = null
    _left = 0
    _top = 0
    _right = 0
    _bottom = 0
    _color = 0
  }
  initFields_GDStrokeSurface() {
        
        
        
        
        
        
        
        _color = 0xff000000
  }
    
    construct new(width, height) {
    initZeroes_GDStrokeSurface()
        super()
        initFields_GDStrokeSurface()
        _stride = width
        _rows = height
        _pixels = List.filled(JR.imul(width, height), 0)
        _left = width
        _top = height
    }
    

    width() {
        return (0).max(JR.i32(_right - _left))
    }
    

    height() {
        return (0).max(JR.i32(_bottom - _top))
    }
    

    left() {
        return _left
    }
    

    top() {
        return _top
    }
    

    setColor(rgb) {
        if ((this != GDStrokeSurface.EMPTY)) {
            _color = JR.or(0xff000000, rgb)
        }
    }
    

    clear() {
        if ((this.width() == 0)) {
            return
        }
        if (true) {
            var y = _top
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    y = JR.i32(y + 1)
                }
                jfirst = false
                if (!((y < _bottom))) break
            Arrays.fill(_pixels, JR.i32(JR.imul(y, _stride) + _left), JR.i32(JR.imul(y, _stride) + _right), 0)
            }
        }
        _left = _stride
        _right = 0
        _top = _rows
        _bottom = 0
    }
    

    stroke(x1, y1, x2, y2, diameter) {
        if (((diameter <= 0) || (this == GDStrokeSurface.EMPTY))) {
            return
        }
        var radius = JR.dmax(0.5, (diameter / 2))
        var minX = (0).max(JR.d2i(((JR.dmin(x1, x2) - radius)).floor))
        var minY = (0).max(JR.d2i(((JR.dmin(y1, y2) - radius)).floor))
        var maxX = (JR.i32(_stride - 1)).min(JR.d2i(((JR.dmax(x1, x2) + radius)).ceil))
        var maxY = (JR.i32(_rows - 1)).min(JR.d2i(((JR.dmax(y1, y2) + radius)).ceil))
        var dx = (x2 - x1)
        var dy = (y2 - y1)
        var squared = ((dx * dx) + (dy * dy))
        if (true) {
            var y = minY
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    y = JR.i32(y + 1)
                }
                jfirst = false
                if (!((y <= maxY))) break
            if (true) {
                var x = minX
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        x = JR.i32(x + 1)
                    }
                    jfirst = false
                    if (!((x <= maxX))) break
                var t = ((squared == 0) ? 0 : JR.dmax(0, JR.dmin(1, ((((((x - x1)) * dx) + (((y - y1)) * dy))) / squared))))
                var rx = ((x - x1) - (t * dx))
                var ry = ((y - y1) - (t * dy))
                if ((((rx * rx) + (ry * ry)) <= (radius * radius))) {
                    _pixels[JR.i32(JR.imul(y, _stride) + x)] = _color
                    _left = (_left).min(x)
                    _top = (_top).min(y)
                    _right = (_right).max(JR.i32(x + 1))
                    _bottom = (_bottom).max(JR.i32(y + 1))
                }
                }
            }
            }
        }
    }
    

    pixel(x, y) {
        if (((((x < _left) || (x >= _right)) || (y < _top)) || (y >= _bottom))) {
            return 0
        }
        return _pixels[JR.i32(JR.imul(y, _stride) + x)]
    }
    

    snapshot() {
        if ((this.width() == 0)) {
            return GDStrokeSurface.EMPTY
        }
        var image = GDStrokeSurface.new(this.width(), this.height())
        image.left = 0
        image.top = 0
        image.right = image.stride
        image.bottom = image.rows
        if (true) {
            var row = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    row = JR.i32(row + 1)
                }
                jfirst = false
                if (!((row < image.rows))) break
            JR.arraycopy(_pixels, JR.i32(JR.imul((JR.i32(row + _top)), _stride) + _left), image.pixels, JR.imul(row, image.stride), image.stride)
            }
        }
        return image
    }
    

    paint(graphics, x, y) {
        if (((this.width() > 0) && (this.height() > 0))) {
            graphics.drawRGB(_pixels, JR.i32(JR.imul(_top, _stride) + _left), _stride, JR.i32(x + _left), JR.i32(y + _top), this.width(), this.height(), true)
        }
    }
}

import "../../../../java/util/Arrays" for Arrays

