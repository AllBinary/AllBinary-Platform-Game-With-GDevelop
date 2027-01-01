// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Fixed-step ground and air motion on a Tiled polygon profile. 
class GDHedgehogMotion is JObject {
  javaClassName { "org.allbinary.game.canvas.GDHedgehogMotion" }

  bodies { _bodies }
  bodies=(value) { _bodies = value }

  initZeroes_GDHedgehogMotion() {
    _bodies = null
  }
  initFields_GDHedgehogMotion() {
        _bodies = IdentityHashMap.new()
  }

  construct new() {
    initZeroes_GDHedgehogMotion()
    super()
    initFields_GDHedgehogMotion()
  }
    

    body(layer) {
        if (!_bodies.containsKey(layer)) {
            _bodies.put(layer, GDHedgehogMotion_Body.new(layer))
        }
        return _bodies.get(layer)
    }
    

    reset() {
        _bodies.clear()
    }
    

    control(layer, control) {
        var body = this.body(layer)
        if (JR.objectEquals("Left", control)) {
            body.left = true
        } else if (JR.objectEquals("Right", control)) {
            body.right = true
        } else if (JR.objectEquals("Jump", control)) {
            body.jump = true
        }
    }
    

    static approach(value, target, change) {
        return ((value < target) ? JR.dmin(target, (value + change)) : JR.dmax(target, (value - change)))
    }
    

    step_ja17(jargs) {
        var layer = jargs[0]
        var state = jargs[1]
        var profile = jargs[2]
        var milliseconds = jargs[3]
        var name = jargs[4]
        var controls = jargs[5]
        var gravity = jargs[6]
        var jump = jargs[7]
        var maxSpeed = jargs[8]
        var fallLimit = jargs[9]
        var acceleration = jargs[10]
        var airAcceleration = jargs[11]
        var friction = jargs[12]
        var braking = jargs[13]
        var jumpReducer = jargs[14]
        var originToFoot = jargs[15]
        var sensor = jargs[16]
        var body = this.body(layer)
        var anyType = layer.gdObject
        var foot = anyType.height
        if (controls) {
            body.left = JR.or(body.left, state.held("Left"))
            body.right = JR.or(body.right, state.held("Right"))
            body.jump = JR.or(body.jump, state.held("Space"))
        }
        if (((JR.round(body.x) != layer.getXP()) || (JR.round(body.y) != layer.getYP()))) {
            body.x = layer.getXP()
            body.y = layer.getYP()
            body.grounded = false
        }
        if (!body.placed) {
            body.y = (body.y - (foot - originToFoot))
            body.placed = true
        }
        var direction = JR.i32(((body.right ? 1 : 0)) - ((body.left ? 1 : 0)))
        if (((!body.jump && body.previousJump) && (body.vy < (-jump * jumpReducer)))) {
            body.vy = (-jump * jumpReducer)
        }
        var steps = (1).max(JR.d2i((((100).min(milliseconds) / 8.0)).ceil))
        var dt = (((100).min(milliseconds) * 0.001) / steps)
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < steps))) break
            var bottom = (body.y + foot)
            var rate = (body.grounded ? (((direction == 0) ? friction : ((((body.vx * direction) < 0) ? braking : acceleration)))) : airAcceleration)
            if (((direction != 0) || body.grounded)) {
                body.vx = GDHedgehogMotion.approach(body.vx, (direction * maxSpeed), (rate * dt))
            }
            if (((body.grounded && body.jump) && !body.previousJump)) {
                body.vy = -jump
                body.grounded = false
            }
            var dx = (body.vx * dt)
            body.x = (body.x + dx)
            body.vy = JR.dmin(fallLimit, (body.vy + (gravity * dt)))
            var dy = (body.vy * dt)
            var snap = (body.grounded ? JR.dmax(3, ((dx).abs + 1)) : 1)
            var surface = profile.support((body.x + sensor), bottom, snap, JR.dmax(snap, dy))
            if (((body.vy >= 0) && Double.isFinite(surface))) {
                body.y = (surface - foot)
                body.vy = 0
                body.grounded = true
            } else {
                body.grounded = false
                body.y = (body.y + dy)
            }
            }
        }
        anyType.setX(JR.i32(JR.round(body.x)))
        anyType.setY(JR.i32(JR.round(body.y)))
        layer.updatePosition()
        var prefix = JR.str("__behavior." + JR.str(name)) + "."
        state.variables.set(anyType, JR.str(prefix) + "GroundSpeed", body.vx)
        state.variables.set(anyType, JR.str(prefix) + "SpeedX", body.vx)
        state.variables.set(anyType, JR.str(prefix) + "SpeedY", body.vy)
        state.variables.set(anyType, JR.str(prefix) + "IsOnFloor", body.grounded)
        state.variables.set(anyType, JR.str(prefix) + "IsJumping", (!body.grounded && (body.vy < 0)))
        state.variables.set(anyType, JR.str(prefix) + "IsLeftKeyPressed", body.left)
        state.variables.set(anyType, JR.str(prefix) + "IsRightKeyPressed", body.right)
        body.previousJump = body.jump
        body.left = false
        body.right = false
        body.jump = false
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/IdentityHashMap" for IdentityHashMap
import "../../../../java/lang/Double" for Double

