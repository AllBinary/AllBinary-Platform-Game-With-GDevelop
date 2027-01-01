// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException

// Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
class GDDungeonGenerator is JObject {
  javaClassName { "org.allbinary.game.canvas.GDDungeonGenerator" }

    static CORRIDOR { -1 }
    static FLOOR { -2 }
    static MAX_CELLS { 65536 }
  random { _random }
  random=(value) { _random = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  tiles { _tiles }
  tiles=(value) { _tiles = value }
  rooms { _rooms }
  rooms=(value) { _rooms = value }
  steps { _steps }
  steps=(value) { _steps = value }
  restarts { _restarts }
  restarts=(value) { _restarts = value }

  initZeroes_GDDungeonGenerator() {
    _random = null
    _width = 0
    _height = 0
    _tiles = null
    _rooms = null
    _steps = 0
    _restarts = 0
  }
  initFields_GDDungeonGenerator() {
        
        
        
        
        _rooms = ArrayList.new()
        
        
  }
    
    construct new(width, height, random) {
    initZeroes_GDDungeonGenerator()
        super()
        initFields_GDDungeonGenerator()
        if ((((width < 3) || (height < 3)) || (width > JR.idiv(GDDungeonGenerator.MAX_CELLS, height)))) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Invalid dungeon grid"))
        }
        _width = width
        _height = height
        _tiles = List.filled(JR.imul(width, height), 0)
        _random = random
    }
    

    range(min, max) {
        return JR.i32(min + _random.nextInt((1).max(JR.i32(JR.i32(max - min) + 1))))
    }
    

