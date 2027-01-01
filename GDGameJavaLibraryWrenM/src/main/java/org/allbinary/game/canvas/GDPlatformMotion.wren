// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
class GDPlatformMotion is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPlatformMotion" }

    static WHOLE_OBJECT {
    if (__WHOLE_OBJECT_set == null) {
      __WHOLE_OBJECT_set = true
      __WHOLE_OBJECT = List.filled(0, 0)
    }
    return __WHOLE_OBJECT
  }
  static WHOLE_OBJECT=(value) {
    __WHOLE_OBJECT_set = true
    __WHOLE_OBJECT = value
  }
  bodies { _bodies }
  bodies=(value) { _bodies = value }
  bounds { _bounds }
  bounds=(value) { _bounds = value }
  surfaces { _surfaces }
  surfaces=(value) { _surfaces = value }
  ladders { _ladders }
  ladders=(value) { _ladders = value }

  initZeroes_GDPlatformMotion() {
    _bodies = null
    _bounds = null
    _surfaces = null
    _ladders = null
  }
  initFields_GDPlatformMotion() {
        _bodies = WeakHashMap.new()
        _bounds = IdentityHashMap.new()
        _surfaces = ArrayList.new()
        _ladders = ArrayList.new()
  }

  construct new() {
    initZeroes_GDPlatformMotion()
    super()
    initFields_GDPlatformMotion()
  }
    

    body(layer) {
        if (!_bodies.containsKey(layer)) {
            _bodies.put(layer, GDPlatformMotion_Body.new())
        }
        return _bodies.get(layer)
    }
    

    reset() {
        _surfaces.clear()
        _ladders.clear()
        _bodies.clear()
        _bounds.clear()
    }
    

    beginFrame() {
        _surfaces.clear()
        _ladders.clear()
    }
    

    addLadders(platforms) {
        _ladders.add(platforms)
    }
    

    addLadders(platforms, rectangles) {
        this.addLadders(platforms)
        _bounds.put(platforms, rectangles)
    }
    

    addJumpThroughTiles(platforms, rectangles) {
        this.addSurfaces(platforms, rectangles)
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < platforms.size()))) break
            this.jumpThrough(platforms.get(i), true)
            }
        }
    }
    

    onLadder(layer) {
        return this.body(layer).climbing
    }
    

    nearLadder(layer) {
        var mid = JR.i32(layer.getXP() + JR.idiv(layer.gdObject.width, 2))
        for (list in JR.iterable(_ladders)) {
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < list.size()))) break
                var ladder = list.get(i)
                if (ladder.isDestroyed()) {
                    continue
                }
                if (_bounds.containsKey(list)) {
                    var rectangles = _bounds.get(list)
                    if (true) {
                        var r = 0
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                r = JR.i32(r + 4)
                            }
                            jfirst = false
                            if (!((r < rectangles.count))) break
                        var left = JR.i32(ladder.getXP() + rectangles[r])
                        var top = JR.i32(ladder.getYP() + rectangles[JR.i32(r + 1)])
                        if (((((mid >= left) && (mid < JR.i32(left + rectangles[JR.i32(r + 2)]))) && (layer.getY2() > top)) && (layer.getYP() < JR.i32(top + rectangles[JR.i32(r + 3)])))) {
                            return true
                        }
                        }
                    }
                    continue
                }
                if (((((mid >= ladder.getXP()) && (mid < ladder.getX2())) && (layer.getY2() > ladder.getYP())) && (layer.getYP() < ladder.getY2()))) {
                    return true
                }
                }
            }
        }
        return false
    }
    

    addSurfaces(platforms) {
        _surfaces.add(platforms)
    }
    

    contains(target, x, y) {
        for (list in JR.iterable(_bounds.keySet())) {
            if (!list.contains(target)) {
                continue
            }
            var rectangles = _bounds.get(list)
            if (true) {
                var r = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        r = JR.i32(r + 4)
                    }
                    jfirst = false
                    if (!((r < rectangles.count))) break
                var left = JR.i32(target.getXP() + rectangles[r])
                var top = JR.i32(target.getYP() + rectangles[JR.i32(r + 1)])
                if (((((x >= left) && (x < JR.i32(left + rectangles[JR.i32(r + 2)]))) && (y >= top)) && (y < JR.i32(top + rectangles[JR.i32(r + 3)])))) {
                    return true
                }
                }
            }
            return false
        }
        return ((((x >= target.getXP()) && (x < target.getX2())) && (y >= target.getYP())) && (y < target.getY2()))
    }
    

    addSurfaces(platforms, rectangles) {
        this.addSurfaces(platforms)
        _bounds.put(platforms, rectangles)
    }
    

    falling(layer) {
        return (this.body(layer).vy > 0)
    }
    

    grounded(layer) {
        return this.body(layer).grounded
    }
    

    markFootOrigin(layer) {
        this.body(layer).footOrigin = true
    }
    

    canJump(layer) {
        var body = this.body(layer)
        return (!body.paused && ((body.canJump || (body.remainingMillis > 0))))
    }
    

    allowJump(layer) {
        this.body(layer).canJump = true
    }
    

    jumpSpeed(layer) {
        return this.body(layer).jumpSpeed
    }
    

    configureEvaluator(characters, gravity, maxFall, maxSpeed, sustain, height) {
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < characters.size()))) break
            var layer = characters.get(index)
            var body = this.body(layer)
            if (body.evaluator) {
                continue
            }
            body.evaluator = true
            body.gravity = gravity
            body.maxFall = maxFall
            body.maxSpeed = maxSpeed
            this.setJumpSustain(layer, sustain)
            this.jumpHeight(layer, height)
            }
        }
    }
    

    gravity(layer) {
        return this.body(layer).gravity
    }
    

    maxFall(layer) {
        return this.body(layer).maxFall
    }
    

    sustain(layer) {
        return this.body(layer).sustainDuration
    }
    

    gravity(layer, value) {
        var body = this.body(layer)
        body.gravity = JR.dmax(0, value)
        body.customGravity = true
    }
    

    maxFall(layer, value) {
        var body = this.body(layer)
        body.maxFall = JR.dmax(0, value)
        body.customMaxFall = true
    }
    

    sustain(layer, value) {
        var body = this.body(layer)
        body.sustainDuration = JR.dmax(0, value)
        body.customSustain = true
    }
    

    jumpHeight(layer, height) {
        var body = this.body(layer)
        this.jumpSpeed(layer, GDPlatformerTrajectory.speedForHeight(height, body.sustainDuration, body.gravity, body.maxFall))
    }
    

    drawJump(layer, painter) {
        var body = this.body(layer)
        var frequency = 30
        var samples = JR.imul(3, frequency)
        var x = List.filled(samples, 0)
        var held = List.filled(samples, 0)
        var released = List.filled(samples, 0)
        var speed = this.maximumSpeed(layer)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < samples))) break
            var time = (index / frequency)
            x[index] = JR.i32(JR.round((speed * time)))
            held[index] = JR.i32(JR.round(GDPlatformerTrajectory.jumpY(time, body.sustainDuration, body.jumpSpeed, body.gravity, body.maxFall)))
            released[index] = JR.i32(JR.round(GDPlatformerTrajectory.jumpY(time, 0, body.jumpSpeed, body.gravity, body.maxFall)))
            }
        }
        painter.drawBand(x, held, released)
    }
    

    evaluateJump(layer, property, value, sustain) {
        var body = this.body(layer)
        var speed = body.jumpSpeed
        if (JR.objectEquals(property, "JumpY")) {
            return GDPlatformerTrajectory.jumpY(value, sustain, speed, body.gravity, body.maxFall)
        }
        if ((JR.objectEquals(property, "JumpPeakTime") || JR.objectEquals(property, "JumpPeakY"))) {
            var peak = GDPlatformerTrajectory.peakTime(sustain, speed, body.gravity, body.maxFall)
            return (JR.objectEquals(property, "JumpPeakTime") ? peak : GDPlatformerTrajectory.jumpY(peak, sustain, speed, body.gravity, body.maxFall))
        }
        return GDPlatformerTrajectory.crossingTime(value, JR.objectEquals(property, "JumpDownTime"), sustain, speed, body.gravity, body.maxFall)
    }
    

    jumpSpeed(layer, value) {
        var body = this.body(layer)
        body.jumpSpeed = JR.dmax(0, value)
        body.customJumpSpeed = true
    }
    

    coyoteTime(layer, seconds) {
        var body = this.body(layer)
        if (body.initialStep) {
            body.canJump = false
        }
        body.graceMillis = (0).max(JR.round((seconds * 1000)))
    }
    

    canCoyoteJump(layer) {
        return (this.body(layer).remainingMillis > 0)
    }
    

    jumping(layer) {
        return (!this.onLadder(layer) && (this.body(layer).vy < 0))
    }
    

    hasBodies() {
        return !_bodies.isEmpty()
    }
    

    usesLayerBounds(layer) {
        return (_bodies.containsKey(layer) && (this.body(layer).maxSpeed > 0))
    }
    

    horizontalSpeed(layer) {
        return this.body(layer).vx
    }
    

    moving(layer) {
        var body = this.body(layer)
        return (((body.vx != 0) || (body.vy != 0)) || (body.move != 0))
    }
    

    movingEvenALittle(layer) {
        var body = this.body(layer)
        return ((body.vx != 0) || (body.vy != 0))
    }
    

    setMaximumSpeed(layer, value) {
        this.body(layer).speedLimit = JR.dmax(0, value)
    }
    

    maximumSpeed(layer) {
        var body = this.body(layer)
        return ((body.speedLimit >= 0) ? body.speedLimit : body.maxSpeed)
    }
    

    ignoreControls(layer, ignore) {
        this.body(layer).ignoreControls = ignore
    }
    

    jumpThrough(layer, jumpThrough) {
        this.body(layer).jumpThrough = jumpThrough
    }
    

    active(layer, active) {
        this.body(layer).paused = !active
    }
    

    configureDive(layer, speed, gravity, limit) {
        var body = this.body(layer)
        body.diveSpeed = speed
        body.diveGravity = gravity
        body.diveLimit = limit
    }
    

    configureDash(layer, initial, acceleration, maximum, gravity, minimumTime, maximumTime) {
        var body = this.body(layer)
        body.dashInitial = initial
        body.dashAcceleration = acceleration
        body.dashMax = maximum
        body.dashGravity = gravity
        body.minDuration = minimumTime
        body.maxDuration = maximumTime
    }
    

    dash(layer) {
        this.body(layer).dashHeld = true
    }
    

    dive(layer) {
        var body = this.body(layer)
        if ((((!body.paused && !body.grounded) && !body.diving) && (body.vy != 0))) {
            body.requestDive = true
        }
    }
    

    setJumpSustain(layer, seconds) {
        var body = this.body(layer)
        if (!body.customSustain) {
            body.sustainDuration = JR.dmax(0, seconds)
        }
    }
    

    mapControls(layer, up, left, down, right, jump) {
        this.body(layer).controls = [up, left, down, right, jump]
    }
    

    remappedControls(layer, state, defaults) {
        var body = this.body(layer)
        if ((body.controls.count == 0)) {
            if (defaults) {
                this.defaultControls(layer, state)
            }
            return
        }
        if ((body.ignoreControls || body.paused)) {
            return
        }
        if (state.held(body.controls[0])) {
            this.control(layer, "Up")
        }
        if (state.held(body.controls[1])) {
            this.control(layer, "Left")
        }
        if (state.held(body.controls[2])) {
            this.control(layer, "Down")
        }
        if (state.held(body.controls[3])) {
            this.control(layer, "Right")
        }
        body.jumpHeld = state.held(body.controls[4])
        if (state.justPressed(body.controls[4])) {
            this.control(layer, "Jump")
        }
    }
    

    defaultControls(layer, state) {
        var body = this.body(layer)
        if ((body.ignoreControls || body.paused)) {
            return
        }
        if (!_ladders.isEmpty()) {
            if (state.held("Up")) {
                this.control(layer, "Up")
            }
            if (state.held("Down")) {
                this.control(layer, "Down")
            }
        }
        if (state.held("Left")) {
            this.control(layer, "Left")
        }
        if (state.held("Right")) {
            this.control(layer, "Right")
        }
        body.jumpHeld = ((state.held("Space") || state.held("Up")) || state.held("LShift"))
        if (((state.justPressed("Space") || state.justPressed("Up")) || state.justPressed("LShift"))) {
            this.control(layer, "Jump")
        }
    }
    

    touchControls(layer, state, mapper, sticks, buttons) {
        var body = this.body(layer)
        if ((body.paused || !state.enabled(layer, mapper))) {
            body.touchJumpHeld = false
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
                if (!((i < sticks.size()))) break
            var stick = sticks.get(i)
            if ((state.joystick(stick, false) <= 0.2)) {
                continue
            }
            var direction = state.joystick(stick, true)
            var angle = (direction).abs
            if ((angle < 67.5)) {
                this.control(layer, "Right")
            }
            if ((angle > 112.5)) {
                this.control(layer, "Left")
            }
            if (((!_ladders.isEmpty() && (angle > 22.5)) && (angle < 157.5))) {
                this.control(layer, ((direction < 0) ? "Up" : "Down"))
            }
            break
            }
        }
        var pressed = state.pressingAny(buttons)
        if ((pressed && !body.touchJumpHeld)) {
            this.control(layer, "Jump")
        }
        body.touchJumpHeld = pressed
        body.jumpHeld = JR.or(body.jumpHeld, pressed)
    }
    

    control(layer, command) {
        var body = this.body(layer)
        if (JR.equalsIgnoreCase("Jump", command)) {
            body.jump = true
            body.jumpHeld = true
        }
        if (JR.equalsIgnoreCase("Ladder", command)) {
            body.grabLadder = true
        }
        if (JR.equalsIgnoreCase("Up", command)) {
            body.climb = -1
        }
        if (JR.equalsIgnoreCase("Down", command)) {
            body.climb = 1
        }
        if (JR.equalsIgnoreCase("Right", command)) {
            body.move = JR.i32(body.move + 1)
        }
        if (JR.equalsIgnoreCase("Left", command)) {
            body.move = JR.i32(body.move - 1)
        }
    }
    

    step(layer, elapsed, gravity, maxFall, jump, maxSpeed, acceleration, deceleration) {
        if (((elapsed <= 0) || layer.isDestroyed())) {
            return
        }
        var body = this.body(layer)
        if (!body.customJumpSpeed) {
            body.jumpSpeed = jump
        }
        if (!body.customGravity) {
            body.gravity = gravity
        }
        if (!body.customMaxFall) {
            body.maxFall = maxFall
        }
        if (body.paused) {
            return
        }
        body.maxSpeed = maxSpeed
        var limit = this.maximumSpeed(layer)
        var seconds = ((elapsed).min(100) / 1000.0)
        if ((body.remainingMillis > 0)) {
            body.remainingMillis = (0).max((body.remainingMillis - elapsed))
        }
        var ladder = (((!_ladders.isEmpty() && (((body.climbing || body.grabLadder) || (body.climb != 0))))) && this.nearLadder(layer))
        body.climbing = (ladder && ((!body.jump || (body.climb != 0))))
        body.grabLadder = false
        if (body.climbing) {
            body.jump = false
            body.canJump = true
            body.sustainLeft = 0
        }
        var takingOff = (((body.canJump || (body.remainingMillis > 0))) && body.jump)
        if (takingOff) {
            body.remainingMillis = 0
            body.vy = -body.jumpSpeed
            if (body.evaluator) {
                body.flightTime = 0
                body.flightSpeed = body.jumpSpeed
                body.flightSustain = body.sustainDuration
            }
            body.sustainLeft = body.sustainDuration
            body.canJump = false
        }
        body.jump = false
        if ((!body.dashing && (body.move != 0))) {
            body.facing = ((body.move < 0) ? -1 : 1)
        }
        if (((body.dashHeld && body.dashReady) && (body.maxDuration > 0))) {
            body.dashReady = false
            body.dashing = true
            body.dashTime = 0
            body.vx = (body.facing * body.dashInitial)
            body.vy = 0
            body.remainderY = 0
        }
        if ((body.dashing && (((body.requestDive || (body.dashTime >= body.maxDuration)) || ((!body.dashHeld && (body.dashTime >= body.minDuration))))))) {
            body.dashing = false
        }
        if (((!body.dashHeld && body.grounded) && !body.dashing)) {
            body.dashReady = true
        }
        body.dashHeld = false
        if (body.dashing) {
            body.dashTime = (body.dashTime + seconds)
            body.vx = (body.facing * (body.dashMax).min(((body.vx).abs + (body.dashAcceleration * seconds))))
        } else if ((body.move != 0)) {
            body.vx = JR.dmax(-limit, JR.dmin(limit, (body.vx + (((body.move).sign * acceleration) * seconds))))
        } else {
            body.vx = ((body.vx).sign * (0).max(((body.vx).abs - (deceleration * seconds))))
        }
        body.move = 0
        if ((body.requestDive && (body.diveLimit > 0))) {
            body.diving = true
            body.remainingMillis = 0
            body.canJump = false
            body.vy = body.diveSpeed
            body.remainderY = 0
        }
        body.requestDive = false
        if ((!body.jumpHeld && body.evaluator)) {
            body.flightSustain = (body.flightTime).min(body.flightSustain)
        }
        if ((((!body.jumpHeld || (body.vy >= 0)) || body.dashing) || body.diving)) {
            body.sustainLeft = 0
        }
        body.jumpHeld = false
        var sustained = JR.dmin(seconds, body.sustainLeft)
        body.sustainLeft = (body.sustainLeft - sustained)
        body.remainderX = (body.remainderX + (body.vx * seconds))
        if (((((body.evaluator && (body.flightSpeed > 0)) && !body.diving) && !body.dashing) && !body.climbing)) {
            var before = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall)
            body.flightTime = (body.flightTime + seconds)
            var after = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall)
            body.vy = (((after - before)) / seconds)
            body.remainderY = (body.remainderY + (after - before))
        } else {
            body.flightSpeed = 0
            body.vy = (body.diving ? (body.diveLimit).min((body.vy + (body.diveGravity * seconds))) : (body.maxFall).min((body.vy + (((body.dashing ? body.dashGravity : body.gravity)) * ((seconds - sustained))))))
            if (body.climbing) {
                body.vy = (body.climb * limit)
            }
            body.remainderY = (body.remainderY + (body.vy * seconds))
        }
        body.climb = 0
        var dx = JR.toInt(body.remainderX)
        var dy = JR.toInt(body.remainderY)
        body.remainderX = (body.remainderX - dx)
        body.remainderY = (body.remainderY - dy)
        var x = JR.i32(layer.getXP() + dx)
        var y = JR.i32(layer.getYP() + dy)
        var height = JR.i32(layer.getY2() - layer.getYP())
        var wasGrounded = body.grounded
        body.grounded = false
        for (platforms in JR.iterable(_surfaces)) {
            var fixed = _bounds.getOrDefault(platforms, GDPlatformMotion.WHOLE_OBJECT)
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < platforms.size()))) break
                var platform = platforms.get(i)
                if (((platform == layer) || platform.isDestroyed())) {
                    continue
                }
                var field = (platform.field != GDMarchingField.EMPTY)
                var grid = (platform.grid != GDMutableGrid.EMPTY)
                var rectangles = (field ? platform.field.hitboxes() : (grid ? platform.grid.bounds : fixed))
                var whole = (rectangles.count == 0)
                if ((((field || grid)) && whole)) {
                    continue
                }
                if (true) {
                    var r = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            r = JR.i32(r + 4)
                        }
                        jfirst = false
                        if (!((r < (4).max(rectangles.count)))) break
                    var left = JR.i32(((field ? 0 : platform.getXP())) + ((whole ? 0 : rectangles[r])))
                    var right = (whole ? platform.getX2() : JR.i32(left + rectangles[JR.i32(r + 2)]))
                    if (((x >= right) || (JR.i32(layer.getX2() + dx) <= left))) {
                        continue
                    }
                    var top = JR.i32(((field ? 0 : platform.getYP())) + ((whole ? 0 : rectangles[JR.i32(r + 1)])))
                    var bottom = (whole ? platform.getY2() : JR.i32(top + rectangles[JR.i32(r + 3)]))
                    var footAtTop = ((body.initialStep && body.footOrigin) && (layer.getYP() == top))
                    var startsOnFloor = (((((body.initialStep || grid)) && !this.body(platform).jumpThrough) && ((footAtTop || (JR.i32(layer.getYP() + JR.idiv(height, 2)) <= top)))) && (layer.getY2() > top))
                    if ((((body.vy >= 0) && (((layer.getY2() <= top) || startsOnFloor))) && (JR.i32(y + height) >= top))) {
                        y = JR.i32(top - height)
                        body.flightSpeed = 0
                        body.grounded = true
                        body.diving = false
                        body.canJump = true
                        body.vy = 0
                        body.remainderY = 0
                    } else if ((((!this.body(platform).jumpThrough && (body.vy < 0)) && (layer.getYP() >= bottom)) && (y <= bottom))) {
                        y = bottom
                        body.flightSpeed = 0
                        body.vy = 0
                        body.remainderY = 0
                    }
                    }
                }
                }
            }
        }
        if (body.grounded) {
            body.remainingMillis = 0
        } else if (((wasGrounded && !takingOff) && (body.graceMillis >= 0))) {
            body.canJump = false
            body.remainingMillis = body.graceMillis
        }
        body.initialStep = false
        layer.setPosition(x, y, layer.getZP())
        layer.updateGDObject(elapsed)
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/IdentityHashMap" for IdentityHashMap
import "../../../../java/util/WeakHashMap" for WeakHashMap
import "../../../../org/allbinary/game/layer/GDMutableGrid" for GDMutableGrid
import "../../../../org/allbinary/game/layer/GDMarchingField" for GDMarchingField
import "./GDPlatformerTrajectory" for GDPlatformerTrajectory

