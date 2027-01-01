// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Integrates one flock per object collection. All steering uses the same pre-step positions. 
class GDFlock is JObject {
  javaClassName { "org.allbinary.game.canvas.GDFlock" }

  flock { _flock }
  flock=(value) { _flock = value }
  stepped { _stepped }
  stepped=(value) { _stepped = value }
  birds { _birds }
  birds=(value) { _birds = value }

  initZeroes_GDFlock() {
    _flock = null
    _stepped = null
    _birds = null
  }
  initFields_GDFlock() {
        _flock = WeakHashMap.new()
        _stepped = IdentityHashMap.new()
        _birds = List.filled(0, null)
  }

  construct new() {
    initZeroes_GDFlock()
    super()
    initFields_GDFlock()
  }
    

    bird(layer) {
        if (!_flock.containsKey(layer)) {
            var bird = GDFlock_Bird.new()
            bird.x = layer.getXP()
            bird.y = layer.getYP()
            _flock.put(layer, bird)
        }
        return _flock.get(layer)
    }
    

    set(layer, key, value) {
        var bird = this.bird(layer)
        bird.changed = JR.or(bird.changed, GDFlock.settingMask(key))
        GDFlock.apply(bird, key, value)
    }
    

    static settingMask(key) {
        var jswitch0 = key
        if (jswitch0 == "MaxSpeed") {
                return 1
        } else if (jswitch0 == "MaxAcceleration") {
                return 2
        } else if (jswitch0 == "AlignmentWeight") {
                return 4
        } else if (jswitch0 == "SeparationWeight") {
                return 8
        } else if (jswitch0 == "CohesionWeight") {
                return 16
        } else if (jswitch0 == "AlignmentRadius") {
                return 32
        } else if (jswitch0 == "SeparationRadius") {
                return 64
        } else if (jswitch0 == "CohesionRadius") {
                return 128
        } else {
                return 0
        }
    }
    

    needsConfiguration(layer) {
        return !this.bird(layer).configured
    }
    

    initial(layer, key, value) {
        var bird = this.bird(layer)
        if (((JR.and(bird.changed, GDFlock.settingMask(key))) == 0)) {
            GDFlock.apply(bird, key, value)
        }
    }
    

    static apply(bird, key, value) {
        var jswitch1 = key
        if (jswitch1 == "MaxSpeed") {
                bird.speed = JR.dmax(0, value)
                
        } else if (jswitch1 == "MaxAcceleration") {
                bird.acceleration = JR.dmax(0, value)
                
        } else if (jswitch1 == "AlignmentWeight") {
                bird.alignment = value
                
        } else if (jswitch1 == "SeparationWeight") {
                bird.separation = value
                
        } else if (jswitch1 == "CohesionWeight") {
                bird.cohesion = value
                
        } else if (jswitch1 == "AlignmentRadius") {
                bird.alignmentRadius = JR.dmax(0, value)
                
        } else if (jswitch1 == "SeparationRadius") {
                bird.separationRadius = JR.dmax(0, value)
                
        } else if (jswitch1 == "CohesionRadius") {
                bird.cohesionRadius = JR.dmax(0, value)
                
        }
    }
    

    seek(layer, target, weight) {
        this.seek(layer, target.gdObject.CenterX(), target.gdObject.CenterY(), weight)
    }
    

    seek(layer, x, y, weight) {
        this.bird(layer).point((x - layer.gdObject.CenterX()), (y - layer.gdObject.CenterY()), weight)
    }
    

    avoid(layer, x, y, radius, weight) {
        var bird = this.bird(layer)
        var speed = JR.hypot(bird.vx, bird.vy)
        if (((speed == 0) || (radius <= 0))) {
            return
        }
        var dx = (x - layer.gdObject.CenterX())
        var dy = (y - layer.gdObject.CenterY())
        var distance = ((((bird.vy * dx) - (bird.vx * dy))) / speed)
        if (((distance > 0) && (distance < radius))) {
            bird.point(-dy, dx, weight)
        } else if (((distance < 0) && (distance > -radius))) {
            bird.point(dy, -dx, weight)
        }
    }
    

    step(layers, frame, elapsed, rotate) {
        if ((_stepped.containsKey(layers) && (_stepped.get(layers) == frame))) {
            return
        }
        _stepped.put(layers, frame)
        var size = layers.size()
        if ((_birds.count < size)) {
            _birds = List.filled(size, null)
        }
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < size))) break
            var layer = layers.get(i)
            var bird = this.bird(layer)
            if ((layer.getXP() != JR.round(bird.x))) {
                bird.x = layer.getXP()
            }
            if ((layer.getYP() != JR.round(bird.y))) {
                bird.y = layer.getYP()
            }
            bird.rotate = rotate
            bird.configured = true
            _birds[i] = bird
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
                if (!((i < size))) break
            _birds[i].steer(_birds, size)
            }
        }
        var seconds = ((0).max(elapsed) * 0.001)
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < size))) break
            _birds[i].move(layers.get(i), seconds)
            }
        }
    }
    

    remove(layer) {
        _flock.remove(layer)
    }
    

    clear() {
        _flock.clear()
        _stepped.clear()
        _birds = List.filled(0, null)
    }
}

import "../../../../java/util/IdentityHashMap" for IdentityHashMap
import "../../../../java/util/WeakHashMap" for WeakHashMap

