// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Top-down controls integrated in seconds, retaining subpixel motion between frames. 
class GDTopDownMotion is JObject {
  javaClassName { "org.allbinary.game.canvas.GDTopDownMotion" }

  motions { _motions }
  motions=(value) { _motions = value }
  bounds { _bounds }
  bounds=(value) { _bounds = value }

  initZeroes_GDTopDownMotion() {
    _motions = null
    _bounds = null
  }
  initFields_GDTopDownMotion() {
        _motions = WeakHashMap.new()
        _bounds = HashMap.new()
  }

  construct new() {
    initZeroes_GDTopDownMotion()
    super()
    initFields_GDTopDownMotion()
  }
    

    reset() {
        _motions.clear()
        _bounds.clear()
    }
    

    grid(layer, cellSize, offsetX, offsetY) {
        var motion = this.motion(layer)
        motion.cellSize = cellSize
        motion.offsetX = offsetX
        motion.offsetY = offsetY
    }
    

    usesGrid(layer) {
        return (_motions.containsKey(layer) && (_motions.get(layer).cellSize > 0))
    }
    

    velocity(layer, horizontal) {
        var motion = this.motion(layer)
        return (horizontal ? motion.vx : motion.vy)
    }
    

    angle(layer) {
        return this.motion(layer).movementAngle
    }
    

    static stoppingCell(position, speed, deceleration, cellSize, offset) {
        var distance = ((deceleration > 0) ? ((speed * (speed).abs) / ((2 * deceleration))) : 0)
        var index = (((JR.i32(position - offset) + distance)) / cellSize)
        return JR.i32(offset + JR.imul(cellSize, JR.d2i((((speed < 0) ? (index).floor : (index).ceil)))))
    }
    

    static arrivalVelocity(distance, limit, deceleration, dt) {
        if ((dt <= 0)) {
            return 0
        }
        var speed = ((deceleration > 0) ? JR.dmin(limit, (((2 * deceleration) * JR.i32((distance).abs))).sqrt) : limit)
        return JR.copySign(JR.dmin(speed, (JR.i32((distance).abs) / dt)), distance)
    }
    

    animateDirection(layer, prefix, directions, offset) {
        var body = this.motion(layer)
        if (((directions < 1) || !this.moving(layer))) {
            return
        }
        var degrees = ((((body.vy).atan(body.vx)) * 180 / Num.pi) - offset)
        var heading = JR.floorMod(JR.i32(JR.round(((degrees * directions) / 360.0))), directions)
        var animation = layer.gdObject.getAnimation(JR.str(prefix) + JR.str(heading))
        if (layer.gdObject.setAnimation(animation)) {
            layer.resetAnimation()
        }
    }
    

    active(layer, state, behavior) {
        if (state.enabled(layer, behavior)) {
            return true
        }
        var body = this.motion(layer)
        body.controls = 0
        body.vx = 0
        body.vy = 0
        body.remainderX = 0
        body.remainderY = 0
        body.brakingX = false
        body.brakingY = false
        body.barriers.clear()
        return false
    }
    

    usePixelIsometry(layer) {
        this.motion(layer).pixelIsometric = true
    }
    

    needsBounds() {
        return _bounds.isEmpty()
    }
    

