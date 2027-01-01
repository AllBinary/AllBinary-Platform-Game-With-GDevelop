// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException

// Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
class GDCurvePath is JObject {
  javaClassName { "org.allbinary.game.canvas.GDCurvePath" }

  paths { _paths }
  paths=(value) { _paths = value }
  motions { _motions }
  motions=(value) { _motions = value }

  initZeroes_GDCurvePath() {
    _paths = null
    _motions = null
  }
  initFields_GDCurvePath() {
        _paths = HashMap.new()
        _motions = WeakHashMap.new()
  }

  construct new() {
    initZeroes_GDCurvePath()
    super()
    initFields_GDCurvePath()
  }
    

    create(name, svg) {
        var track = GDCurvePath_Track.new()
        track.parse(svg)
        _paths.put(name, track)
    }
    

    endpoint(name, horizontal) {
        if (!_paths.containsKey(name)) {
            return 0
        }
        var track = _paths.get(name)
        return (horizontal ? track.x : track.y)
    }
    

    scale(name, x, y) {
        var result = GDCurvePath_Track.new()
        for (point in JR.iterable(_paths.get(name).points)) {
            result.add((x * point[0]), (y * point[1]))
        }
        _paths.put(name, result)
    }
    

    assign(owner, name, repeat) {
        _motions.put(owner, GDCurvePath_Motion.new(_paths.get(name), owner, repeat))
    }
    

    position(owner, offset) {
        if (_motions.containsKey(owner)) {
            _motions.get(owner).offset = offset
        }
    }
    

    accelerate(owner, target, amount) {
        if (!_motions.containsKey(owner)) {
            return
        }
        var motion = _motions.get(owner)
        motion.target = target
        motion.acceleration = (amount).abs
    }
    

    speed(owner) {
        return (_motions.containsKey(owner) ? _motions.get(owner).speed : 0)
    }
    

    angle(owner) {
        return (_motions.containsKey(owner) ? _motions.get(owner).angle : 0)
    }
    