class GDHedgehogMotion_Body is JObject {
  javaClassName { "org.allbinary.game.canvas.GDHedgehogMotion_Body" }

  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }
  vx { _vx }
  vx=(value) { _vx = value }
  vy { _vy }
  vy=(value) { _vy = value }
  grounded { _grounded }
  grounded=(value) { _grounded = value }
  placed { _placed }
  placed=(value) { _placed = value }
  left { _left }
  left=(value) { _left = value }
  right { _right }
  right=(value) { _right = value }
  jump { _jump }
  jump=(value) { _jump = value }
  previousJump { _previousJump }
  previousJump=(value) { _previousJump = value }

  initZeroes_GDHedgehogMotion_Body() {
    _x = 0.0
    _y = 0.0
    _vx = 0.0
    _vy = 0.0
    _grounded = false
    _placed = false
    _left = false
    _right = false
    _jump = false
    _previousJump = false
  }
  initFields_GDHedgehogMotion_Body() {
            
            
            
            
            
            
            
            
            
            
  }
        
        construct new(layer) {
    initZeroes_GDHedgehogMotion_Body()
        super()
        initFields_GDHedgehogMotion_Body()
            _x = layer.getXP()
            _y = layer.getYP()
        }
}

class GDHedgehogMotion_Profile is JObject {
  javaClassName { "org.allbinary.game.canvas.GDHedgehogMotion_Profile" }

  edges { _edges }
  edges=(value) { _edges = value }

  initZeroes_GDHedgehogMotion_Profile() {
    _edges = null
  }
  initFields_GDHedgehogMotion_Profile() {
            _edges = ArrayList.new()
  }
        
        construct new(encoded) {
    initZeroes_GDHedgehogMotion_Profile()
        super()
        initFields_GDHedgehogMotion_Profile()
            var index = 0
            while ((index < JR.length(encoded))) {
                var edge = List.filled(4, 0)
                if (true) {
                    var i = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i < edge.count))) break
                    var end = JR.indexOf(encoded, ",".bytes[0], index)
                    edge[i] = JR.parseInt(JR.substring(encoded, index, end), 10)
                    index = JR.i32(end + 1)
                    }
                }
                _edges.add(edge)
            }
        }
        

        support(x, bottom, above, below) {
            var nearest = Double.POSITIVE_INFINITY
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < _edges.size()))) break
                var edge = _edges.get(i)
                if (((x < edge[0]) || (x >= edge[2]))) {
                    continue
                }
                var y = (edge[1] + ((((x - edge[0])) * (JR.i32(edge[3] - edge[1]))) / (JR.i32(edge[2] - edge[0]))))
                if ((((bottom - above) <= y) && (y <= (bottom + below)))) {
                    nearest = JR.dmin(nearest, y)
                }
                }
            }
            return nearest
        }
}

