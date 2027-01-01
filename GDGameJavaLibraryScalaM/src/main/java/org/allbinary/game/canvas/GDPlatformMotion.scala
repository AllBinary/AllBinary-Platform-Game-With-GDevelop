/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.java.util.IdentityHashMap
import _root_.java.util.WeakHashMap
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layer.GDMutableGrid
import _root_.org.allbinary.game.layer.GDPrimitiveDrawing
import _root_.org.allbinary.game.layer.GDMarchingField
import _root_.org.allbinary.util.BasicArrayList

/** Rectangular GDevelop platforms and per-instance motion in scene coordinates. */
final class GDPlatformMotion {
    import _root_.org.allbinary.game.canvas.GDPlatformMotion.{*}

    private val bodies : WeakHashMap[GDGameLayer, Body] = new WeakHashMap()

    private val bounds : IdentityHashMap[BasicArrayList, Array[Int]] = new IdentityHashMap()

    private val surfaces : ArrayList[BasicArrayList] = new ArrayList()

    private val ladders : ArrayList[BasicArrayList] = new ArrayList()

    private def body(layer : GDGameLayer) : Body = {
        if (!this.bodies.containsKey(layer)) {
            this.bodies.put(layer, new Body())
        }
        return this.bodies.get(layer)
    }

    def reset() : Unit = {
        this.surfaces.clear()
        this.ladders.clear()
        this.bodies.clear()
        this.bounds.clear()
    }

    def beginFrame() : Unit = {
        this.surfaces.clear()
        this.ladders.clear()
    }

    def addLadders(platforms : BasicArrayList) : Unit = {
        this.ladders.add(platforms)
    }

    def addLadders(platforms : BasicArrayList, rectangles : Array[Int]) : Unit = {
        this.addLadders(platforms)
        this.bounds.put(platforms, rectangles)
    }

    def addJumpThroughTiles(platforms : BasicArrayList, rectangles : Array[Int]) : Unit = {
        this.addSurfaces(platforms, rectangles)

        {
            var i : Int = 0
            while (i < platforms.size()) {
                this.jumpThrough(platforms.get(i).asInstanceOf[GDGameLayer], true)
                i += 1
            }
        }
    }

    def onLadder(layer : GDGameLayer) : Boolean = {
        return this.body(layer).climbing
    }

    private def nearLadder(layer : GDGameLayer) : Boolean = {
        val mid : Int = layer.getXP() + (layer.gdObject.width / 2)

        {
            val iterator_N88675 = this.ladders.iterator()
            while (iterator_N88675.hasNext()) {
                val list : BasicArrayList = iterator_N88675.next().asInstanceOf[BasicArrayList]

                {
                    var i : Int = 0
                    while (i < list.size()) {
                        scala.util.boundary { (continue_N88683 : scala.util.boundary.Label[Unit]) ?=>
                            val ladder : GDGameLayer = list.get(i).asInstanceOf[GDGameLayer]
                            if (ladder.isDestroyed()) {
                                scala.util.boundary.break()(using continue_N88683)
                            }
                            if (this.bounds.containsKey(list)) {
                                val rectangles : Array[Int] = this.bounds.get(list)

                                {
                                    var r : Int = 0
                                    while (r < rectangles.length) {
                                        val left : Int = ladder.getXP() + rectangles(r)
                                        val top : Int = ladder.getYP() + rectangles(r + 1)
                                        if ((((mid >= left) && (mid < (left + rectangles(r + 2)))) && (layer.getY2() > top)) && (layer.getYP() < (top + rectangles(r + 3)))) {
                                            return true
                                        }
                                        r += 4
                                    }
                                }
                                scala.util.boundary.break()(using continue_N88683)
                            }
                            if ((((mid >= ladder.getXP()) && (mid < ladder.getX2())) && (layer.getY2() > ladder.getYP())) && (layer.getYP() < ladder.getY2())) {
                                return true
                            }
                        }
                        i += 1
                    }
                }
            }
        }
        return false
    }

    def addSurfaces(platforms : BasicArrayList) : Unit = {
        this.surfaces.add(platforms)
    }