    registerBounds(name, animation, originX, originY, polygons) {
        var rectangles = ArrayList.new()
        for (points in JR.iterable(polygons)) {
            if ((points.count < 6)) {
                continue
            }
            var left = points[0]
            var right = left
            var top = points[1]
            var bottom = top
            if (true) {
                var i = 2
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 2)
                    }
                    jfirst = false
                    if (!((i < points.count))) break
                left = JR.dmin(left, points[i])
                right = JR.dmax(right, points[i])
                top = JR.dmin(top, points[JR.i32(i + 1)])
                bottom = JR.dmax(bottom, points[JR.i32(i + 1)])
                }
            }
            if (((right > left) && (bottom > top))) {
                rectangles.add([JR.d2i(((left - originX)).floor), JR.d2i(((top - originY)).floor), JR.d2i(((right - originX)).ceil), JR.d2i(((bottom - originY)).ceil)])
            }
        }
        _bounds.put(JR.str(JR.str(name) + "/") + JR.str(animation), rectangles.toArray(List.filled(0, null)))
    }
    

    motion(layer) {
        if (!_motions.containsKey(layer)) {
            _motions.put(layer, GDTopDownMotion_Motion.new())
        }
        return _motions.get(layer)
    }
    

    movingAround(layer, center, tolerance) {
        if (!this.moving(layer)) {
            return false
        }
        var body = this.motion(layer)
        var delta = ((((body.vy).atan(body.vx)) * 180 / Num.pi) - center)
        return ((JR.IEEEremainder(delta, 360.0)).abs <= tolerance)
    }
    

    moving(layer) {
        var body = _motions.get(layer)
        return ((body != null) && (((body.vx != 0) || (body.vy != 0))))
    }
    

    remappedControls(layer, state, behavior, up, left, down, right) {
        if (!state.enabled(layer, behavior)) {
            return
        }
        if ((!up.isEmpty && state.held(up))) {
            this.control(layer, "Up")
        }
        if ((!left.isEmpty && state.held(left))) {
            this.control(layer, "Left")
        }
        if ((!down.isEmpty && state.held(down))) {
            this.control(layer, "Down")
        }
        if ((!right.isEmpty && state.held(right))) {
            this.control(layer, "Right")
        }
    }
    

    control(layer, name) {
        var body = this.motion(layer)
        if (JR.equalsIgnoreCase("Left", name)) {
            body.controls = JR.or(body.controls, 1)
        }
        if (JR.equalsIgnoreCase("Right", name)) {
            body.controls = JR.or(body.controls, 2)
        }
        if (JR.equalsIgnoreCase("Up", name)) {
            body.controls = JR.or(body.controls, 4)
        }
        if (JR.equalsIgnoreCase("Down", name)) {
            body.controls = JR.or(body.controls, 8)
        }
    }
    

    useNavigationCollision(layer) {
        this.motion(layer).navigationCollision = true
    }
    

    separate(layer, obstacle) {
        var body = this.motion(layer)
        if (!body.barriers.contains(obstacle)) {
            body.barriers.add(obstacle)
        }
        this.pushOut(layer, obstacle, body)
    }
    

    pushOut(layer, obstacle, body) {
        var surfaces = obstacle.tileSurfaces
        if ((surfaces != GDGameLayer.NO_TILE_SURFACES)) {
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 4)
                    }
                    jfirst = false
                    if (!((i < surfaces.count))) break
                this.separateRectangle(layer, body, JR.i32(obstacle.getXP() + surfaces[i]), JR.i32(obstacle.getYP() + surfaces[JR.i32(i + 1)]), JR.i32(obstacle.getXP() + surfaces[JR.i32(i + 2)]), JR.i32(obstacle.getYP() + surfaces[JR.i32(i + 3)]))
                }
            }
            return
        }
        var key = JR.str(JR.str(obstacle.gdObject.name) + "/") + JR.str(obstacle.gdObject.animation)
        if (_bounds.containsKey(key)) {
            for (rectangle in JR.iterable(_bounds.get(key))) {
                this.separateRectangle(layer, body, JR.i32(obstacle.getXP() + rectangle[0]), JR.i32(obstacle.getYP() + rectangle[1]), JR.i32(obstacle.getXP() + rectangle[2]), JR.i32(obstacle.getYP() + rectangle[3]))
            }
        } else {
            this.separateRectangle(layer, body, obstacle.getXP(), obstacle.getYP(), JR.i32(obstacle.getXP() + obstacle.gdObject.width), JR.i32(obstacle.getYP() + obstacle.gdObject.height))
        }
    }
    

    separateRectangle(layer, body, minX, minY, maxX, maxY) {
        var x = layer.getXP()
        var y = layer.getYP()
        var key = JR.str(JR.str(layer.gdObject.name) + "/") + JR.str(layer.gdObject.animation)
        var shapes = _bounds.get(key)
        if ((shapes != null)) {
            for (shape in JR.iterable(shapes)) {
                this.resolveOverlap(layer, body, JR.i32(JR.i32(layer.getXP() + shape[2]) - minX), JR.i32(JR.i32(maxX - layer.getXP()) - shape[0]), JR.i32(JR.i32(layer.getYP() + shape[3]) - minY), JR.i32(JR.i32(maxY - layer.getYP()) - shape[1]))
            }
        } else {
            this.resolveOverlap(layer, body, JR.i32(JR.i32(x + layer.gdObject.width) - minX), JR.i32(maxX - x), JR.i32(JR.i32(y + layer.gdObject.height) - minY), JR.i32(maxY - y))
        }
    }
    

    resolveOverlap(layer, body, left, right, top, bottom) {
        var x = layer.getXP()
        var y = layer.getYP()
        if (((((left <= 0) || (right <= 0)) || (top <= 0)) || (bottom <= 0))) {
            return
        }
        if (((left).min(right) < (top).min(bottom))) {
            layer.setPosition(JR.i32(x + (((left < right) ? JR.i32(-left) : right))), y, layer.getZP())
            body.vx = 0
            body.remainderX = 0
        } else {
            layer.setPosition(x, JR.i32(y + (((top < bottom) ? JR.i32(-top) : bottom))), layer.getZP())
            body.vy = 0
            body.remainderY = 0
        }
        layer.updateGDObject(0)
    }
    

    ignoreDefaultControls(layer, ignore) {
        this.motion(layer).defaultControls = (ignore ? 0 : 1)
    }
    

    setting(layer, speed, initial) {
        var motion = this.motion(layer)
        var setting = (speed ? motion.speedSetting : motion.decelerationSetting)
        return ((setting < 0) ? initial : setting)
    }
    

    configure(layer, speed, value) {
        if (speed) {
            this.motion(layer).speedSetting = JR.dmax(0, value)
        } else {
            this.motion(layer).decelerationSetting = JR.dmax(0, value)
        }
    }
    

    step(layer, state, elapsed, initialControls, diagonals, defaultSpeed, acceleration, defaultDeceleration, rotate, turnRate, offset, movementOffset) {
        var body = this.motion(layer)
        var speed = ((body.speedSetting < 0) ? defaultSpeed : body.speedSetting)
        var defaults = ((body.defaultControls < 0) ? initialControls : (body.defaultControls == 1))
        var deceleration = ((body.decelerationSetting < 0) ? defaultDeceleration : body.decelerationSetting)
        var dt = ((0).max(elapsed) * 0.001)
        var keys = body.controls
        body.controls = 0
        var x = JR.i32((((((JR.and(keys, 2)) != 0) || (defaults && state.held("Right"))) ? 1 : 0)) - (((((JR.and(keys, 1)) != 0) || (defaults && state.held("Left"))) ? 1 : 0)))
        var y = ((!diagonals && (x != 0)) ? 0 : JR.i32((((((JR.and(keys, 8)) != 0) || (defaults && state.held("Down"))) ? 1 : 0)) - (((((JR.and(keys, 4)) != 0) || (defaults && state.held("Up"))) ? 1 : 0))))
        var grid = ((body.cellSize > 0) && (movementOffset == 0))
        var brakeX = ((grid && (x == 0)) && ((body.vx).abs > 0.00001))
        var brakeY = ((grid && (y == 0)) && ((body.vy).abs > 0.00001))
        if ((brakeX && !body.brakingX)) {
            body.targetX = GDTopDownMotion.stoppingCell(layer.getXP(), body.vx, deceleration, body.cellSize, body.offsetX)
        }
        if ((brakeY && !body.brakingY)) {
            body.targetY = GDTopDownMotion.stoppingCell(layer.getYP(), body.vy, deceleration, body.cellSize, body.offsetY)
        }
        body.brakingX = brakeX
        body.brakingY = brakeY
        var active = ((x != 0) || (y != 0))
        var heading = ((y).atan(x) + ((movementOffset) * Num.pi / 180))
        var goalX = (active ? (speed * (heading).cos) : 0)
        var goalY = (active ? (speed * (heading).sin) : 0)
        var difference = JR.hypot((goalX - body.vx), (goalY - body.vy))
        var limit = (dt * ((active ? acceleration : deceleration)))
        if ((difference <= limit)) {
            body.vx = goalX
            body.vy = goalY
        } else {
            body.vx = (body.vx + ((((goalX - body.vx)) * limit) / difference))
            body.vy = (body.vy + ((((goalY - body.vy)) * limit) / difference))
        }
        if (brakeX) {
            body.vx = GDTopDownMotion.arrivalVelocity((body.targetX - layer.getXP()), speed, deceleration, dt)
            if (!diagonals) {
                body.vy = 0
            }
        }
        if (brakeY) {
            body.vy = GDTopDownMotion.arrivalVelocity((body.targetY - layer.getYP()), speed, deceleration, dt)
            if (!diagonals) {
                body.vx = 0
            }
        }
        if (!this.moving(layer)) {
            body.barriers.clear()
            return
        }
        body.movementAngle = (((body.vy).atan(body.vx)) * 180 / Num.pi)
        if (body.pixelIsometric) {
            var projected = ((0.5).sqrt * dt)
            body.remainderX = (body.remainderX + (((body.vx - body.vy)) * projected))
            body.remainderY = (body.remainderY + ((((body.vx + body.vy)) * projected) * 0.5))
        } else {
            body.remainderX = (body.remainderX + (body.vx * dt))
            body.remainderY = (body.remainderY + (body.vy * dt))
        }
        var dx = JR.toInt(body.remainderX)
        var dy = JR.toInt(body.remainderY)
        body.remainderX = (body.remainderX - dx)
        body.remainderY = (body.remainderY - dy)
        if (rotate) {
            var diff = JR.IEEEremainder((((((body.vy).atan(body.vx)) * 180 / Num.pi) + offset) - layer.gdObject.Angle()), 360)
            body.remainderAngle = (body.remainderAngle + JR.dmax((-turnRate * dt), JR.dmin(diff, (turnRate * dt))))
            var change = JR.toInt(body.remainderAngle)
            body.remainderAngle = (body.remainderAngle - change)
            if ((change != 0)) {
                layer.gdObject.setAngle(JR.i16((JR.i32(JR.i32(layer.gdObject.Angle()) + change))), layer)
            }
        }
        if ((brakeX && (JR.i32(layer.getXP() + dx) == body.targetX))) {
            body.vx = 0
            body.remainderX = 0
        }
        if ((brakeY && (JR.i32(layer.getYP() + dy) == body.targetY))) {
            body.vy = 0
            body.remainderY = 0
        }
        var nextX = JR.i32(layer.getXP() + dx)
        var nextY = JR.i32(layer.getYP() + dy)
        if ((body.navigationCollision && !state.navigation.traversable(nextX, nextY))) {
            if (state.navigation.traversable(nextX, layer.getYP())) {
                nextY = layer.getYP()
            } else if (state.navigation.traversable(layer.getXP(), nextY)) {
                nextX = layer.getXP()
            } else {
                nextX = layer.getXP()
                nextY = layer.getYP()
            }
        }
        body.navigationCollision = false
        layer.setPosition(nextX, nextY, layer.getZP())
        layer.updateGDObject(elapsed)
        for (barrier in JR.iterable(body.barriers)) {
            if (!barrier.isDestroyed()) {
                this.pushOut(layer, barrier, body)
            }
        }
        body.barriers.clear()
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/HashMap" for HashMap
import "../../../../java/util/WeakHashMap" for WeakHashMap
import "../../../../org/allbinary/game/layer/GDGameLayer" for GDGameLayer

class GDTopDownMotion_Motion is JObject {
  javaClassName { "org.allbinary.game.canvas.GDTopDownMotion_Motion" }

  vx { _vx }
  vx=(value) { _vx = value }
  vy { _vy }
  vy=(value) { _vy = value }
  remainderX { _remainderX }
  remainderX=(value) { _remainderX = value }
  remainderY { _remainderY }
  remainderY=(value) { _remainderY = value }
  remainderAngle { _remainderAngle }
  remainderAngle=(value) { _remainderAngle = value }
  movementAngle { _movementAngle }
  movementAngle=(value) { _movementAngle = value }
  speedSetting { _speedSetting }
  speedSetting=(value) { _speedSetting = value }
  decelerationSetting { _decelerationSetting }
  decelerationSetting=(value) { _decelerationSetting = value }
  defaultControls { _defaultControls }
  defaultControls=(value) { _defaultControls = value }
  controls { _controls }
  controls=(value) { _controls = value }
  cellSize { _cellSize }
  cellSize=(value) { _cellSize = value }
  offsetX { _offsetX }
  offsetX=(value) { _offsetX = value }
  offsetY { _offsetY }
  offsetY=(value) { _offsetY = value }
  brakingX { _brakingX }
  brakingX=(value) { _brakingX = value }
  brakingY { _brakingY }
  brakingY=(value) { _brakingY = value }
  pixelIsometric { _pixelIsometric }
  pixelIsometric=(value) { _pixelIsometric = value }
  navigationCollision { _navigationCollision }
  navigationCollision=(value) { _navigationCollision = value }
  targetX { _targetX }
  targetX=(value) { _targetX = value }
  targetY { _targetY }
  targetY=(value) { _targetY = value }
  barriers { _barriers }
  barriers=(value) { _barriers = value }

  initZeroes_GDTopDownMotion_Motion() {
    _vx = 0.0
    _vy = 0.0
    _remainderX = 0.0
    _remainderY = 0.0
    _remainderAngle = 0.0
    _movementAngle = 0.0
    _speedSetting = 0.0
    _decelerationSetting = 0.0
    _defaultControls = 0
    _controls = 0
    _cellSize = 0
    _offsetX = 0
    _offsetY = 0
    _brakingX = false
    _brakingY = false
    _pixelIsometric = false
    _navigationCollision = false
    _targetX = 0
    _targetY = 0
    _barriers = null
  }
  initFields_GDTopDownMotion_Motion() {
            
            
            
            
            
            
            _speedSetting = -1
            _decelerationSetting = -1
            _defaultControls = -1
            
            
            
            
            
            
            
            
            
            
            _barriers = ArrayList.new()
  }

  construct new() {
    initZeroes_GDTopDownMotion_Motion()
    super()
    initFields_GDTopDownMotion_Motion()
  }
}

