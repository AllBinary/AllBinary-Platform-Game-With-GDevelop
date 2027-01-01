// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException

// Unscaled single-frame scene images, projected around the sprite center. 
class GDWorldImage is JObject {
  javaClassName { "org.allbinary.game.layer.GDWorldImage" }

    static loader {
    if (__loader_set == null) {
      __loader_set = true
      __loader = GDWorldImage_Source.new()
    }
    return __loader
  }
  static loader=(value) {
    __loader_set = true
    __loader = value
  }
  source { _source }
  source=(value) { _source = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  original { _original }
  original=(value) { _original = value }
  suppliedFrame { _suppliedFrame }
  suppliedFrame=(value) { _suppliedFrame = value }
  rotated { _rotated }
  rotated=(value) { _rotated = value }
  lastWidth { _lastWidth }
  lastWidth=(value) { _lastWidth = value }
  lastHeight { _lastHeight }
  lastHeight=(value) { _lastHeight = value }
  lastAngle { _lastAngle }
  lastAngle=(value) { _lastAngle = value }
  panelPixels { _panelPixels }
  panelPixels=(value) { _panelPixels = value }
  panelWidth { _panelWidth }
  panelWidth=(value) { _panelWidth = value }
  panelHeight { _panelHeight }
  panelHeight=(value) { _panelHeight = value }
  panelBorders { _panelBorders }
  panelBorders=(value) { _panelBorders = value }
  tiledPanel { _tiledPanel }
  tiledPanel=(value) { _tiledPanel = value }
  lastAlpha { _lastAlpha }
  lastAlpha=(value) { _lastAlpha = value }
  translucent { _translucent }
  translucent=(value) { _translucent = value }
  repeated { _repeated }
  repeated=(value) { _repeated = value }
  lastTint { _lastTint }
  lastTint=(value) { _lastTint = value }

  initZeroes_GDWorldImage() {
    _source = null
    _width = 0
    _height = 0
    _original = null
    _suppliedFrame = false
    _rotated = null
    _lastWidth = 0
    _lastHeight = 0
    _lastAngle = 0
    _panelPixels = null
    _panelWidth = 0
    _panelHeight = 0
    _panelBorders = null
    _tiledPanel = false
    _lastAlpha = 0
    _translucent = null
    _repeated = null
    _lastTint = 0
  }
  initFields_GDWorldImage() {
        
        
        
        _original = List.filled(0, 0)
        
        _rotated = List.filled(0, 0)
        
        
        _lastAngle = -1
        _panelPixels = List.filled(0, 0)
        
        
        _panelBorders = List.filled(0, 0)
        
        _lastAlpha = 255
        _translucent = List.filled(0, null)
        _repeated = List.filled(0, null)
        _lastTint = 0xffffffff
  }
    

    setFrame(pixels) {
        if ((pixels.count != JR.imul(_width, _height))) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Incorrect frame dimensions"))
        }
        if ((_original.count != pixels.count)) {
            _original = List.filled(pixels.count, 0)
        }
        JR.arraycopy(pixels, 0, _original, 0, pixels.count)
        _suppliedFrame = true
        _lastAngle = -1
    }
    

    static install(loader) {
        GDWorldImage.loader = loader
    }
    

    static load(resource) {
        return GDWorldImage.loader.load(resource)
    }
    
    construct new(jp1) {
    initZeroes_GDWorldImage()
    if ((jp1 == null || jp1 is String)) {
        var resource = jp1
        super()
        initFields_GDWorldImage()
        _source = GDWorldImage.load(resource)
        _width = _source.getWidth()
        _height = _source.getHeight()
    } else {
        var image = jp1
        super()
        initFields_GDWorldImage()
        _source = image
        _width = image.getWidth()
        _height = image.getHeight()
    }
    }
    

    getSource() {
        return _source
    }
    
    