    def contains(target : GDGameLayer, x : Int, y : Int) : Boolean = {

        {
            val iterator_N89784 = this.bounds.keySet().iterator()
            while (iterator_N89784.hasNext()) {
                val list : BasicArrayList = iterator_N89784.next().asInstanceOf[BasicArrayList]
                scala.util.boundary { (continue_N89784 : scala.util.boundary.Label[Unit]) ?=>
                    if (!list.contains(target)) {
                        scala.util.boundary.break()(using continue_N89784)
                    }
                    val rectangles : Array[Int] = this.bounds.get(list)

                    {
                        var r : Int = 0
                        while (r < rectangles.length) {
                            val left : Int = target.getXP() + rectangles(r)
                            val top : Int = target.getYP() + rectangles(r + 1)
                            if ((((x >= left) && (x < (left + rectangles(r + 2)))) && (y >= top)) && (y < (top + rectangles(r + 3)))) {
                                return true
                            }
                            r += 4
                        }
                    }
                    return false
                }
            }
        }
        return (((x >= target.getXP()) && (x < target.getX2())) && (y >= target.getYP())) && (y < target.getY2())
    }

    def addSurfaces(platforms : BasicArrayList, rectangles : Array[Int]) : Unit = {
        this.addSurfaces(platforms)
        this.bounds.put(platforms, rectangles)
    }

    def falling(layer : GDGameLayer) : Boolean = {
        return this.body(layer).vy > 0
    }

    def grounded(layer : GDGameLayer) : Boolean = {
        return this.body(layer).grounded
    }

    def markFootOrigin(layer : GDGameLayer) : Unit = {
        this.body(layer).footOrigin = true
    }

    def canJump(layer : GDGameLayer) : Boolean = {
        val body : Body = this.body(layer)
        return !body.paused && (body.canJump || (body.remainingMillis > 0))
    }

    def allowJump(layer : GDGameLayer) : Unit = {
        this.body(layer).canJump = true
    }

    def jumpSpeed(layer : GDGameLayer) : Double = {
        return this.body(layer).jumpSpeed
    }

    def configureEvaluator(characters : BasicArrayList, gravity : Double, maxFall : Double, maxSpeed : Double, sustain : Double, height : Double) : Unit = {

        {
            var index : Int = 0
            while (index < characters.size()) {
                scala.util.boundary { (continue_N91366 : scala.util.boundary.Label[Unit]) ?=>
                    val layer : GDGameLayer = characters.get(index).asInstanceOf[GDGameLayer]
                    val body : Body = this.body(layer)
                    if (body.evaluator) {
                        scala.util.boundary.break()(using continue_N91366)
                    }
                    body.evaluator = true
                    body.gravity = gravity
                    body.maxFall = maxFall
                    body.maxSpeed = maxSpeed
                    this.setJumpSustain(layer, sustain)
                    this.jumpHeight(layer, height)
                }
                index += 1
            }
        }
    }

    def gravity(layer : GDGameLayer) : Double = {
        return this.body(layer).gravity
    }

    def maxFall(layer : GDGameLayer) : Double = {
        return this.body(layer).maxFall
    }

    def sustain(layer : GDGameLayer) : Double = {
        return this.body(layer).sustainDuration
    }

    def gravity(layer : GDGameLayer, value : Double) : Unit = {
        val body : Body = this.body(layer)
        body.gravity = Math.max(0, value)
        body.customGravity = true
    }

    def maxFall(layer : GDGameLayer, value : Double) : Unit = {
        val body : Body = this.body(layer)
        body.maxFall = Math.max(0, value)
        body.customMaxFall = true
    }

    def sustain(layer : GDGameLayer, value : Double) : Unit = {
        val body : Body = this.body(layer)
        body.sustainDuration = Math.max(0, value)
        body.customSustain = true
    }

    def jumpHeight(layer : GDGameLayer, height : Double) : Unit = {
        val body : Body = this.body(layer)
        this.jumpSpeed(layer, GDPlatformerTrajectory.speedForHeight(height, body.sustainDuration, body.gravity, body.maxFall))
    }