class GDFlock_Bird is JObject {
  javaClassName { "org.allbinary.game.canvas.GDFlock_Bird" }

  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }
  vx { _vx }
  vx=(value) { _vx = value }
  vy { _vy }
  vy=(value) { _vy = value }
  ax { _ax }
  ax=(value) { _ax = value }
  ay { _ay }
  ay=(value) { _ay = value }
  requestX { _requestX }
  requestX=(value) { _requestX = value }
  requestY { _requestY }
  requestY=(value) { _requestY = value }
  speed { _speed }
  speed=(value) { _speed = value }
  acceleration { _acceleration }
  acceleration=(value) { _acceleration = value }
  cohesion { _cohesion }
  cohesion=(value) { _cohesion = value }
  separation { _separation }
  separation=(value) { _separation = value }
  alignment { _alignment }
  alignment=(value) { _alignment = value }
  cohesionRadius { _cohesionRadius }
  cohesionRadius=(value) { _cohesionRadius = value }
  separationRadius { _separationRadius }
  separationRadius=(value) { _separationRadius = value }
  alignmentRadius { _alignmentRadius }
  alignmentRadius=(value) { _alignmentRadius = value }
  rotate { _rotate }
  rotate=(value) { _rotate = value }
  configured { _configured }
  configured=(value) { _configured = value }
  changed { _changed }
  changed=(value) { _changed = value }

  initZeroes_GDFlock_Bird() {
    _x = 0.0
    _y = 0.0
    _vx = 0.0
    _vy = 0.0
    _ax = 0.0
    _ay = 0.0
    _requestX = 0.0
    _requestY = 0.0
    _speed = 0.0
    _acceleration = 0.0
    _cohesion = 0.0
    _separation = 0.0
    _alignment = 0.0
    _cohesionRadius = 0.0
    _separationRadius = 0.0
    _alignmentRadius = 0.0
    _rotate = false
    _configured = false
    _changed = 0
  }
  initFields_GDFlock_Bird() {
            
            
            
            
            
            
            
            
            _speed = 360
            _acceleration = 360
            _cohesion = 1
            _separation = 10
            _alignment = 1
            _cohesionRadius = 64
            _separationRadius = 32
            _alignmentRadius = 48
            _rotate = true
            
            
  }

  construct new() {
    initZeroes_GDFlock_Bird()
    super()
    initFields_GDFlock_Bird()
  }
        

        point(dx, dy, weight) {
            var length = JR.hypot(dx, dy)
            if ((length > 0)) {
                _requestX = (_requestX + ((weight * dx) / length))
                _requestY = (_requestY + ((weight * dy) / length))
            }
        }
        

        steer(neighbors, size) {
            var separateX = 0
            var separateY = 0
            var alignX = 0
            var alignY = 0
            var gatherX = 0
            var gatherY = 0
            var close = (_separationRadius * _separationRadius)
            var parallel = (_alignmentRadius * _alignmentRadius)
            var gather = (_cohesionRadius * _cohesionRadius)
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < size))) break
                var other = neighbors[i]
                if ((other == this)) {
                    continue
                }
                var dx = (other.x - _x)
                var dy = (other.y - _y)
                var distance = ((dx * dx) + (dy * dy))
                if (((distance < close) && (distance > 0))) {
                    separateX = (separateX - (dx / distance))
                    separateY = (separateY - (dy / distance))
                }
                if ((distance < parallel)) {
                    alignX = (alignX + other.vx)
                    alignY = (alignY + other.vy)
                }
                if ((distance < gather)) {
                    gatherX = (gatherX + dx)
                    gatherY = (gatherY + dy)
                }
                }
            }
            this.point(separateX, separateY, _separation)
            this.point(alignX, alignY, _alignment)
            this.point(gatherX, gatherY, _cohesion)
            var desired = JR.hypot(_requestX, _requestY)
            var factor = ((desired > 0) ? (_speed / desired) : 0)
            _ax = ((_requestX * factor) - _vx)
            _ay = ((_requestY * factor) - _vy)
            var length = JR.hypot(_ax, _ay)
            if ((length > _acceleration)) {
                _ax = (_ax * (_acceleration / length))
                _ay = (_ay * (_acceleration / length))
            }
            _requestX = 0
            _requestY = 0
        }
        

        move(layer, seconds) {
            var oldX = _vx
            var oldY = _vy
            _vx = (_vx + (_ax * seconds))
            _vy = (_vy + (_ay * seconds))
            var length = JR.hypot(_vx, _vy)
            if ((length > _speed)) {
                _vx = (_vx * (_speed / length))
                _vy = (_vy * (_speed / length))
            }
            _x = (_x + ((((oldX + _vx)) * seconds) * 0.5))
            _y = (_y + ((((oldY + _vy)) * seconds) * 0.5))
            var anyType = layer.gdObject
            anyType.setX(JR.i32(JR.round(_x)))
            anyType.setY(JR.i32(JR.round(_y)))
            if ((_rotate && (length > 0))) {
                var heading = JR.i16(JR.toInt(JR.floorMod(JR.i32(JR.round((((_vy).atan(_vx)) * 180 / Num.pi))), 360)))
                if ((layer.worldImage.count > 0)) {
                    anyType.setAngle(heading)
                } else {
                    anyType.setAngle(heading, layer)
                }
            }
            layer.updatePosition()
        }
}