    filter(type, amount, color) {
        var pixels = List.filled(JR.imul(_width, _height), 0)
        var result = List.filled(pixels.count, 0)
        _source.getRGB(pixels, 0, _width, 0, 0, _width, _height)
        var size = (1).max((amount).min((_width).max(_height)))
        var pixelate = JR.objectEquals(type, "Pixelate")
        if (true) {
            var y = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    y = JR.i32(y + 1)
                }
                jfirst = false
                if (!((y < _height))) break
            if (true) {
                var x = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        x = JR.i32(x + 1)
                    }
                    jfirst = false
                    if (!((x < _width))) break
                var index = JR.i32(JR.imul(y, _width) + x)
                if (pixelate) {
                    var sx = (JR.i32(_width - 1)).min(JR.i32(JR.imul(JR.idiv(x, size), size) + JR.idiv(size, 2)))
                    var sy = (JR.i32(_height - 1)).min(JR.i32(JR.imul(JR.idiv(y, size), size) + JR.idiv(size, 2)))
                    result[index] = pixels[JR.i32(JR.imul(sy, _width) + sx)]
                } else {
                    result[index] = pixels[index]
                    if (((JR.ushr(pixels[index], 24)) > 0)) {
                        continue
                    }
                    if (true) {
                        var row = (0).max(JR.i32(y - size))
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                row = JR.i32(row + 1)
                            }
                            jfirst = false
                            if (!((row <= (JR.i32(_height - 1)).min(JR.i32(y + size))))) break
                        if (true) {
                            var col = (0).max(JR.i32(x - size))
                            var jfirst = true
                            while (true) {
                                if (!jfirst) {
                                    col = JR.i32(col + 1)
                                }
                                jfirst = false
                                if (!((col <= (JR.i32(_width - 1)).min(JR.i32(x + size))))) break
                            if (((JR.i32(JR.imul((JR.i32(col - x)), (JR.i32(col - x))) + JR.imul((JR.i32(row - y)), (JR.i32(row - y)))) <= JR.imul(size, size)) && ((JR.ushr(pixels[JR.i32(JR.imul(row, _width) + col)], 24)) > 0))) {
                                result[index] = color
                                break
                            }
                            }
                        }
                        if ((result[index] == color)) {
                            break
                        }
                        }
                    }
                }
                }
            }
            }
        }
        return GDWorldImage.new(Image.createRGBImage(result, _width, _height, true))
    }
    

    static panelCoordinate(position, span, sourceSpan, start, end, tiled) {
        var first = (0).max((start).min((sourceSpan).min(span)))
        var last = (0).max((end).min(JR.i32((sourceSpan).min(span) - first)))
        if ((position < first)) {
            return position
        }
        if ((position >= JR.i32(span - last))) {
            return JR.i32(sourceSpan - (JR.i32(span - position)))
        }
        var center = JR.i32(JR.i32(sourceSpan - first) - last)
        if ((center <= 0)) {
            return (first).min(JR.i32(sourceSpan - 1))
        }
        return JR.i32(first + ((tiled ? JR.irem((JR.i32(position - first)), center) : JR.idiv(JR.imul((JR.i32(position - first)), center), (JR.i32(JR.i32(span - first) - last))))))
    }
    

    panel(graphics, x, y, w, h, borders, tiled) {
        if ((((w <= 0) || (h <= 0)) || (JR.lmul(w, h) > 4194304))) {
            return
        }
        if (((((_panelWidth != w) || (_panelHeight != h)) || (_panelBorders != borders)) || (_tiledPanel != tiled))) {
            if ((_original.count == 0)) {
                _original = List.filled(JR.imul(_width, _height), 0)
                _source.getRGB(_original, 0, _width, 0, 0, _width, _height)
            }
            if ((_panelPixels.count != JR.imul(w, h))) {
                _panelPixels = List.filled(JR.imul(w, h), 0)
            }
            if (true) {
                var row = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        row = JR.i32(row + 1)
                    }
                    jfirst = false
                    if (!((row < h))) break
                var sy = GDWorldImage.panelCoordinate(row, h, _height, borders[1], borders[3], tiled)
                if (true) {
                    var col = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            col = JR.i32(col + 1)
                        }
                        jfirst = false
                        if (!((col < w))) break
                    var sx = GDWorldImage.panelCoordinate(col, w, _width, borders[0], borders[2], tiled)
                    _panelPixels[JR.i32(JR.imul(row, w) + col)] = _original[JR.i32(JR.imul(sy, _width) + sx)]
                    }
                }
                }
            }
            _panelWidth = w
            _panelHeight = h
            _panelBorders = borders
            _tiledPanel = tiled
        }
        graphics.drawRGB(_panelPixels, 0, w, x, y, w, h, true)
    }
    

    tileImage(opacity) {
        if ((opacity >= 255)) {
            return _source
        }
        if ((_lastAlpha != opacity)) {
            var tinted = List.filled(JR.imul(_width, _height), 0)
            _source.getRGB(tinted, 0, _width, 0, 0, _width, _height)
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < tinted.count))) break
                var alpha = JR.idiv(JR.imul((JR.ushr(tinted[i], 24)), opacity), 255)
                tinted[i] = JR.or((JR.and(tinted[i], 0xffffff)), (JR.shl(alpha, 24)))
                }
            }
            _translucent = [Image.createRGBImage(tinted, _width, _height, true)]
            _lastAlpha = opacity
        }
        return _translucent[0]
    }
    

    repeatedTile() {
        if ((_repeated.count == 0)) {
            var width = JR.imul(JR.idiv(256, _width), _width)
            var height = JR.imul(JR.idiv(256, _height), _height)
            var sourcePixels = List.filled(JR.imul(_width, _height), 0)
            _source.getRGB(sourcePixels, 0, _width, 0, 0, _width, _height)
            var pixels = List.filled(JR.imul(width, height), 0)
            if (true) {
                var y = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        y = JR.i32(y + 1)
                    }
                    jfirst = false
                    if (!((y < height))) break
                if (true) {
                    var x = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            x = JR.i32(x + _width)
                        }
                        jfirst = false
                        if (!((x < width))) break
                    JR.arraycopy(sourcePixels, JR.imul((JR.irem(y, _height)), _width), pixels, JR.i32(JR.imul(y, width) + x), _width)
                    }
                }
                }
            }
            _repeated = [Image.createRGBImage(pixels, width, height, true)]
        }
        return _repeated[0]
    }
    

    tile(graphics, x, y, w, h, offsetX, offsetY, opacity) {
        if ((opacity <= 0)) {
            return
        }
        var repeat = ((((((!_suppliedFrame && (opacity >= 255)) && (_width > 0)) && (_height > 0)) && (_width <= 128)) && (_height <= 128)) && (JR.lmul(w, h) > JR.lmul(256, 256)))
        var tile = (_suppliedFrame ? _source : (repeat ? this.repeatedTile() : this.tileImage(opacity)))
        var tileWidth = tile.getWidth()
        var tileHeight = tile.getHeight()
        var left = (x).max(graphics.getClipX())
        var top = (y).max(graphics.getClipY())
        var right = (JR.i32(x + w)).min(JR.i32(graphics.getClipX() + graphics.getClipWidth()))
        var bottom = (JR.i32(y + h)).min(JR.i32(graphics.getClipY() + graphics.getClipHeight()))
        if (true) {
            var row = top
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((row < bottom))) break
            var sy = JR.floorMod(JR.i32(JR.i32(row - y) + offsetY), tileHeight)
            var rows = (JR.i32(tileHeight - sy)).min(JR.i32(bottom - row))
            if (true) {
                var col = left
                var jfirst = true
                while (true) {
                    jfirst = false
                    if (!((col < right))) break
                var sx = JR.floorMod(JR.i32(JR.i32(col - x) + offsetX), tileWidth)
                var columns = (JR.i32(tileWidth - sx)).min(JR.i32(right - col))
                if (_suppliedFrame) {
                    graphics.drawRGB(_original, JR.i32(JR.imul(sy, tileWidth) + sx), tileWidth, col, row, columns, rows, true)
                } else {
                    graphics.drawRegion(tile, sx, sy, columns, rows, 0, col, row, JR.or(Graphics.LEFT, Graphics.TOP))
                }
                col = JR.i32(col + columns)
                }
            }
            row = JR.i32(row + rows)
            }
        }
    }
    

    region(graphics, x, y, maskX, maskY, maskWidth, maskHeight) {
        var left = (x).max(maskX)
        var top = (y).max(maskY)
        var right = (JR.i32(x + _width)).min(JR.i32(maskX + maskWidth))
        var bottom = (JR.i32(y + _height)).min(JR.i32(maskY + maskHeight))
        if (((left < right) && (top < bottom))) {
            graphics.drawRegion(_source, JR.i32(left - x), JR.i32(top - y), JR.i32(right - left), JR.i32(bottom - top), 0, left, top, JR.or(Graphics.LEFT, Graphics.TOP))
        }
    }
    

    static tint(pixel, tint) {
        if ((tint == 0xffffffff)) {
            return pixel
        }
        var alpha = JR.idiv(JR.imul((JR.ushr(pixel, 24)), (JR.ushr(tint, 24))), 255)
        var red = JR.idiv(JR.imul((JR.and(JR.shr(pixel, 16), 255)), (JR.and(JR.shr(tint, 16), 255))), 255)
        var green = JR.idiv(JR.imul((JR.and(JR.shr(pixel, 8), 255)), (JR.and(JR.shr(tint, 8), 255))), 255)
        var blue = JR.idiv(JR.imul((JR.and(pixel, 255)), (JR.and(tint, 255))), 255)
        return JR.or(JR.or(JR.or(JR.shl(alpha, 24), JR.shl(red, 16)), JR.shl(green, 8)), blue)
    }
    

    draw(graphics, x, y, angle, w, h) {
        this.draw(graphics, x, y, angle, w, h, 0xffffffff)
    }
    

    draw(graphics, x, y, angle, w, h, tint) {
        if (((w <= 0) || (h <= 0))) {
            return
        }
        var heading = JR.floorMod(angle, 360)
        if (((((_suppliedFrame && (heading == 0)) && (w == _width)) && (h == _height)) && (tint == 0xffffffff))) {
            graphics.drawRGB(_original, 0, w, x, y, w, h, true)
            return
        }
        if ((!_suppliedFrame && (((((((tint == 0xffffffff) && (heading == 0)) && (w == _width)) && (h == _height))) || (JR.lmul(w, h) > 1048576))))) {
            var left = (x).max(graphics.getClipX())
            var top = (y).max(graphics.getClipY())
            var right = (JR.i32(x + _width)).min(JR.i32(graphics.getClipX() + graphics.getClipWidth()))
            var bottom = (JR.i32(y + _height)).min(JR.i32(graphics.getClipY() + graphics.getClipHeight()))
            if (((left < right) && (top < bottom))) {
                graphics.drawRegion(_source, JR.i32(left - x), JR.i32(top - y), JR.i32(right - left), JR.i32(bottom - top), 0, left, top, JR.or(Graphics.LEFT, Graphics.TOP))
            }
            return
        }
        var columns = ((heading == 0) ? w : JR.d2i((JR.hypot(w, h)).ceil))
        var rows = ((heading == 0) ? h : columns)
        var drawX = JR.i32(x + JR.idiv((JR.i32(w - columns)), 2))
        var drawY = JR.i32(y + JR.idiv((JR.i32(h - rows)), 2))
        if (((((JR.i32(drawX + columns) <= graphics.getClipX()) || (JR.i32(drawY + rows) <= graphics.getClipY())) || (drawX >= JR.i32(graphics.getClipX() + graphics.getClipWidth()))) || (drawY >= JR.i32(graphics.getClipY() + graphics.getClipHeight())))) {
            return
        }
        if ((_original.count == 0)) {
            _original = List.filled(JR.imul(_width, _height), 0)
            _source.getRGB(_original, 0, _width, 0, 0, _width, _height)
        }
        if ((_rotated.count != JR.imul(columns, rows))) {
            _rotated = List.filled(JR.imul(columns, rows), 0)
        }
        if (((((_lastAngle != heading) || (_lastWidth != w)) || (_lastHeight != h)) || (_lastTint != tint))) {
            var cos = (((heading) * Num.pi / 180)).cos
            var sin = (((heading) * Num.pi / 180)).sin
            if (true) {
                var row = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        row = JR.i32(row + 1)
                    }
                    jfirst = false
                    if (!((row < rows))) break
                var dy = ((row + 0.5) - (rows * 0.5))
                if (true) {
                    var col = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            col = JR.i32(col + 1)
                        }
                        jfirst = false
                        if (!((col < columns))) break
                    var dx = ((col + 0.5) - (columns * 0.5))
                    var sx = JR.d2i((((_width * 0.5) + (((((cos * dx) + (sin * dy))) * _width) / w))).floor)
                    var sy = JR.d2i((((_height * 0.5) + (((((-sin * dx) + (cos * dy))) * _height) / h))).floor)
                    _rotated[JR.i32(JR.imul(row, columns) + col)] = (((((sx < 0) || (sy < 0)) || (sx >= _width)) || (sy >= _height)) ? 0 : GDWorldImage.tint(_original[JR.i32(JR.imul(sy, _width) + sx)], tint))
                    }
                }
                }
            }
            _lastWidth = w
            _lastHeight = h
            _lastAngle = heading
            _lastTint = tint
        }
        graphics.drawRGB(_rotated, 0, columns, drawX, drawY, columns, rows, true)
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../javax/microedition/lcdui/Image" for Image

class GDWorldImage_Source is JObject {
  javaClassName { "org.allbinary.game.layer.GDWorldImage_Source" }


  initZeroes_GDWorldImage_Source() {
  }
  initFields_GDWorldImage_Source() {
  }

  construct new() {
    initZeroes_GDWorldImage_Source()
    super()
    initFields_GDWorldImage_Source()
  }
        

        load(resource) {
            return Image.createImage("/" + JR.str(resource))
        }
}