    def drawJump(layer : GDGameLayer, painter : GDPrimitiveDrawing) : Unit = {
        val body : Body = this.body(layer)
        // The extension samples three seconds of full and zero sustain at 30 Hz.
        val frequency : Int = 30
        val samples : Int = 3 * frequency
        val x : Array[Int] = new Array[Int](samples)
        val held : Array[Int] = new Array[Int](samples)
        val released : Array[Int] = new Array[Int](samples)
        val speed : Double = this.maximumSpeed(layer)

        {
            var index : Int = 0
            while (index < samples) {
                val time : Double = index.toDouble / frequency
                x(index) = Math.round(speed * time).toInt
                held(index) = Math.round(GDPlatformerTrajectory.jumpY(time, body.sustainDuration, body.jumpSpeed, body.gravity, body.maxFall)).toInt
                released(index) = Math.round(GDPlatformerTrajectory.jumpY(time, 0, body.jumpSpeed, body.gravity, body.maxFall)).toInt
                index += 1
            }
        }
        painter.drawBand(x, held, released)
    }

    def evaluateJump(layer : GDGameLayer, property : String, value : Double, sustain : Double) : Double = {
        val body : Body = this.body(layer)
        val speed : Double = body.jumpSpeed
        if (property.equals("JumpY")) {
            return GDPlatformerTrajectory.jumpY(value, sustain, speed, body.gravity, body.maxFall)
        }
        if (property.equals("JumpPeakTime") || property.equals("JumpPeakY")) {
            val peak : Double = GDPlatformerTrajectory.peakTime(sustain, speed, body.gravity, body.maxFall)
            return (if (property.equals("JumpPeakTime")) peak else GDPlatformerTrajectory.jumpY(peak, sustain, speed, body.gravity, body.maxFall))
        }
        return GDPlatformerTrajectory.crossingTime(value, property.equals("JumpDownTime"), sustain, speed, body.gravity, body.maxFall)
    }

    def jumpSpeed(layer : GDGameLayer, value : Double) : Unit = {
        val body : Body = this.body(layer)
        body.jumpSpeed = Math.max(0, value)
        body.customJumpSpeed = true
    }

    def coyoteTime(layer : GDGameLayer, seconds : Double) : Unit = {
        val body : Body = this.body(layer)
        if (body.initialStep) {
            body.canJump = false
        }
        body.graceMillis = Math.max(0L, Math.round(seconds * 1000))
    }

    def canCoyoteJump(layer : GDGameLayer) : Boolean = {
        return this.body(layer).remainingMillis > 0
    }

    def jumping(layer : GDGameLayer) : Boolean = {
        return !this.onLadder(layer) && (this.body(layer).vy < 0)
    }

    def hasBodies() : Boolean = {
        return !this.bodies.isEmpty()
    }

    // Platform movement integrates layer bounds from the upper left.
    def usesLayerBounds(layer : GDGameLayer) : Boolean = {
        return this.bodies.containsKey(layer) && (this.body(layer).maxSpeed > 0)
    }

    def horizontalSpeed(layer : GDGameLayer) : Double = {
        return this.body(layer).vx
    }

    def moving(layer : GDGameLayer) : Boolean = {
        val body : Body = this.body(layer)
        return ((body.vx != 0) || (body.vy != 0)) || (body.move != 0)
    }

    def movingEvenALittle(layer : GDGameLayer) : Boolean = {
        val body : Body = this.body(layer)
        return (body.vx != 0) || (body.vy != 0)
    }

    def setMaximumSpeed(layer : GDGameLayer, value : Double) : Unit = {
        this.body(layer).speedLimit = Math.max(0, value)
    }

    def maximumSpeed(layer : GDGameLayer) : Double = {
        val body : Body = this.body(layer)
        return (if (body.speedLimit >= 0) body.speedLimit else body.maxSpeed)
    }

    def ignoreControls(layer : GDGameLayer, ignore : Boolean) : Unit = {
        this.body(layer).ignoreControls = ignore
    }

