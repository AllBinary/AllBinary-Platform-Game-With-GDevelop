// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException

// One editable square-tile layer, with shared visual and platform state. 
class GDMutableGrid is JObject {
  javaClassName { "org.allbinary.game.layer.GDMutableGrid" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDMutableGrid.new()
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  columns { _columns }
  columns=(value) { _columns = value }
  rows { _rows }
  rows=(value) { _rows = value }
  size { _size }
  size=(value) { _size = value }
  stride { _stride }
  stride=(value) { _stride = value }
  ids { _ids }
  ids=(value) { _ids = value }
  source { _source }
  source=(value) { _source = value }
  picture { _picture }
  picture=(value) { _picture = value }
  solid { _solid }
  solid=(value) { _solid = value }
  bounds { _bounds }
  bounds=(value) { _bounds = value }

  initZeroes_GDMutableGrid() {
    _columns = 0
    _rows = 0
    _size = 0
    _stride = 0
    _ids = null
    _source = null
    _picture = null
    _solid = null
    _bounds = null
  }
  initFields_GDMutableGrid() {
        
        
        
        
        _ids = List.filled(0, 0)
        _source = List.filled(0, 0)
        _picture = List.filled(0, 0)
        _solid = List.filled(0, false)
        _bounds = List.filled(0, 0)
  }
    
    construct new() {
    initZeroes_GDMutableGrid()
        super()
        initFields_GDMutableGrid()
    }
    
    construct new(map, resource, columns, rows, size, cells, collision) {
    initZeroes_GDMutableGrid()
        super()
        initFields_GDMutableGrid()
        _columns = columns
        _rows = rows
        _size = size
        var image = GDWorldImage.load(resource)
        _stride = image.getWidth()
        _source = List.filled(JR.imul(_stride, image.getHeight()), 0)
        image.getRGB(_source, 0, _stride, 0, 0, _stride, image.getHeight())
        _solid = List.filled(JR.imul(JR.idiv(_stride, size), (JR.idiv(image.getHeight(), size))), false)
        for (token in JR.iterable(JR.split(collision, ","))) {
            if (!token.trim().isEmpty) {
                _solid[JR.parseInt(token.trim(), 10)] = true
            }
        }
        _picture = List.filled(JR.imul(JR.imul(JR.imul(columns, rows), size), size), 0)
        var tokens = JR.split(cells, ",")
        if ((tokens.count != JR.imul(columns, rows))) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Bad grid length"))
        }
        _ids = List.filled(tokens.count, 0)
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _ids.count))) break
            _ids[i] = JR.parseInt(tokens[i], 10)
            this.copyCell(i)
            }
        }
        this.rebuild(map)
    }
    

    copyCell(at) {
        var id = _ids[at]
        var across = JR.idiv(_stride, _size)
        var from = JR.imul((JR.i32(JR.imul(JR.idiv(id, across), _stride) + JR.irem(id, across))), _size)
        var width = JR.imul(_columns, _size)
        var to = JR.imul((JR.i32(JR.imul(JR.idiv(at, _columns), width) + JR.irem(at, _columns))), _size)
        if (true) {
            var y = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    y = JR.i32(y + 1)
                }
                jfirst = false
                if (!((y < _size))) break
            if ((id < 0)) {
                Arrays.fill(_picture, JR.i32(to + JR.imul(y, width)), JR.i32(JR.i32(to + JR.imul(y, width)) + _size), 0)
            } else {
                JR.arraycopy(_source, JR.i32(from + JR.imul(y, _stride)), _picture, JR.i32(to + JR.imul(y, width)), _size)
            }
            }
        }
    }
    

    rebuild(map) {
        map.worldImage[0].setFrame(_picture)
        var rectangles = List.filled(JR.imul(_ids.count, 4), 0)
        var used = 0
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _ids.count))) break
            var id = _ids[i]
            if (((id < 0) || !_solid[id])) {
                continue
            }
            var x = JR.irem(i, _columns)
            var y = JR.idiv(i, _columns)
            var left = JR.idiv(JR.imul(x, map.gdObject.width), _columns)
            var top = JR.idiv(JR.imul(y, map.gdObject.height), _rows)
            rectangles[Fn.new {
var jold = used
used = JR.i32(jold + 1)
return jold
}.call()] = left
            rectangles[Fn.new {
var jold = used
used = JR.i32(jold + 1)
return jold
}.call()] = top
            rectangles[Fn.new {
var jold = used
used = JR.i32(jold + 1)
return jold
}.call()] = JR.i32(JR.idiv(JR.imul((JR.i32(x + 1)), map.gdObject.width), _columns) - left)
            rectangles[Fn.new {
var jold = used
used = JR.i32(jold + 1)
return jold
}.call()] = JR.i32(JR.idiv(JR.imul((JR.i32(y + 1)), map.gdObject.height), _rows) - top)
            }
        }
        _bounds = Arrays.copyOf(rectangles, used)
        map.tileSurfaces = Arrays.copyOf(_bounds, _bounds.count)
        if (true) {
            var r = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    r = JR.i32(r + 4)
                }
                jfirst = false
                if (!((r < used))) break
            map.tileSurfaces[JR.i32(r + 2)] = JR.i32(map.tileSurfaces[JR.i32(r + 2)] + map.tileSurfaces[r])
            map.tileSurfaces[JR.i32(r + 3)] = JR.i32(map.tileSurfaces[JR.i32(r + 3)] + map.tileSurfaces[JR.i32(r + 1)])
            }
        }
    }
    

    at(map, cursor) {
        var x = JR.i32(cursor.gdObject.CenterX() - map.gdObject.X())
        var y = JR.i32(cursor.gdObject.CenterY() - map.gdObject.Y())
        if (((((x < 0) || (y < 0)) || (x >= map.gdObject.width)) || (y >= map.gdObject.height))) {
            return -1
        }
        return JR.i32(JR.imul((JR.idiv(JR.imul(y, _rows), map.gdObject.height)), _columns) + JR.idiv(JR.imul(x, _columns), map.gdObject.width))
    }
    

    id(cell) {
        return (((cell < 0) || (cell >= _ids.count)) ? -1 : _ids[cell])
    }
    

    set(map, cell, value) {
        if ((((((cell < 0) || (cell >= _ids.count)) || (value < -1)) || (value >= _solid.count)) || (_ids[cell] == value))) {
            return
        }
        _ids[cell] = value
        this.copyCell(cell)
        this.rebuild(map)
    }
    

    snap(map, cursor, cell) {
        if ((cell < 0)) {
            return
        }
        var x = JR.i32(map.gdObject.X() + JR.idiv(JR.imul((JR.i32(JR.imul(2, (JR.irem(cell, _columns))) + 1)), map.gdObject.width), (JR.imul(2, _columns))))
        var y = JR.i32(map.gdObject.Y() + JR.idiv(JR.imul((JR.i32(JR.imul(2, (JR.idiv(cell, _columns))) + 1)), map.gdObject.height), (JR.imul(2, _rows))))
        cursor.setPosition(JR.i32(x - JR.idiv(cursor.gdObject.width, 2)), JR.i32(y - JR.idiv(cursor.gdObject.height, 2)), cursor.getZP())
        cursor.updateGDObject(0)
    }
}

import "../../../../java/util/Arrays" for Arrays
import "./GDWorldImage" for GDWorldImage

