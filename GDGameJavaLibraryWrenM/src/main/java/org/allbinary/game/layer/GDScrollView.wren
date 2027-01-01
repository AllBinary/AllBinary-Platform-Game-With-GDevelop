// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException

// A vertical ScrollableText surface with a fixed track and a draggable thumb. 
class GDScrollView is JObject {
  javaClassName { "org.allbinary.game.layer.GDScrollView" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDScrollView.new()
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  track { _track }
  track=(value) { _track = value }
  thumb { _thumb }
  thumb=(value) { _thumb = value }
  stride { _stride }
  stride=(value) { _stride = value }
  limit { _limit }
  limit=(value) { _limit = value }
  pixels { _pixels }
  pixels=(value) { _pixels = value }
  view { _view }
  view=(value) { _view = value }
  pointer { _pointer }
  pointer=(value) { _pointer = value }
  start { _start }
  start=(value) { _start = value }
  initial { _initial }
  initial=(value) { _initial = value }
  thumbDrag { _thumbDrag }
  thumbDrag=(value) { _thumbDrag = value }
  page { _page }
  page=(value) { _page = value }
  offset { _offset }
  offset=(value) { _offset = value }

  initZeroes_GDScrollView() {
    _width = 0
    _height = 0
    _track = 0
    _thumb = 0
    _stride = 0
    _limit = 0
    _pixels = null
    _view = null
    _pointer = 0
    _start = 0
    _initial = 0
    _thumbDrag = false
    _page = false
    _offset = 0
  }
  initFields_GDScrollView() {
        
        
        
        
        
        
        _pixels = List.filled(0, 0)
        _view = List.filled(0, 0)
        _pointer = -1
        
        
        
        
        
  }
    
    construct new() {
    initZeroes_GDScrollView()
        super()
        initFields_GDScrollView()
    }
    
    construct new(asset, width, height, track, thumb) {
    initZeroes_GDScrollView()
        super()
        initFields_GDScrollView()
        var atlas = GDWorldImage.load(asset)
        _width = width
        _height = height
        _track = track
        _thumb = thumb
        _stride = atlas.getWidth()
        _limit = JR.i32(atlas.getHeight() - height)
        if ((((_limit < 0) || (_stride < JR.i32(width + track))) || (thumb > height))) {
            Fiber.abort(JR.exception("IllegalArgumentException", asset))
        }
        _pixels = List.filled(JR.imul(_stride, atlas.getHeight()), 0)
        _view = List.filled(JR.imul(width, height), 0)
        atlas.getRGB(_pixels, 0, _stride, 0, 0, _stride, atlas.getHeight())
    }
    

    position() {
        return _offset
    }
    

    range() {
        return _limit
    }
    

    thumbY(position) {
        return ((_limit == 0) ? 0 : JR.roundf(((position * (JR.i32(_height - _thumb))) / _limit)))
    }
    

    drag(id, x, y, currentY, released) {
        if ((((((_limit == 0) || (x < 0)) || (y < 0)) || (x >= _width)) || (y >= _height))) {
            return
        }
        if ((_pointer == -1)) {
            _pointer = id
            _initial = _offset
            _start = y
            _thumbDrag = ((_track > 0) && (x >= JR.i32(_width - _track)))
            var top = this.thumbY(_offset)
            _page = (_thumbDrag && (((y < top) || (y >= JR.i32(top + _thumb)))))
        }
        if ((_pointer != id)) {
            return
        }
        if (_page) {
            if (released) {
                _offset = ((currentY < this.thumbY(_initial)) ? 0 : _limit)
            }
        } else {
            var delta = JR.i32(currentY - _start)
            var change = (_thumbDrag ? JR.roundf(((delta * _limit) / (1).max(JR.i32(_height - _thumb)))) : JR.i32(-delta))
            _offset = (0).max((_limit).min(JR.i32(_initial + change)))
        }
        if (released) {
            _pointer = -1
        }
    }
    

    end() {
        _pointer = -1
    }
    

    paint(graphics, x, y) {
        var position = _offset
        var top = this.thumbY(position)
        var textWidth = JR.i32(_width - _track)
        if (true) {
            var row = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    row = JR.i32(row + 1)
                }
                jfirst = false
                if (!((row < _height))) break
            var dest = JR.imul(row, _width)
            JR.arraycopy(_pixels, JR.imul((JR.i32(position + row)), _stride), _view, dest, textWidth)
            if ((_track == 0)) {
                continue
            }
            JR.arraycopy(_pixels, JR.i32(JR.imul(row, _stride) + textWidth), _view, JR.i32(dest + textWidth), _track)
            if (((row >= top) && (row < JR.i32(top + _thumb)))) {
                var start = JR.i32(JR.imul((JR.i32(row - top)), _stride) + _width)
                if (true) {
                    var col = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            col = JR.i32(col + 1)
                        }
                        jfirst = false
                        if (!((col < _track))) break
                    var color = _pixels[JR.i32(start + col)]
                    if (((JR.ushr(color, 24)) > 127)) {
                        _view[JR.i32(JR.i32(dest + textWidth) + col)] = color
                    }
                    }
                }
            }
            }
        }
        graphics.drawRGB(_view, 0, _width, x, y, _width, _height, true)
    }
}

import "./GDWorldImage" for GDWorldImage