    def jumpThrough(layer : GDGameLayer, jumpThrough : Boolean) : Unit = {
        this.body(layer).jumpThrough = jumpThrough
    }

    def active(layer : GDGameLayer, active : Boolean) : Unit = {
        this.body(layer).paused = !active
    }

    def configureDive(layer : GDGameLayer, speed : Double, gravity : Double, limit : Double) : Unit = {
        val body : Body = this.body(layer)
        body.diveSpeed = speed
        body.diveGravity = gravity
        body.diveLimit = limit
    }

    def configureDash(layer : GDGameLayer, initial : Double, acceleration : Double, maximum : Double, gravity : Double, minimumTime : Double, maximumTime : Double) : Unit = {
        val body : Body = this.body(layer)
        body.dashInitial = initial
        body.dashAcceleration = acceleration
        body.dashMax = maximum
        body.dashGravity = gravity
        body.minDuration = minimumTime
        body.maxDuration = maximumTime
    }

    def dash(layer : GDGameLayer) : Unit = {
        this.body(layer).dashHeld = true
    }

    def dive(layer : GDGameLayer) : Unit = {
        val body : Body = this.body(layer)
        if (((!body.paused && !body.grounded) && !body.diving) && (body.vy != 0)) {
            body.requestDive = true
        }
    }

    def setJumpSustain(layer : GDGameLayer, seconds : Double) : Unit = {
        val body : Body = this.body(layer)
        if (!body.customSustain) {
            body.sustainDuration = Math.max(0, seconds)
        }
    }

    def mapControls(layer : GDGameLayer, up : String, left : String, down : String, right : String, jump : String) : Unit = {
        this.body(layer).controls = Array[String](up, left, down, right, jump)
    }

    def remappedControls(layer : GDGameLayer, state : GDInstructionState, defaults : Boolean) : Unit = {
        val body : Body = this.body(layer)
        if (body.controls.length == 0) {
            if (defaults) {
                this.defaultControls(layer, state)
            }
            return
        }
        if (body.ignoreControls || body.paused) {
            return
        }
        if (state.held(body.controls(0))) {
            this.control(layer, "Up")
        }
        if (state.held(body.controls(1))) {
            this.control(layer, "Left")
        }
        if (state.held(body.controls(2))) {
            this.control(layer, "Down")
        }
        if (state.held(body.controls(3))) {
            this.control(layer, "Right")
        }
        body.jumpHeld = state.held(body.controls(4))
        if (state.justPressed(body.controls(4))) {
            this.control(layer, "Jump")
        }
    }