    step(layer, delta) {
        if (!_motions.containsKey(layer)) {
            return
        }
        var motion = _motions.get(layer)
        var change = ((motion.acceleration * delta) / 1000.0)
        motion.speed = (motion.speed + JR.dmax(-change, JR.dmin(change, (motion.target - motion.speed))))
        var track = motion.track
        motion.offset = (motion.offset + ((motion.speed * delta) / 1000.0))
        if (motion.repeat) {
            motion.offset = (motion.offset - ((JR.idiv(motion.offset, track.count)).floor * track.count))
        } else {
            motion.offset = (0).max((track.count).min(motion.offset))
        }
        var high = JR.i32(track.points.size() - 1)
        var low = 0
        while ((JR.i32(high - low) > 1)) {
            var middle = JR.idiv((JR.i32(high + low)), 2)
            if ((track.points.get(middle)[2] < motion.offset)) {
                low = middle
            } else {
                high = middle
            }
        }
        var a = track.points.get(low)
        var b = track.points.get(high)
        var t = (((motion.offset - a[2])) / JR.dmax(0.000001, (b[2] - a[2])))
        motion.angle = (((((b[1] - a[1])).atan((b[0] - a[0]))) * 180 / Num.pi) + (((motion.speed < 0) ? 180 : 0)))
        if ((motion.angle < 0)) {
            motion.angle = (motion.angle + 360)
        }
        layer.gdObject.setX(JR.i32(JR.round(((motion.x + a[0]) + (((b[0] - a[0])) * t)))))
        layer.gdObject.setY(JR.i32(JR.round(((motion.y + a[1]) + (((b[1] - a[1])) * t)))))
        layer.updatePosition()
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/HashMap" for HashMap
import "../../../../java/util/WeakHashMap" for WeakHashMap
import "../../../../java/lang/Character" for Character

class GDCurvePath_Track is JObject {
  javaClassName { "org.allbinary.game.canvas.GDCurvePath_Track" }

  points { _points }
  points=(value) { _points = value }
  length { _length }
  length=(value) { _length = value }
  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }
  cx { _cx }
  cx=(value) { _cx = value }
  cy { _cy }
  cy=(value) { _cy = value }

  initZeroes_GDCurvePath_Track() {
    _points = null
    _length = 0.0
    _x = 0.0
    _y = 0.0
    _cx = 0.0
    _cy = 0.0
  }
  initFields_GDCurvePath_Track() {
            _points = ArrayList.new()
            
            
            
            
            
  }

  construct new() {
    initZeroes_GDCurvePath_Track()
    super()
    initFields_GDCurvePath_Track()
  }
        

        add(x, y) {
            if (!_points.isEmpty()) {
                _length = (_length + JR.hypot((x - _x), (y - _y)))
            }
            _x = x
            _y = y
            _points.add([x, y, _length])
        }
        

        cubic(a, b, c, d, e, f) {
            var startX = _x
            var startY = _y
            if (true) {
                var i = 1
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i <= 48))) break
                var t = (i / 48.0)
                var u = (1 - t)
                this.add(((((((u * u) * u) * startX) + ((((3 * u) * u) * t) * a)) + ((((3 * u) * t) * t) * c)) + (((t * t) * t) * e)), ((((((u * u) * u) * startY) + ((((3 * u) * u) * t) * b)) + ((((3 * u) * t) * t) * d)) + (((t * t) * t) * f)))
                }
            }
            _cx = c
            _cy = d
        }
        

        parse(svg) {
            var index = 0
            var mode = "M".bytes[0]
            var values = List.filled(6, 0.0)
            var count = 0
            while ((index < JR.length(svg))) {
                var first = JR.charAt(svg, index)
                if ((Character.isWhitespace(first) || (first == ",".bytes[0]))) {
                    index = JR.i32(index + 1)
                    continue
                }
                if (Character.isLetter(first)) {
                    mode = first
                    index = JR.i32(index + 1)
                    if (((mode == "z".bytes[0]) || (mode == "Z".bytes[0]))) {
                        this.add(_points.get(0)[0], _points.get(0)[1])
                    }
                    continue
                }
                var start = index
                if (((first == "-".bytes[0]) || (first == "+".bytes[0]))) {
                    index = JR.i32(index + 1)
                }
                while (((index < JR.length(svg)) && Character.isDigit(JR.charAt(svg, index)))) {
                    index = JR.i32(index + 1)
                }
                if (((index < JR.length(svg)) && (JR.charAt(svg, index) == ".".bytes[0]))) {
                    index = JR.i32(index + 1)
                    while (((index < JR.length(svg)) && Character.isDigit(JR.charAt(svg, index)))) {
                        index = JR.i32(index + 1)
                    }
                }
                var base = (Character.isLowerCase(mode) ? (((JR.irem(count, 2) == 0) ? _x : _y)) : 0)
                values[Fn.new {
var jold = count
count = JR.i32(jold + 1)
return jold
}.call()] = (base + JR.parseDouble(JR.substring(svg, start, index)))
                var jswitch0 = Character.toUpperCase(mode)
                if (jswitch0 == "M".bytes[0] || jswitch0 == "L".bytes[0]) {
                        if ((count == 2)) {
                            this.add(values[0], values[1])
                            count = 0
                        }
                        
                } else if (jswitch0 == "C".bytes[0]) {
                        if ((count == 6)) {
                            this.cubic(values[0], values[1], values[2], values[3], values[4], values[5])
                            count = 0
                        }
                        
                } else if (jswitch0 == "S".bytes[0]) {
                        if ((count == 4)) {
                            this.cubic(((2 * _x) - _cx), ((2 * _y) - _cy), values[0], values[1], values[2], values[3])
                            count = 0
                        }
                        
                } else {
                        Fiber.abort(JR.exception("IllegalArgumentException", "Unsupported SVG command " + JR.chr(mode)))
                }
            }
            if (((count != 0) || (_length == 0))) {
                Fiber.abort(JR.exception("IllegalArgumentException", "Incomplete SVG path"))
            }
        }
}

class GDCurvePath_Motion is JObject {
  javaClassName { "org.allbinary.game.canvas.GDCurvePath_Motion" }

  track { _track }
  track=(value) { _track = value }
  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }
  repeat { _repeat }
  repeat=(value) { _repeat = value }
  speed { _speed }
  speed=(value) { _speed = value }
  target { _target }
  target=(value) { _target = value }
  acceleration { _acceleration }
  acceleration=(value) { _acceleration = value }
  offset { _offset }
  offset=(value) { _offset = value }
  angle { _angle }
  angle=(value) { _angle = value }

  initZeroes_GDCurvePath_Motion() {
    _track = null
    _x = 0.0
    _y = 0.0
    _repeat = false
    _speed = 0.0
    _target = 0.0
    _acceleration = 0.0
    _offset = 0.0
    _angle = 0.0
  }
  initFields_GDCurvePath_Motion() {
            
            
            
            
            
            
            
            
            
  }
        
        construct new(track, layer, repeat) {
    initZeroes_GDCurvePath_Motion()
        super()
        initFields_GDCurvePath_Motion()
            _track = track
            _x = (layer.getXP() - track.points.get(0)[0])
            _y = (layer.getYP() - track.points.get(0)[1])
            _repeat = repeat
        }
}