    free(x, y, w, h) {
        if (true) {
            var row = JR.i32(y - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    row = JR.i32(row + 1)
                }
                jfirst = false
                if (!((row <= JR.i32(y + h)))) break
            if (true) {
                var col = JR.i32(x - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        col = JR.i32(col + 1)
                    }
                    jfirst = false
                    if (!((col <= JR.i32(x + w)))) break
                if ((_tiles[JR.i32(JR.imul(row, _width) + col)] != 0)) {
                    return false
                }
                }
            }
            }
        }
        return true
    }
    

    rooms(count, minW, maxW, minH, maxH, attempts, thickness, loop, extra) {
        if (((minW > JR.i32(_width - 2)) || (minH > JR.i32(_height - 2)))) {
            return
        }
        if (true) {
            var attempt = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    attempt = JR.i32(attempt + 1)
                }
                jfirst = false
                if (!(((attempt < attempts) && (_rooms.size() < count)))) break
            var w = this.range((1).max(minW), (JR.i32(_width - 2)).min(maxW))
            var h = this.range((1).max(minH), (JR.i32(_height - 2)).min(maxH))
            var x = this.range(1, JR.i32(JR.i32(_width - w) - 1))
            var y = this.range(1, JR.i32(JR.i32(_height - h) - 1))
            if (!this.free(x, y, w, h)) {
                continue
            }
            _rooms.add([x, y, w, h])
            if (true) {
                var row = y
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        row = JR.i32(row + 1)
                    }
                    jfirst = false
                    if (!((row < JR.i32(y + h)))) break
                if (true) {
                    var col = x
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            col = JR.i32(col + 1)
                        }
                        jfirst = false
                        if (!((col < JR.i32(x + w)))) break
                    _tiles[JR.i32(JR.imul(row, _width) + col)] = _rooms.size()
                    }
                }
                }
            }
            }
        }
        var size = _rooms.size()
        if ((size < 2)) {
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
                if (!((i < size))) break
            this.join(JR.i32(i - 1), i, thickness)
            }
        }
        if ((loop && (size > 2))) {
            this.join(JR.i32(size - 1), 0, thickness)
        }
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < extra))) break
            var start = _random.nextInt(size)
            this.join(start, JR.irem((JR.i32(start + this.range(1, JR.i32(size - 1)))), size), thickness)
            }
        }
    }
    

    join(from, to, thickness) {
        var a = _rooms.get(from)
        var b = _rooms.get(to)
        var x = JR.i32(a[0] + JR.idiv(a[2], 2))
        var y = JR.i32(a[1] + JR.idiv(a[3], 2))
        var targetX = JR.i32(b[0] + JR.idiv(b[2], 2))
        var targetY = JR.i32(b[1] + JR.idiv(b[3], 2))
        var horizontal = _random.nextBoolean()
        var size = (1).max((thickness).min((_width).min(_height)))
        while (((x != targetX) || (y != targetY))) {
            if (((x != targetX) && ((horizontal || (y == targetY))))) {
                x = JR.i32(x + ((x < targetX) ? 1 : -1))
            } else {
                y = JR.i32(y + ((y < targetY) ? 1 : -1))
            }
            if (true) {
                var row = (1).max(JR.i32(y - JR.idiv(size, 2)))
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        row = JR.i32(row + 1)
                    }
                    jfirst = false
                    if (!((row < (JR.i32(_height - 1)).min(JR.i32(y + JR.idiv((JR.i32(size + 1)), 2)))))) break
                if (true) {
                    var col = (1).max(JR.i32(x - JR.idiv(size, 2)))
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            col = JR.i32(col + 1)
                        }
                        jfirst = false
                        if (!((col < (JR.i32(_width - 1)).min(JR.i32(x + JR.idiv((JR.i32(size + 1)), 2)))))) break
                    var cell = JR.i32(JR.imul(row, _width) + col)
                    if ((_tiles[cell] == 0)) {
                        _tiles[cell] = GDDungeonGenerator.CORRIDOR
                    }
                    }
                }
                }
            }
            _steps = JR.i32(_steps + 1)
        }
    }
    

    cave(fraction, brush, border) {
        var margin = (1).max(border)
        if ((margin > JR.idiv((JR.i32((_width).min(_height) - 1)), 2))) {
            return
        }
        var target = (JR.imul((JR.i32(_width - JR.imul(2, margin))), (JR.i32(_height - JR.imul(2, margin))))).min(JR.i32(JR.round((JR.dmin(1, fraction) * _tiles.count))))
        var frontier = List.filled(_tiles.count, 0)
        var queued = List.filled(_tiles.count, false)
        var center = JR.i32(JR.imul(JR.idiv(_height, 2), _width) + JR.idiv(_width, 2))
        var head = center
        frontier[0] = head
        queued[head] = true
        var active = 1
        var carved = 0
        var retraced = 0
        var directions = [1, -1, _width, JR.i32(-_width)]
        var size = (1).max((brush).min((_width).min(_height)))
        while (((carved < target) && (active > 0))) {
            if ((retraced >= JR.imul(size, 4))) {
                var index = _random.nextInt(active)
                head = frontier[index]
                frontier[index] = frontier[Fn.new {
active = JR.i32(active - 1)
return active
}.call()]
                if ((_tiles[head] != 0)) {
                    continue
                }
                _restarts = JR.i32(_restarts + 1)
            }
            var previous = carved
            var x = JR.irem(head, _width)
            var y = JR.idiv(head, _width)
            if (true) {
                var row = (margin).max(JR.i32(y - JR.idiv(size, 2)))
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        row = JR.i32(row + 1)
                    }
                    jfirst = false
                    if (!((row < (JR.i32(_height - margin)).min(JR.i32(y + JR.idiv((JR.i32(size + 1)), 2)))))) break
                if (true) {
                    var col = (margin).max(JR.i32(x - JR.idiv(size, 2)))
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            col = JR.i32(col + 1)
                        }
                        jfirst = false
                        if (!((col < (JR.i32(_width - margin)).min(JR.i32(x + JR.idiv((JR.i32(size + 1)), 2)))))) break
                    var cell = JR.i32(JR.imul(row, _width) + col)
                    if ((_tiles[cell] != 0)) {
                        continue
                    }
                    _tiles[cell] = GDDungeonGenerator.FLOOR
                    carved = JR.i32(carved + 1)
                    for (delta in JR.iterable(directions)) {
                        var next = JR.i32(cell + delta)
                        var nx = JR.irem(next, _width)
                        var ny = JR.idiv(next, _width)
                        if ((((((!queued[next] && (_tiles[next] == 0)) && (nx >= margin)) && (nx < JR.i32(_width - margin))) && (ny >= margin)) && (ny < JR.i32(_height - margin)))) {
                            frontier[Fn.new {
var jold = active
active = JR.i32(jold + 1)
return jold
}.call()] = next
                            queued[next] = true
                        }
                    }
                    }
                }
                }
            }
            _steps = JR.i32(_steps + 1)
            retraced = ((previous == carved) ? JR.i32(retraced + 1) : 0)
            var next = JR.i32(head + directions[_random.nextInt(4)])
            if (((((JR.irem(next, _width) < margin) || (JR.irem(next, _width) >= JR.i32(_width - margin))) || (JR.idiv(next, _width) < margin)) || (JR.idiv(next, _width) >= JR.i32(_height - margin)))) {
                head = center
                _restarts = JR.i32(_restarts + 1)
            } else {
                head = next
            }
        }
    }
    

    neighbors(cell) {
        var count = 0
        if (true) {
            var dy = -1
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    dy = JR.i32(dy + 1)
                }
                jfirst = false
                if (!((dy <= 1))) break
            if (true) {
                var dx = -1
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        dx = JR.i32(dx + 1)
                    }
                    jfirst = false
                    if (!((dx <= 1))) break
                var x = JR.i32(JR.irem(cell, _width) + dx)
                var y = JR.i32(JR.idiv(cell, _width) + dy)
                if ((((((((dx == 0) && (dy == 0))) || (x < 0)) || (y < 0)) || (x >= _width)) || (y >= _height))) {
                    continue
                }
                var adjacent = _tiles[JR.i32(JR.imul(y, _width) + x)]
                if ((adjacent != 0)) {
                    count = JR.i32(count + 1)
                }
                }
            }
            }
        }
        return count
    }
    

    entrance(cell) {
        return ((_tiles[cell] == GDDungeonGenerator.CORRIDOR) && (((((_tiles[JR.i32(cell - 1)] > 0) || (_tiles[JR.i32(cell + 1)] > 0)) || (_tiles[JR.i32(cell - _width)] > 0)) || (_tiles[JR.i32(cell + _width)] > 0))))
    }
    

    static enabled(value) {
        return ((JR.equalsIgnoreCase("yes", value) || JR.equalsIgnoreCase("true", value)) || JR.objectEquals("1", value))
    }
    

    static generate(call, cave, objects, images) {
        var tile = JR.d2i(call.n(1))
        var width = JR.d2i(call.n(2))
        var height = JR.d2i(call.n(3))
        if ((((((tile <= 0) || (width < 3)) || (height < 3)) || (width > JR.idiv(GDDungeonGenerator.MAX_CELLS, height))) || (tile > JR.idiv(Integer.MAX_VALUE, (width).max(height))))) {
            return false
        }
        var map = GDDungeonGenerator.new(width, height, call.state.instanceRandom)
        var layer = GDInstructionOperands.unquote(call.p((cave ? 6 : 8)))
        var clear = GDDungeonGenerator.enabled(call.p((cave ? 11 : 19)))
        var floor = call.p(5)
        var wall = call.p((cave ? 12 : 20))
        if ((!objects.containsKey(floor) || ((!cave && !objects.containsKey(call.p(6)))))) {
            return false
        }
        if (cave) {
            map.cave(call.n(8), JR.d2i(call.n(9)), JR.d2i(call.n(10)))
        } else {
            map.rooms(JR.d2i(call.n(7)), JR.d2i(call.n(9)), JR.d2i(call.n(10)), JR.d2i(call.n(11)), JR.d2i(call.n(12)), JR.d2i(call.n(15)), JR.d2i(call.n(17)), GDDungeonGenerator.enabled(call.p(16)), JR.d2i(call.n(18)))
        }
        call.variables.set(call.scene, "__DungeonGenerator.StepsTaken", map.steps)
        call.variables.set(call.scene, "__DungeonGenerator.WalkerRestarts", map.restarts)
        var state = call.state
        if (state.dungeonLayers.add(layer)) {
            state.centerWorldView(layer, JR.idiv((JR.i32(JR.imul(width, tile) - call.util.SceneWindowWidth())), 2), JR.idiv((JR.i32(JR.imul(height, tile) - call.util.SceneWindowHeight())), 2))
            var preview = call.numericVariable(call.scene, "ZoomTarget")
            if ((preview > 0)) {
                state.setCameraZoom(layer, preview)
            }
        }
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < map.rooms.size()))) break
            var bounds = map.rooms.get(i)
            var room = GDDungeonGenerator.place(state, objects.get(floor), images.get(floor), layer, JR.imul(tile, bounds[0]), JR.imul(tile, bounds[1]), JR.imul(tile, bounds[2]), JR.imul(tile, bounds[3]))
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomID", JR.i32(i + 1))
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomWidth", bounds[2])
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomHeight", bounds[3])
            state.variables.set(room.gdObject, "__DungeonGenerator.Visited", true)
            }
        }
        if (true) {
            var cell = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    cell = JR.i32(cell + 1)
                }
                jfirst = false
                if (!((cell < map.tiles.count))) break
            var kind = map.tiles[cell]
            if ((kind > 0)) {
                continue
            }
            var name = null
            if ((kind == GDDungeonGenerator.FLOOR)) {
                name = floor
            } else if ((kind == GDDungeonGenerator.CORRIDOR)) {
                name = call.p(6)
            } else if ((objects.containsKey(wall) && (map.neighbors(cell) != 0))) {
                name = wall
            } else if ((!clear && objects.containsKey(call.p(4)))) {
                name = call.p(4)
            } else {
                continue
            }
            var item = GDDungeonGenerator.place(state, objects.get(name), images.get(name), layer, JR.imul(tile, (JR.irem(cell, width))), JR.imul(tile, (JR.idiv(cell, width))), tile, tile)
            if ((kind == GDDungeonGenerator.CORRIDOR)) {
                state.variables.set(item.gdObject, "__DungeonGenerator.IsRoomEntrance", (map.entrance(cell) ? 1 : 0))
            } else if (((kind == GDDungeonGenerator.FLOOR) && GDDungeonGenerator.enabled(call.p(13)))) {
                state.variables.set(item.gdObject, "__DungeonGenerator.Neighbors", map.neighbors(cell))
            }
            }
        }
        return true
    }
    

    static place(state, factory, image, layer, x, y, width, height) {
        var item = factory.createSized(state, x, y, layer, width, height, (image.isEmpty ? GDObject.NO_SHARED_FRAME : state.worldImage(image)))
        item.setTextGeometry(width, height)
        item.viewZoom = state.cameraZoom(layer)
        item.viewOriginX = state.cameraLeft(layer)
        item.viewOriginY = state.cameraTop(layer)
        return item
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../org/allbinary/game/layout/GDObject" for GDObject
import "../../../../java/lang/Integer" for Integer
import "./GDInstructionOperands" for GDInstructionOperands