    def defaultControls(layer : GDGameLayer, state : GDInstructionState) : Unit = {
        val body : Body = this.body(layer)
        if (body.ignoreControls || body.paused) {
            return
        }
        if (!this.ladders.isEmpty()) {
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
        body.jumpHeld = (state.held("Space") || state.held("Up")) || state.held("LShift")
        if ((state.justPressed("Space") || state.justPressed("Up")) || state.justPressed("LShift")) {
            this.control(layer, "Jump")
        }
    }

    def touchControls(layer : GDGameLayer, state : GDInstructionState, mapper : String, sticks : BasicArrayList, buttons : BasicArrayList) : Unit = {
        val body : Body = this.body(layer)
        if (body.paused || !state.enabled(layer, mapper)) {
            body.touchJumpHeld = false
            return
        }

        {
            var i : Int = 0
            scala.util.boundary { (break_N99814 : scala.util.boundary.Label[Unit]) ?=>
                while (i < sticks.size()) {
                    scala.util.boundary { (continue_N99814 : scala.util.boundary.Label[Unit]) ?=>
                        val stick : GDGameLayer = sticks.get(i).asInstanceOf[GDGameLayer]
                        if (state.joystick(stick, false) <= 0.2) {
                            scala.util.boundary.break()(using continue_N99814)
                        }
                        val direction : Double = state.joystick(stick, true)
                        val angle : Double = Math.abs(direction)
                        if (angle < 67.5) {
                            this.control(layer, "Right")
                        }
                        if (angle > 112.5) {
                            this.control(layer, "Left")
                        }
                        if ((!this.ladders.isEmpty() && (angle > 22.5)) && (angle < 157.5)) {
                            this.control(layer, (if (direction < 0) "Up" else "Down"))
                        }
                        scala.util.boundary.break()(using break_N99814)
                    }
                    i += 1
                }
            }
        }
        val pressed : Boolean = state.pressingAny(buttons)
        if (pressed && !body.touchJumpHeld) {
            this.control(layer, "Jump")
        }
        body.touchJumpHeld = pressed
        body.jumpHeld |= pressed
    }

    def control(layer : GDGameLayer, command : String) : Unit = {
        val body : Body = this.body(layer)
        if ("Jump".equalsIgnoreCase(command)) {
            body.jump = true
            body.jumpHeld = true
        }
        if ("Ladder".equalsIgnoreCase(command)) {
            body.grabLadder = true
        }
        if ("Up".equalsIgnoreCase(command)) {
            body.climb = -1
        }
        if ("Down".equalsIgnoreCase(command)) {
            body.climb = 1
        }
        if ("Right".equalsIgnoreCase(command)) {
            body.move += 1
        }
        if ("Left".equalsIgnoreCase(command)) {
            body.move -= 1
        }
    }

    def step(layer : GDGameLayer, elapsed : Long, gravity : Double, maxFall : Double, jump : Double, maxSpeed : Double, acceleration : Double, deceleration : Double) : Unit = {
        if ((elapsed <= 0) || layer.isDestroyed()) {
            return
        }
        val body : Body = this.body(layer)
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
        val limit : Double = this.maximumSpeed(layer)
        // Ignore startup and resume stalls when integrating a single physics frame.
        val seconds : Double = Math.min(elapsed, 100L) / 1000.0
        if (body.remainingMillis > 0) {
            body.remainingMillis = Math.max(0L, body.remainingMillis - elapsed)
        }
        val ladder : Boolean = (!this.ladders.isEmpty() && ((body.climbing || body.grabLadder) || (body.climb != 0))) && this.nearLadder(layer)
        body.climbing = ladder && (!body.jump || (body.climb != 0))
        body.grabLadder = false
        if (body.climbing) {
            body.jump = false
            body.canJump = true
            body.sustainLeft = 0
        }
        val takingOff : Boolean = (body.canJump || (body.remainingMillis > 0)) && body.jump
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
        if (!body.dashing && (body.move != 0)) {
            body.facing = (if (body.move < 0) -1 else 1)
        }
        if ((body.dashHeld && body.dashReady) && (body.maxDuration > 0)) {
            body.dashReady = false
            body.dashing = true
            body.dashTime = 0
            body.vx = body.facing * body.dashInitial
            body.vy = 0
            body.remainderY = 0
        }
        if (body.dashing && ((body.requestDive || (body.dashTime >= body.maxDuration)) || (!body.dashHeld && (body.dashTime >= body.minDuration)))) {
            body.dashing = false
        }
        if ((!body.dashHeld && body.grounded) && !body.dashing) {
            body.dashReady = true
        }
        body.dashHeld = false
        if (body.dashing) {
            body.dashTime += seconds
            body.vx = body.facing * Math.min(body.dashMax, Math.abs(body.vx) + (body.dashAcceleration * seconds))
        } else if (body.move != 0) {
            body.vx = Math.max(-limit, Math.min(limit, body.vx + ((Math.signum(body.move) * acceleration) * seconds)))
        } else {
            body.vx = Math.signum(body.vx) * Math.max(0, Math.abs(body.vx) - (deceleration * seconds))
        }
        body.move = 0
        if (body.requestDive && (body.diveLimit > 0)) {
            body.diving = true
            body.remainingMillis = 0
            body.canJump = false
            body.vy = body.diveSpeed
            body.remainderY = 0
        }
        body.requestDive = false
        if (!body.jumpHeld && body.evaluator) {
            body.flightSustain = Math.min(body.flightTime, body.flightSustain)
        }
        if (((!body.jumpHeld || (body.vy >= 0)) || body.dashing) || body.diving) {
            body.sustainLeft = 0
        }
        body.jumpHeld = false
        val sustained : Double = Math.min(seconds, body.sustainLeft)
        body.sustainLeft -= sustained
        body.remainderX += body.vx * seconds
        if ((((body.evaluator && (body.flightSpeed > 0)) && !body.diving) && !body.dashing) && !body.climbing) {
            val before : Double = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall)
            body.flightTime += seconds
            val after : Double = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall)
            body.vy = (after - before) / seconds
            body.remainderY += after - before
        } else {
            body.flightSpeed = 0
            body.vy = (if (body.diving) Math.min(body.diveLimit, body.vy + (body.diveGravity * seconds)) else Math.min(body.maxFall, body.vy + (((if (body.dashing) body.dashGravity else body.gravity)) * (seconds - sustained))))
            if (body.climbing) {
                body.vy = body.climb * limit
            }
            body.remainderY += body.vy * seconds
        }
        body.climb = 0
        val dx : Int = body.remainderX.toInt
        val dy : Int = body.remainderY.toInt
        body.remainderX -= dx
        body.remainderY -= dy
        val x : Int = layer.getXP() + dx
        var y : Int = layer.getYP() + dy
        val height : Int = layer.getY2() - layer.getYP()
        val wasGrounded : Boolean = body.grounded
        body.grounded = false

