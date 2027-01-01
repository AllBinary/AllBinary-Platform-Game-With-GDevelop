// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
class GDBitmapText is JObject {
  javaClassName { "org.allbinary.game.layer.GDBitmapText" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDBitmapText.new()
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  glyphs { _glyphs }
  glyphs=(value) { _glyphs = value }
  lineHeight { _lineHeight }
  lineHeight=(value) { _lineHeight = value }
  wrap { _wrap }
  wrap=(value) { _wrap = value }
  atlasWidth { _atlasWidth }
  atlasWidth=(value) { _atlasWidth = value }
  scale { _scale }
  scale=(value) { _scale = value }
  atlas { _atlas }
  atlas=(value) { _atlas = value }
  pixels { _pixels }
  pixels=(value) { _pixels = value }
  mask { _mask }
  mask=(value) { _mask = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  tint { _tint }
  tint=(value) { _tint = value }
  text { _text }
  text=(value) { _text = value }
  recolor { _recolor }
  recolor=(value) { _recolor = value }
  outlined { _outlined }
  outlined=(value) { _outlined = value }
  buttonThickness { _buttonThickness }
  buttonThickness=(value) { _buttonThickness = value }
  buttonColor { _buttonColor }
  buttonColor=(value) { _buttonColor = value }
  buttonPixels { _buttonPixels }
  buttonPixels=(value) { _buttonPixels = value }

  initZeroes_GDBitmapText() {
    _glyphs = null
    _lineHeight = 0
    _wrap = 0
    _atlasWidth = 0
    _scale = 0.0
    _atlas = null
    _pixels = null
    _mask = null
    _width = 0
    _height = 0
    _tint = 0
    _text = null
    _recolor = false
    _outlined = null
    _buttonThickness = 0
    _buttonColor = 0
    _buttonPixels = null
  }
  initFields_GDBitmapText() {
        _glyphs = HashMap.new()
        
        
        
        
        _atlas = List.filled(0, 0)
        _pixels = List.filled(0, 0)
        _mask = List.filled(0, 0)
        
        
        
        _text = ""
        _recolor = true
        _outlined = ""
        
        
        _buttonPixels = List.filled(0, 0)
  }
    

    buttonOutline(thickness, color) {
        if ((this == GDBitmapText.EMPTY)) {
            return
        }
        var edge = (((thickness > 0) && !color.isEmpty) ? GDRichText.rgb(color) : 0)
        if (((_buttonThickness == thickness) && (_buttonColor == edge))) {
            return
        }
        _buttonThickness = thickness
        _buttonColor = edge
        _recolor = true
    }
    
    construct new() {
    initZeroes_GDBitmapText()
        super()
        initFields_GDBitmapText()
    }
    
    construct new(asset, metrics, scale, wrap, tint, initial) {
    initZeroes_GDBitmapText()
        super()
        initFields_GDBitmapText()
        var image = GDWorldImage.load(asset)
        _atlasWidth = image.getWidth()
        _atlas = List.filled(JR.imul(_atlasWidth, image.getHeight()), 0)
        image.getRGB(_atlas, 0, _atlasWidth, 0, 0, _atlasWidth, image.getHeight())
        _scale = scale
        _wrap = wrap
        _tint = tint
        var fields = JR.split(metrics, ",")
        _lineHeight = JR.parseInt(fields[0], 10)
        if (true) {
            var i = 1
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 8)
                }
                jfirst = false
                if (!((JR.i32(i + 7) < fields.count))) break
            var glyph = List.filled(7, 0)
            if (true) {
                var k = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        k = JR.i32(k + 1)
                    }
                    jfirst = false
                    if (!((k < 7))) break
                glyph[k] = JR.parseInt(fields[JR.i32(JR.i32(i + k) + 1)], 10)
                }
            }
            _glyphs.put(JR.parseInt(fields[i], 10), glyph)
            }
        }
        var value = StringBuilder.new()
        if (!initial.isEmpty) {
            for (code in JR.iterable(JR.split(initial, ","))) {
                value.append(JR.chr(JR.char(JR.parseInt(code, 10))))
            }
        }
        this.setText(JR.objectString(value))
    }
    

    text() {
        return _text
    }
    

    tint() {
        return _tint
    }
    

    width() {
        return _width
    }
    

    height() {
        return _height
    }
    

    setTint(color) {
        if (((this != GDBitmapText.EMPTY) && (_tint != color))) {
            _tint = color
            _recolor = true
        }
    }
    

    wordWidth(start) {
        var length = 0
        if (true) {
            var i = start
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!(((i < JR.length(_text)) && !Character.isWhitespace(JR.charAt(_text, i))))) break
            var glyph = _glyphs.get(JR.i32(JR.charAt(_text, i)))
            if ((glyph != null)) {
                length = JR.i32(length + glyph[6])
            }
            }
        }
        return length
    }
    

    colorGlyphs(symbols, rgb) {
        _outlined = (((JR.and(rgb, 0xffffff)) == 0xffffff) ? symbols : "")
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < JR.length(symbols)))) break
            var glyph = _glyphs.get(JR.i32(JR.charAt(symbols, i)))
            if ((glyph == null)) {
                continue
            }
            if (true) {
                var y = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        y = JR.i32(y + 1)
                    }
                    jfirst = false
                    if (!((y < glyph[3]))) break
                var start = JR.i32(JR.imul((JR.i32(glyph[1] + y)), _atlasWidth) + glyph[0])
                if (true) {
                    var x = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            x = JR.i32(x + 1)
                        }
                        jfirst = false
                        if (!((x < glyph[2]))) break
                    _atlas[JR.i32(start + x)] = JR.or((JR.and(_atlas[JR.i32(start + x)], 0xff000000)), (JR.and(rgb, 0xffffff)))
                    }
                }
                }
            }
            }
        }
    }
    

    setText(value) {
        if (((this == GDBitmapText.EMPTY) || JR.objectEquals(_text, value))) {
            return
        }
        _text = value
        var maxWidth = 0
        if (true) {
            var pass = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    pass = JR.i32(pass + 1)
                }
                jfirst = false
                if (!((pass < 2))) break
            var x = 0
            var y = 0
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < JR.length(value)))) break
                var letter = JR.charAt(value, i)
                if ((letter == "\n".bytes[0])) {
                    x = 0
                    y = JR.i32(y + _lineHeight)
                    continue
                }
                var glyph = _glyphs.get(JR.i32(letter))
                if ((glyph == null)) {
                    continue
                }
                if ((((((_wrap > 0) && (x > 0)) && (i > 0)) && Character.isWhitespace(JR.charAt(value, JR.i32(i - 1)))) && (((JR.i32(x + this.wordWidth(i))) * _scale) > _wrap))) {
                    x = 0
                    y = JR.i32(y + _lineHeight)
                }
                if ((pass == 1)) {
                    if ((JR.indexOf(_outlined, letter) >= 0)) {
                        this.outline(glyph, JR.i32(x + glyph[4]), JR.i32(y + glyph[5]))
                    }
                    this.drawGlyph(glyph, JR.i32(x + glyph[4]), JR.i32(y + glyph[5]))
                }
                maxWidth = (maxWidth).max(JR.i32(JR.i32(x + glyph[4]) + glyph[2]))
                x = JR.i32(x + glyph[6])
                }
            }
            if ((pass == 0)) {
                _width = (1).max(JR.d2i(((maxWidth * _scale)).ceil))
                _height = (1).max(JR.d2i((((JR.i32(y + _lineHeight)) * _scale)).ceil))
                _mask = List.filled(JR.imul(_width, _height), 0)
                _pixels = List.filled(_mask.count, 0)
            }
            }
        }
        _recolor = true
    }
    

    drawGlyph(glyph, dx, dy) {
        var left = JR.i32(JR.round((dx * _scale)))
        var top = JR.i32(JR.round((dy * _scale)))
        if (true) {
            var y = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    y = JR.i32(y + 1)
                }
                jfirst = false
                if (!(((y < (glyph[3] * _scale)) && (JR.i32(top + y) < _height)))) break
            if ((JR.i32(top + y) < 0)) {
                continue
            }
            if (true) {
                var x = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        x = JR.i32(x + 1)
                    }
                    jfirst = false
                    if (!(((x < (glyph[2] * _scale)) && (JR.i32(left + x) < _width)))) break
                if ((JR.i32(left + x) < 0)) {
                    continue
                }
                var pixel = _atlas[JR.i32(JR.i32(JR.imul((JR.i32(glyph[1] + JR.d2i(((y / _scale))))), _atlasWidth) + glyph[0]) + JR.d2i(((x / _scale))))]
                if (((JR.ushr(pixel, 24)) != 0)) {
                    _mask[JR.i32(JR.i32(JR.imul((JR.i32(top + y)), _width) + left) + x)] = pixel
                }
                }
            }
            }
        }
    }
    

    outline(glyph, dx, dy) {
        var left = JR.d2i(((dx * _scale)))
        var top = JR.d2i(((dy * _scale)))
        if (true) {
            var y = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    y = JR.i32(y + 1)
                }
                jfirst = false
                if (!((y < (glyph[3] * _scale)))) break
            if (true) {
                var x = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        x = JR.i32(x + 1)
                    }
                    jfirst = false
                    if (!((x < (glyph[2] * _scale)))) break
                var pixel = _atlas[JR.i32(JR.i32(JR.imul((JR.i32(glyph[1] + JR.d2i(((y / _scale))))), _atlasWidth) + glyph[0]) + JR.d2i(((x / _scale))))]
                if (((JR.ushr(pixel, 24)) < 128)) {
                    continue
                }
                if (true) {
                    var row = (0).max(JR.i32(JR.i32(top + y) - 1))
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            row = JR.i32(row + 1)
                        }
                        jfirst = false
                        if (!((row <= (JR.i32(_height - 1)).min(JR.i32(JR.i32(top + y) + 1))))) break
                    if (true) {
                        var col = (0).max(JR.i32(JR.i32(left + x) - 1))
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                col = JR.i32(col + 1)
                            }
                            jfirst = false
                            if (!((col <= (JR.i32(_width - 1)).min(JR.i32(JR.i32(left + x) + 1))))) break
                        var index = JR.i32(JR.imul(row, _width) + col)
                        if ((_mask[index] == 0)) {
                            _mask[index] = 0xff202020
                        }
                        }
                    }
                    }
                }
                }
            }
            }
        }
    }
    

    paint(graphics, x, y) {
        if ((_pixels.count == 0)) {
            return
        }
        if (_recolor) {
            if (((_buttonThickness > 0) && (_buttonPixels.count != _mask.count))) {
                _buttonPixels = List.filled(_mask.count, 0)
            }
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < _mask.count))) break
                var pixel = _mask[i]
                if ((_buttonThickness > 0)) {
                    _buttonPixels[i] = JR.or((JR.and(pixel, 0xff000000)), (JR.and(_buttonColor, 0xffffff)))
                }
                var red = JR.idiv(JR.imul((JR.and((JR.ushr(pixel, 16)), 255)), (JR.and((JR.ushr(_tint, 16)), 255))), 255)
                var green = JR.idiv(JR.imul((JR.and((JR.ushr(pixel, 8)), 255)), (JR.and((JR.ushr(_tint, 8)), 255))), 255)
                var blue = JR.idiv(JR.imul((JR.and(pixel, 255)), (JR.and(_tint, 255))), 255)
                _pixels[i] = JR.or(JR.or(JR.or((JR.and(pixel, 0xff000000)), (JR.shl(red, 16))), (JR.shl(green, 8))), blue)
                }
            }
            _recolor = false
        }
        if ((_buttonThickness > 0)) {
            if (true) {
                var step = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        step = JR.i32(step + 1)
                    }
                    jfirst = false
                    if (!((step < 16))) break
                var dx = JR.i32(JR.round((_buttonThickness * (((step * Math.PI) / 8)).cos)))
                var dy = JR.i32(JR.round((_buttonThickness * (((step * Math.PI) / 8)).sin)))
                graphics.drawRGB(_buttonPixels, 0, _width, JR.i32(x + dx), JR.i32(y + dy), _width, _height, true)
                }
            }
        }
        graphics.drawRGB(_pixels, 0, _width, x, y, _width, _height, true)
    }
}

import "../../../../java/util/HashMap" for HashMap
import "../../../../java/lang/Character" for Character
import "../../../../java/lang/StringBuilder" for StringBuilder
import "../../../../java/lang/Math" for Math
import "./GDRichText" for GDRichText
import "./GDWorldImage" for GDWorldImage

