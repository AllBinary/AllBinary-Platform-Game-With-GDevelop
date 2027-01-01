// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException

// Projects the imported Tiled layers and per-cell animation sequences. 
class GDTiledScene is JObject {
  javaClassName { "org.allbinary.game.layer.GDTiledScene" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDTiledScene.new()
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  maps { _maps }
  maps=(value) { _maps = value }
  atlas { _atlas }
  atlas=(value) { _atlas = value }
  frame { _frame }
  frame=(value) { _frame = value }
  stride { _stride }
  stride=(value) { _stride = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  fps { _fps }
  fps=(value) { _fps = value }
  elapsed { _elapsed }
  elapsed=(value) { _elapsed = value }
  lastIndex { _lastIndex }
  lastIndex=(value) { _lastIndex = value }
  lastMode { _lastMode }
  lastMode=(value) { _lastMode = value }
  lastFile { _lastFile }
  lastFile=(value) { _lastFile = value }
  lastFrame { _lastFrame }
  lastFrame=(value) { _lastFrame = value }
  tick { _tick }
  tick=(value) { _tick = value }
  file { _file }
  file=(value) { _file = value }
  mode { _mode }
  mode=(value) { _mode = value }
  index { _index }
  index=(value) { _index = value }
  speed { _speed }
  speed=(value) { _speed = value }

  initZeroes_GDTiledScene() {
    _maps = null
    _atlas = null
    _frame = null
    _stride = 0
    _width = 0
    _height = 0
    _fps = 0.0
    _elapsed = 0.0
    _lastIndex = 0
    _lastMode = null
    _lastFile = null
    _lastFrame = 0
    _tick = 0
    _file = null
    _mode = null
    _index = 0
    _speed = 0.0
  }
  initFields_GDTiledScene() {
        _maps = HashMap.new()
        _atlas = List.filled(0, 0)
        _frame = List.filled(0, 0)
        
        
        
        
        
        _lastIndex = -1
        _lastMode = ""
        _lastFile = ""
        _lastFrame = -1
        
        _file = ""
        _mode = ""
        
        
  }
    
    construct new() {
    initZeroes_GDTiledScene()
        super()
        initFields_GDTiledScene()
    }
    
    construct new(file, mode, index, fps, speed) {
    initZeroes_GDTiledScene()
        super()
        initFields_GDTiledScene()
        _file = file
        _mode = mode
        _index = index
        _fps = fps
        _speed = speed
    }
    

    add(file, texture, w, h, tileSize, animated, layers) {
        if ((_atlas.count == 0)) {
            var source = GDWorldImage.load(texture)
            _stride = source.getWidth()
            _atlas = List.filled(JR.imul(_stride, source.getHeight()), 0)
            source.getRGB(_atlas, 0, _stride, 0, 0, _stride, source.getHeight())
            _width = w
            _height = h
            _frame = List.filled(JR.imul(w, h), 0)
        }
        if (((_width != w) || (_height != h))) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Inconsistent map size " + JR.str(file)))
        }
        _maps.put(file, GDTiledScene_MapData.new(tileSize, animated, layers))
    }
    

    update(image, milliseconds) {
        var map = _maps.get(_file)
        if ((map == null)) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Unknown Tiled map " + JR.str(_file)))
        }
        if (((map.animated && (_speed > 0)) && (_fps > 0))) {
            _elapsed = (_elapsed + (((milliseconds * 0.001) * _fps) * _speed))
            var frames = JR.d2i(_elapsed)
            _tick = JR.i32(_tick + frames)
            _elapsed = (_elapsed - frames)
        }
        if (((((_tick == _lastFrame) && (_index == _lastIndex)) && JR.objectEquals(_mode, _lastMode)) && JR.objectEquals(_file, _lastFile))) {
            return
        }
        Arrays.fill(_frame, 0)
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < map.layers.count))) break
            var layer = map.layers[i]
            if ((JR.objectEquals("index", _mode) ? (i != _index) : (JR.objectEquals("visible", _mode) && (layer[0] == 0)))) {
                continue
            }
            var size = map.tileSize
            var offset = 1
            while ((offset < layer.count)) {
                var x = layer[Fn.new {
var jold = offset
offset = JR.i32(jold + 1)
return jold
}.call()]
                var y = layer[Fn.new {
var jold = offset
offset = JR.i32(jold + 1)
return jold
}.call()]
                var flags = layer[Fn.new {
var jold = offset
offset = JR.i32(jold + 1)
return jold
}.call()]
                var count = layer[Fn.new {
var jold = offset
offset = JR.i32(jold + 1)
return jold
}.call()]
                var sample = (offset + (JR.floorMod(_tick, count) * 2))
                var u = layer[sample]
                var v = layer[JR.i32(sample + 1)]
                offset = JR.i32(offset + JR.imul(count, 2))
                if (true) {
                    var dy = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            dy = JR.i32(dy + 1)
                        }
                        jfirst = false
                        if (!((dy < size))) break
                    if (((JR.i32(y + dy) < 0) || (JR.i32(y + dy) >= _height))) {
                        continue
                    }
                    var iy = (((JR.and(flags, 2)) == 0) ? dy : JR.i32(JR.i32(size - 1) - dy))
                    if (true) {
                        var dx = 0
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                dx = JR.i32(dx + 1)
                            }
                            jfirst = false
                            if (!((dx < size))) break
                        if (((JR.i32(x + dx) < 0) || (JR.i32(x + dx) >= _width))) {
                            continue
                        }
                        var ix = (((JR.and(flags, 4)) == 0) ? dx : JR.i32(JR.i32(size - 1) - dx))
                        var pixel = (((JR.and(flags, 1)) == 0) ? _atlas[JR.i32(JR.i32(JR.imul((JR.i32(v + iy)), _stride) + u) + ix)] : _atlas[JR.i32(JR.i32(JR.imul((JR.i32(v + ix)), _stride) + u) + iy)])
                        if ((JR.ushr(pixel, 24) != 0)) {
                            _frame[JR.i32(JR.i32(JR.imul((JR.i32(y + dy)), _width) + x) + dx)] = pixel
                        }
                        }
                    }
                    }
                }
            }
            }
        }
        _lastFrame = _tick
        _lastIndex = _index
        _lastMode = _mode
        _lastFile = _file
        image.setFrame(_frame)
    }
}

import "../../../../java/util/HashMap" for HashMap
import "../../../../java/util/Arrays" for Arrays
import "./GDWorldImage" for GDWorldImage

class GDTiledScene_MapData is JObject {
  javaClassName { "org.allbinary.game.layer.GDTiledScene_MapData" }

  layers { _layers }
  layers=(value) { _layers = value }
  animated { _animated }
  animated=(value) { _animated = value }
  tileSize { _tileSize }
  tileSize=(value) { _tileSize = value }

  initZeroes_GDTiledScene_MapData() {
    _layers = null
    _animated = false
    _tileSize = 0
  }
  initFields_GDTiledScene_MapData() {
            
            
            
  }
        
        construct new(tileSize, animated, layers) {
    initZeroes_GDTiledScene_MapData()
        super()
        initFields_GDTiledScene_MapData()
            _tileSize = tileSize
            _animated = animated
            _layers = List.filled(layers.count, null)
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < layers.count))) break
                var tokens = JR.split(layers[i], ",")
                _layers[i] = List.filled(tokens.count, 0)
                if (true) {
                    var k = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            k = JR.i32(k + 1)
                        }
                        jfirst = false
                        if (!((k < tokens.count))) break
                    _layers[i][k] = JR.parseInt(tokens[k], 10)
                    }
                }
                }
            }
        }
}