        {
            val iterator_N106174 = this.surfaces.iterator()
            while (iterator_N106174.hasNext()) {
                val platforms : BasicArrayList = iterator_N106174.next().asInstanceOf[BasicArrayList]
                val fixed : Array[Int] = this.bounds.getOrDefault(platforms, GDPlatformMotion.WHOLE_OBJECT)

                {
                    var i : Int = 0
                    while (i < platforms.size()) {
                        scala.util.boundary { (continue_N106263 : scala.util.boundary.Label[Unit]) ?=>
                            val platform : GDGameLayer = platforms.get(i).asInstanceOf[GDGameLayer]
                            if ((platform eq layer) || platform.isDestroyed()) {
                                scala.util.boundary.break()(using continue_N106263)
                            }
                            val field : Boolean = platform.field ne GDMarchingField.EMPTY
                            val grid : Boolean = platform.grid ne GDMutableGrid.EMPTY
                            val rectangles : Array[Int] = (if (field) platform.field.hitboxes() else (if (grid) platform.grid.bounds else fixed))
                            val whole : Boolean = rectangles.length == 0
                            if ((field || grid) && whole) {
                                scala.util.boundary.break()(using continue_N106263)
                            }

                            {
                                var r : Int = 0
                                while (r < Math.max(4, rectangles.length)) {
                                    scala.util.boundary { (continue_N106756 : scala.util.boundary.Label[Unit]) ?=>
                                        val left : Int = ((if (field) 0 else platform.getXP())) + ((if (whole) 0 else rectangles(r)))
                                        val right : Int = (if (whole) platform.getX2() else left + rectangles(r + 2))
                                        if ((x >= right) || ((layer.getX2() + dx) <= left)) {
                                            scala.util.boundary.break()(using continue_N106756)
                                        }
                                        val top : Int = ((if (field) 0 else platform.getYP())) + ((if (whole) 0 else rectangles(r + 1)))
                                        val bottom : Int = (if (whole) platform.getY2() else top + rectangles(r + 3))
                                        // The floor may be created under the character's feet after startup.
                                        val footAtTop : Boolean = (body.initialStep && body.footOrigin) && (layer.getYP() == top)
                                        val startsOnFloor : Boolean = (((body.initialStep || grid) && !this.body(platform).jumpThrough) && (footAtTop || ((layer.getYP() + (height / 2)) <= top))) && (layer.getY2() > top)
                                        if (((body.vy >= 0) && ((layer.getY2() <= top) || startsOnFloor)) && ((y + height) >= top)) {
                                            y = top - height
                                            body.flightSpeed = 0
                                            body.grounded = true
                                            body.diving = false
                                            body.canJump = true
                                            body.vy = 0
                                            body.remainderY = 0
                                        } else if (((!this.body(platform).jumpThrough && (body.vy < 0)) && (layer.getYP() >= bottom)) && (y <= bottom)) {
                                            y = bottom
                                            body.flightSpeed = 0
                                            body.vy = 0
                                            body.remainderY = 0
                                        }
                                    }
                                    r += 4
                                }
                            }
                        }
                        i += 1
                    }
                }
            }
        }
        if (body.grounded) {
            body.remainingMillis = 0
        } else if ((wasGrounded && !takingOff) && (body.graceMillis >= 0)) {
            body.canJump = false
            body.remainingMillis = body.graceMillis
        }
        body.initialStep = false
        layer.setPosition(x, y, layer.getZP())
        layer.updateGDObject(elapsed)
    }

}

