// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
class GDEventForces is JObject {
  javaClassName { "org.allbinary.game.canvas.GDEventForces" }

  motions { _motions }
  motions=(value) { _motions = value }

  initZeroes_GDEventForces() {
    _motions = null
  }
  initFields_GDEventForces() {
        _motions = WeakHashMap.new()
  }

  construct new() {
    initZeroes_GDEventForces()
    super()
    initFields_GDEventForces()
  }
    

    setVelocity(layer, x, y) {
        var motion = GDEventForces_Motion.new()
        motion.vx = x
        motion.vy = y
        _motions.put(layer.gdObject, motion)
    }
    

    add(layer, degrees, speed) {
        if (!_motions.containsKey(layer.gdObject)) {
            _motions.put(layer.gdObject, GDEventForces_Motion.new())
        }
        var motion = _motions.get(layer.gdObject)
        motion.vx = (motion.vx + ((((degrees) * Num.pi / 180)).cos * speed))
        motion.vy = (motion.vy + ((((degrees) * Num.pi / 180)).sin * speed))
    }
    

    speed(layer) {
        if (!_motions.containsKey(layer.gdObject)) {
            return 0
        }
        var motion = _motions.get(layer.gdObject)
        return JR.hypot(motion.vx, motion.vy)
    }
    

    angle(layer) {
        if (!_motions.containsKey(layer.gdObject)) {
            return layer.gdObject.ForceAngle()
        }
        var motion = _motions.get(layer.gdObject)
        return (((360 + (((motion.vy).atan(motion.vx)) * 180 / Num.pi))) % 360)
    }
    

    reflectNormal(layer, nx, ny) {
        if (!_motions.containsKey(layer.gdObject)) {
            return
        }
        var motion = _motions.get(layer.gdObject)
        var dot = ((motion.vx * nx) + (motion.vy * ny))
        if ((dot >= 0)) {
            return
        }
        motion.vx = (motion.vx - ((2 * dot) * nx))
        motion.vy = (motion.vy - ((2 * dot) * ny))
        motion.xFraction = 0
        motion.yFraction = 0
    }
    

    reflect(layer, horizontal, sign) {
        if (!_motions.containsKey(layer.gdObject)) {
            return
        }
        var motion = _motions.get(layer.gdObject)
        if (horizontal) {
            motion.vx = (sign * (motion.vx).abs)
            motion.xFraction = 0
        } else {
            motion.vy = (sign * (motion.vy).abs)
            motion.yFraction = 0
        }
    }
    

    stop(layer) {
        _motions.remove(layer.gdObject)
        layer.StopForce()
    }
    

    impulse(layer, degrees, speed, elapsed) {
        if (((elapsed <= 0) || layer.isDestroyed())) {
            return
        }
        if (!_motions.containsKey(layer.gdObject)) {
            _motions.put(layer.gdObject, GDEventForces_Motion.new())
        }
        var motion = _motions.get(layer.gdObject)
        var distance = ((speed * elapsed) / 1000.0)
        this.advance(layer, motion, ((((degrees) * Num.pi / 180)).cos * distance), ((((degrees) * Num.pi / 180)).sin * distance), elapsed)
    }
    

    component(layer, horizontal, frame) {
        var motion = _motions.get(layer.gdObject)
        if ((motion == null)) {
            return 0
        }
        var base = (horizontal ? motion.vx : motion.vy)
        if ((motion.impulseFrame != frame)) {
            return base
        }
        return (base + ((horizontal ? motion.frameX : motion.frameY)))
    }
    

    impulseXY(layer, vx, vy, elapsed) {
        this.moveBy(layer, ((vx * elapsed) / 1000.0), ((vy * elapsed) / 1000.0), elapsed)
    }
    

    impulseXY(layer, vx, vy, elapsed, frame) {
        this.impulseXY(layer, vx, vy, elapsed)
        var motion = _motions.get(layer.gdObject)
        if ((motion.impulseFrame != frame)) {
            motion.frameX = 0
            motion.frameY = 0
            motion.impulseFrame = frame
        }
        motion.frameX = (motion.frameX + vx)
        motion.frameY = (motion.frameY + vy)
    }
    

    moveBy(layer, dx, dy, elapsed) {
        if (!_motions.containsKey(layer.gdObject)) {
            _motions.put(layer.gdObject, GDEventForces_Motion.new())
        }
        this.advance(layer, _motions.get(layer.gdObject), dx, dy, elapsed)
    }
    

    rotate(layer, degrees) {
        if (!_motions.containsKey(layer.gdObject)) {
            _motions.put(layer.gdObject, GDEventForces_Motion.new())
        }
        var motion = _motions.get(layer.gdObject)
        motion.angleFraction = (motion.angleFraction + degrees)
        var turn = JR.i32(JR.round(motion.angleFraction))
        motion.angleFraction = (motion.angleFraction - turn)
        if ((turn != 0)) {
            layer.gdObject.setAngle(JR.i16((JR.i32(JR.i32(layer.gdObject.Angle()) + turn))), layer)
        }
    }
    

    advance(layer, motion, x, y, elapsed) {
        motion.xFraction = (motion.xFraction + x)
        motion.yFraction = (motion.yFraction + y)
        var dx = JR.i32(JR.round(motion.xFraction))
        var dy = JR.i32(JR.round(motion.yFraction))
        motion.xFraction = (motion.xFraction - dx)
        motion.yFraction = (motion.yFraction - dy)
        layer.setPosition(JR.i32(layer.getXP() + dx), JR.i32(layer.getYP() + dy), layer.getZP())
        layer.updateGDObject(elapsed)
    }
    

    step(layers, elapsed) {
        if ((elapsed <= 0)) {
            return
        }
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < layers.size()))) break
            var layer = layers.get(i)
            if ((!_motions.containsKey(layer.gdObject) || layer.isDestroyed())) {
                continue
            }
            var motion = _motions.get(layer.gdObject)
            this.advance(layer, motion, ((motion.vx * elapsed) / 1000.0), ((motion.vy * elapsed) / 1000.0), elapsed)
            }
        }
    }
    

    reset() {
        _motions.clear()
    }
}

import "../../../../java/util/WeakHashMap" for WeakHashMap

class GDEventForces_Motion is JObject {
  javaClassName { "org.allbinary.game.canvas.GDEventForces_Motion" }

  vx { _vx }
  vx=(value) { _vx = value }
  vy { _vy }
  vy=(value) { _vy = value }
  xFraction { _xFraction }
  xFraction=(value) { _xFraction = value }
  yFraction { _yFraction }
  yFraction=(value) { _yFraction = value }
  angleFraction { _angleFraction }
  angleFraction=(value) { _angleFraction = value }
  impulseFrame { _impulseFrame }
  impulseFrame=(value) { _impulseFrame = value }
  frameX { _frameX }
  frameX=(value) { _frameX = value }
  frameY { _frameY }
  frameY=(value) { _frameY = value }

  initZeroes_GDEventForces_Motion() {
    _vx = 0.0
    _vy = 0.0
    _xFraction = 0.0
    _yFraction = 0.0
    _angleFraction = 0.0
    _impulseFrame = 0
    _frameX = 0.0
    _frameY = 0.0
  }
  initFields_GDEventForces_Motion() {
            
            
            
            
            
            _impulseFrame = -1
            
            
  }

  construct new() {
    initZeroes_GDEventForces_Motion()
    super()
    initFields_GDEventForces_Motion()
  }
}

