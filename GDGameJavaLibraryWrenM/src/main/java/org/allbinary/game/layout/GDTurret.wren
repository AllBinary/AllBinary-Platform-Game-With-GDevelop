// Generated Code Do Not Modify
// package org.allbinary.game.layout

import "../../../../allbinary_java" for JObject, JException, JR

// Per-instance aiming and post-event movement from the Turret behavior. 
class GDTurret is JObject {
  javaClassName { "org.allbinary.game.layout.GDTurret" }

  name { _name }
  name=(value) { _name = value }
  minimum { _minimum }
  minimum=(value) { _minimum = value }
  maximum { _maximum }
  maximum=(value) { _maximum = value }
  speedMax { _speedMax }
  speedMax=(value) { _speedMax = value }
  acceleration { _acceleration }
  acceleration=(value) { _acceleration = value }
  deceleration { _deceleration }
  deceleration=(value) { _deceleration = value }
  rotate { _rotate }
  rotate=(value) { _rotate = value }
  origin { _origin }
  origin=(value) { _origin = value }
  angle { _angle }
  angle=(value) { _angle = value }
  speed { _speed }
  speed=(value) { _speed = value }
  clockwise { _clockwise }
  clockwise=(value) { _clockwise = value }
  counterClockwise { _counterClockwise }
  counterClockwise=(value) { _counterClockwise = value }
  moved { _moved }
  moved=(value) { _moved = value }

  initZeroes_GDTurret() {
    _name = null
    _minimum = 0.0
    _maximum = 0.0
    _speedMax = 0.0
    _acceleration = 0.0
    _deceleration = 0.0
    _rotate = false
    _origin = 0.0
    _angle = 0.0
    _speed = 0.0
    _clockwise = false
    _counterClockwise = false
    _moved = false
  }
  initFields_GDTurret() {
        
        
        
        
        
        
        
        
        
        
        
        
        
  }
    
    construct new(name, minimum, maximum, speedMax, acceleration, deceleration, rotate) {
    initZeroes_GDTurret()
        super()
        initFields_GDTurret()
        _name = name
        _minimum = minimum
        _maximum = maximum
        _speedMax = speedMax
        _acceleration = acceleration
        _deceleration = deceleration
        _rotate = rotate
        _angle = this.limit((((minimum + maximum)) / 2))
        _origin = ((((minimum + maximum)) / 2) - 180)
    }
    

    static degrees(value) {
        return (value - (360 * ((value / 360)).floor))
    }
    

    limit(value) {
        if ((_minimum == _maximum)) {
            return GDTurret.degrees(value)
        }
        if ((_minimum < _maximum)) {
            return JR.dmax(_minimum, JR.dmin(_maximum, value))
        }
        return value
    }
    

    target(anyType, x, y) {
        var direction = ((((y - anyType.Y())).atan((x - anyType.X()))) * 180 / Num.pi)
        return (_origin + GDTurret.degrees((direction - _origin)))
    }
    

    angle() {
        return _angle
    }
    

    moving() {
        return _moved
    }
    

    moveClockwise() {
        _clockwise = true
    }
    

    moveCounterClockwise() {
        _counterClockwise = true
    }
    

    moveToward(anyType, x, y, margin) {
        var target = this.target(anyType, x, y)
        if ((_minimum < _maximum)) {
            if ((_angle > (target + margin))) {
                this.moveCounterClockwise()
            }
            if ((_angle < (target - margin))) {
                this.moveClockwise()
            }
        } else if ((_minimum == _maximum)) {
            if ((GDTurret.degrees(((180 + target) - _angle)) < (180 - margin))) {
                this.moveCounterClockwise()
            }
            if ((GDTurret.degrees(((180 + _angle) - target)) < (180 - margin))) {
                this.moveClockwise()
            }
        }
    }
    

    aimToward(layer, x, y) {
        this.aim(layer, this.target(layer.gdObject, x, y))
    }
    

    aim(layer, value) {
        _angle = this.limit(value)
        if (_rotate) {
            layer.gdObject.setAngle(JR.i16(JR.d2i(_angle)), layer)
        }
    }
    

    step(layer, elapsedMillis) {
        var seconds = (elapsedMillis / 1000.0)
        if ((_clockwise == _counterClockwise)) {
            if ((_speed > 0)) {
                _speed = JR.dmax(0, (_speed - (_deceleration * seconds)))
            } else if ((_speed < 0)) {
                _speed = JR.dmin(0, (_speed + (_deceleration * seconds)))
            }
        } else {
            _speed = (_speed + (((_clockwise ? _acceleration : -_acceleration)) * seconds))
            _speed = JR.dmax(-_speedMax, JR.dmin(_speedMax, _speed))
        }
        this.aim(layer, (_angle + (_speed * seconds)))
        _moved = (_speed != 0)
        _clockwise = false
        _counterClockwise = false
    }
}