object GDPlatformMotion {
    final class Body {

        private[GDPlatformMotion] var controls : Array[String] = new Array[String](0)

        var vx : Double = scala.compiletime.uninitialized

        var vy : Double = scala.compiletime.uninitialized

        var remainderX : Double = scala.compiletime.uninitialized

        var remainderY : Double = scala.compiletime.uninitialized

        var grounded : Boolean = scala.compiletime.uninitialized

        var footOrigin : Boolean = scala.compiletime.uninitialized

        var graceMillis : Long = -1

        var remainingMillis : Long = scala.compiletime.uninitialized

        var initialStep : Boolean = true

        var paused : Boolean = scala.compiletime.uninitialized

        var canJump : Boolean = true

        var jump : Boolean = scala.compiletime.uninitialized

        var jumpHeld : Boolean = scala.compiletime.uninitialized

        var touchJumpHeld : Boolean = scala.compiletime.uninitialized

        var jumpSpeed : Double = scala.compiletime.uninitialized

        var customJumpSpeed : Boolean = scala.compiletime.uninitialized

        var evaluator : Boolean = scala.compiletime.uninitialized

        var customSustain : Boolean = scala.compiletime.uninitialized

        var gravity : Double = 1000

        var maxFall : Double = 700

        var customGravity : Boolean = scala.compiletime.uninitialized

        var customMaxFall : Boolean = scala.compiletime.uninitialized

        var flightTime : Double = scala.compiletime.uninitialized

        var flightSpeed : Double = scala.compiletime.uninitialized

        var flightSustain : Double = scala.compiletime.uninitialized

        var sustainLeft : Double = scala.compiletime.uninitialized

        var sustainDuration : Double = scala.compiletime.uninitialized

        var diving : Boolean = scala.compiletime.uninitialized

        var requestDive : Boolean = scala.compiletime.uninitialized

        var dashHeld : Boolean = scala.compiletime.uninitialized

        var dashing : Boolean = scala.compiletime.uninitialized

        var dashReady : Boolean = true

        var facing : Int = 1

        var dashTime : Double = scala.compiletime.uninitialized

        var dashInitial : Double = scala.compiletime.uninitialized

        var dashAcceleration : Double = scala.compiletime.uninitialized

        var dashMax : Double = scala.compiletime.uninitialized

        var dashGravity : Double = scala.compiletime.uninitialized

        var minDuration : Double = scala.compiletime.uninitialized

        var maxDuration : Double = scala.compiletime.uninitialized

        var diveSpeed : Double = scala.compiletime.uninitialized

        var diveGravity : Double = scala.compiletime.uninitialized

        var diveLimit : Double = scala.compiletime.uninitialized

        var move : Int = scala.compiletime.uninitialized

        var speedLimit : Double = -1

        var maxSpeed : Double = scala.compiletime.uninitialized

        var ignoreControls : Boolean = scala.compiletime.uninitialized

        var jumpThrough : Boolean = scala.compiletime.uninitialized

        var climbing : Boolean = scala.compiletime.uninitialized

        var grabLadder : Boolean = scala.compiletime.uninitialized

        var climb : Int = scala.compiletime.uninitialized

    }

    private val WHOLE_OBJECT : Array[Int] = new Array[Int](0)

}