class GDPlatformMotion_Body is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPlatformMotion_Body" }

  controls { _controls }
  controls=(value) { _controls = value }
  vx { _vx }
  vx=(value) { _vx = value }
  vy { _vy }
  vy=(value) { _vy = value }
  remainderX { _remainderX }
  remainderX=(value) { _remainderX = value }
  remainderY { _remainderY }
  remainderY=(value) { _remainderY = value }
  grounded { _grounded }
  grounded=(value) { _grounded = value }
  footOrigin { _footOrigin }
  footOrigin=(value) { _footOrigin = value }
  graceMillis { _graceMillis }
  graceMillis=(value) { _graceMillis = value }
  remainingMillis { _remainingMillis }
  remainingMillis=(value) { _remainingMillis = value }
  initialStep { _initialStep }
  initialStep=(value) { _initialStep = value }
  paused { _paused }
  paused=(value) { _paused = value }
  canJump { _canJump }
  canJump=(value) { _canJump = value }
  jump { _jump }
  jump=(value) { _jump = value }
  jumpHeld { _jumpHeld }
  jumpHeld=(value) { _jumpHeld = value }
  touchJumpHeld { _touchJumpHeld }
  touchJumpHeld=(value) { _touchJumpHeld = value }
  jumpSpeed { _jumpSpeed }
  jumpSpeed=(value) { _jumpSpeed = value }
  customJumpSpeed { _customJumpSpeed }
  customJumpSpeed=(value) { _customJumpSpeed = value }
  evaluator { _evaluator }
  evaluator=(value) { _evaluator = value }
  customSustain { _customSustain }
  customSustain=(value) { _customSustain = value }
  gravity { _gravity }
  gravity=(value) { _gravity = value }
  maxFall { _maxFall }
  maxFall=(value) { _maxFall = value }
  customGravity { _customGravity }
  customGravity=(value) { _customGravity = value }
  customMaxFall { _customMaxFall }
  customMaxFall=(value) { _customMaxFall = value }
  flightTime { _flightTime }
  flightTime=(value) { _flightTime = value }
  flightSpeed { _flightSpeed }
  flightSpeed=(value) { _flightSpeed = value }
  flightSustain { _flightSustain }
  flightSustain=(value) { _flightSustain = value }
  sustainLeft { _sustainLeft }
  sustainLeft=(value) { _sustainLeft = value }
  sustainDuration { _sustainDuration }
  sustainDuration=(value) { _sustainDuration = value }
  diving { _diving }
  diving=(value) { _diving = value }
  requestDive { _requestDive }
  requestDive=(value) { _requestDive = value }
  dashHeld { _dashHeld }
  dashHeld=(value) { _dashHeld = value }
  dashing { _dashing }
  dashing=(value) { _dashing = value }
  dashReady { _dashReady }
  dashReady=(value) { _dashReady = value }
  facing { _facing }
  facing=(value) { _facing = value }
  dashTime { _dashTime }
  dashTime=(value) { _dashTime = value }
  dashInitial { _dashInitial }
  dashInitial=(value) { _dashInitial = value }
  dashAcceleration { _dashAcceleration }
  dashAcceleration=(value) { _dashAcceleration = value }
  dashMax { _dashMax }
  dashMax=(value) { _dashMax = value }
  dashGravity { _dashGravity }
  dashGravity=(value) { _dashGravity = value }
  minDuration { _minDuration }
  minDuration=(value) { _minDuration = value }
  maxDuration { _maxDuration }
  maxDuration=(value) { _maxDuration = value }
  diveSpeed { _diveSpeed }
  diveSpeed=(value) { _diveSpeed = value }
  diveGravity { _diveGravity }
  diveGravity=(value) { _diveGravity = value }
  diveLimit { _diveLimit }
  diveLimit=(value) { _diveLimit = value }
  move { _move }
  move=(value) { _move = value }
  speedLimit { _speedLimit }
  speedLimit=(value) { _speedLimit = value }
  maxSpeed { _maxSpeed }
  maxSpeed=(value) { _maxSpeed = value }
  ignoreControls { _ignoreControls }
  ignoreControls=(value) { _ignoreControls = value }
  jumpThrough { _jumpThrough }
  jumpThrough=(value) { _jumpThrough = value }
  climbing { _climbing }
  climbing=(value) { _climbing = value }
  grabLadder { _grabLadder }
  grabLadder=(value) { _grabLadder = value }
  climb { _climb }
  climb=(value) { _climb = value }

  initZeroes_GDPlatformMotion_Body() {
    _controls = null
    _vx = 0.0
    _vy = 0.0
    _remainderX = 0.0
    _remainderY = 0.0
    _grounded = false
    _footOrigin = false
    _graceMillis = 0
    _remainingMillis = 0
    _initialStep = false
    _paused = false
    _canJump = false
    _jump = false
    _jumpHeld = false
    _touchJumpHeld = false
    _jumpSpeed = 0.0
    _customJumpSpeed = false
    _evaluator = false
    _customSustain = false
    _gravity = 0.0
    _maxFall = 0.0
    _customGravity = false
    _customMaxFall = false
    _flightTime = 0.0
    _flightSpeed = 0.0
    _flightSustain = 0.0
    _sustainLeft = 0.0
    _sustainDuration = 0.0
    _diving = false
    _requestDive = false
    _dashHeld = false
    _dashing = false
    _dashReady = false
    _facing = 0
    _dashTime = 0.0
    _dashInitial = 0.0
    _dashAcceleration = 0.0
    _dashMax = 0.0
    _dashGravity = 0.0
    _minDuration = 0.0
    _maxDuration = 0.0
    _diveSpeed = 0.0
    _diveGravity = 0.0
    _diveLimit = 0.0
    _move = 0
    _speedLimit = 0.0
    _maxSpeed = 0.0
    _ignoreControls = false
    _jumpThrough = false
    _climbing = false
    _grabLadder = false
    _climb = 0
  }
  initFields_GDPlatformMotion_Body() {
            _controls = List.filled(0, null)
            
            
            
            
            
            
            _graceMillis = -1
            
            _initialStep = true
            
            _canJump = true
            
            
            
            
            
            
            
            _gravity = 1000
            _maxFall = 700
            
            
            
            
            
            
            
            
            
            
            
            _dashReady = true
            _facing = 1
            
            
            
            
            
            
            
            
            
            
            
            _speedLimit = -1
            
            
            
            
            
            
  }

  construct new() {
    initZeroes_GDPlatformMotion_Body()
    super()
    initFields_GDPlatformMotion_Body()
  }
}

