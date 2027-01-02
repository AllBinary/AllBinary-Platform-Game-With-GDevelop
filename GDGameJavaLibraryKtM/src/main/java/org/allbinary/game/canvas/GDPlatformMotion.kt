
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.util.BasicArrayList
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layer.GDMarchingField
import org.allbinary.game.layer.GDMutableGrid
import org.allbinary.game.layer.GDPrimitiveDrawing
import java.util.IdentityHashMap
import java.util.WeakHashMap

open class GDPlatformMotion : java.lang.Object {
    companion object {
        private val WHOLE_OBJECT: IntArray = IntArray(0)

    }

    constructor() : super()

    open class Body : java.lang.Object {
        constructor() : super()

        internal var controls: Array<String?>? = arrayOfNulls<String>(0)

        @JvmField var vx: Double = 0.0

        @JvmField var vy: Double = 0.0

        @JvmField var remainderX: Double = 0.0

        @JvmField var remainderY: Double = 0.0

        @JvmField var grounded: Boolean = false

        @JvmField var footOrigin: Boolean = false

        @JvmField var graceMillis: Long = -1L

        @JvmField var remainingMillis: Long = 0L

        @JvmField var initialStep: Boolean = true

        @JvmField var paused: Boolean = false

        @JvmField var canJump: Boolean = true

        @JvmField var jump: Boolean = false

        @JvmField var jumpHeld: Boolean = false

        @JvmField var touchJumpHeld: Boolean = false

        @JvmField var jumpSpeed: Double = 0.0

        @JvmField var customJumpSpeed: Boolean = false

        @JvmField var evaluator: Boolean = false

        @JvmField var customSustain: Boolean = false

        @JvmField var gravity: Double = 1000.0

        @JvmField var maxFall: Double = 700.0

        @JvmField var customGravity: Boolean = false

        @JvmField var customMaxFall: Boolean = false

        @JvmField var flightTime: Double = 0.0

        @JvmField var flightSpeed: Double = 0.0

        @JvmField var flightSustain: Double = 0.0

        @JvmField var sustainLeft: Double = 0.0

        @JvmField var sustainDuration: Double = 0.0

        @JvmField var diving: Boolean = false

        @JvmField var requestDive: Boolean = false

        @JvmField var dashHeld: Boolean = false

        @JvmField var dashing: Boolean = false

        @JvmField var dashReady: Boolean = true

        @JvmField var facing: Int = 1

        @JvmField var dashTime: Double = 0.0

        @JvmField var dashInitial: Double = 0.0

        @JvmField var dashAcceleration: Double = 0.0

        @JvmField var dashMax: Double = 0.0

        @JvmField var dashGravity: Double = 0.0

        @JvmField var minDuration: Double = 0.0

        @JvmField var maxDuration: Double = 0.0

        @JvmField var diveSpeed: Double = 0.0

        @JvmField var diveGravity: Double = 0.0

        @JvmField var diveLimit: Double = 0.0

        @JvmField var move: Int = 0

        @JvmField var speedLimit: Double = -1.0

        @JvmField var maxSpeed: Double = 0.0

        @JvmField var ignoreControls: Boolean = false

        @JvmField var jumpThrough: Boolean = false

        @JvmField var climbing: Boolean = false

        @JvmField var grabLadder: Boolean = false

        @JvmField var climb: Int = 0

    }

    private val bodies: WeakHashMap<GDGameLayer?, GDPlatformMotion.Body?> = WeakHashMap<GDGameLayer?, GDPlatformMotion.Body?>()

    private val bounds: IdentityHashMap<BasicArrayList?, IntArray?> = IdentityHashMap<BasicArrayList?, IntArray?>()

    private val surfaces: ArrayList<BasicArrayList?> = ArrayList<BasicArrayList?>()

    private val ladders: ArrayList<BasicArrayList?> = ArrayList<BasicArrayList?>()

    private fun body(layer: GDGameLayer?): GDPlatformMotion.Body? {
        if (!this.bodies.containsKey(layer)) {
            this.bodies.put(layer, GDPlatformMotion.Body())
        }
        return this.bodies.get(layer)
    }

    open fun reset() {
        this.surfaces.clear()
        this.ladders.clear()
        this.bodies.clear()
        this.bounds.clear()
    }

    open fun beginFrame() {
        this.surfaces.clear()
        this.ladders.clear()
    }

    open fun addLadders(platforms: BasicArrayList?) {
        this.ladders.add(platforms)
    }

    open fun addLadders(platforms: BasicArrayList?, rectangles: IntArray?) {
        this.addLadders(platforms)
        this.bounds.put(platforms, rectangles)
    }

    open fun addJumpThroughTiles(platforms: BasicArrayList?, rectangles: IntArray?) {
        this.addSurfaces(platforms, rectangles)
        var i: Int = 0
        while (i < platforms!!.size()) {
            this.jumpThrough(platforms!!.get(i) as GDGameLayer, true)
            i++
        }
    }

    open fun onLadder(layer: GDGameLayer?): Boolean {
        return this.body(layer)!!.climbing
    }

    private fun nearLadder(layer: GDGameLayer?): Boolean {
        val mid: Int = layer!!.getXP() + layer!!.gdObject.width / 2
        for (list in this.ladders) {
            var i: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    i++
                }
                if (!(i < list!!.size())) {
                    break
                }
                val ladder: GDGameLayer = list!!.get(i) as GDGameLayer
                if (ladder.isDestroyed()) {
                    continue
                }
                if (this.bounds.containsKey(list)) {
                    val rectangles: IntArray? = this.bounds.get(list)
                    var r: Int = 0
                    while (r < rectangles!!.size) {
                        val left: Int = ladder.getXP() + rectangles!![r]
                        val top: Int = ladder.getYP() + rectangles!![r + 1]
                        if (mid >= left && mid < left + rectangles!![r + 2] && layer!!.getY2() > top && layer!!.getYP() < top + rectangles!![r + 3]) {
                            return true
                        }
                        r += 4
                    }
                    continue
                }
                if (mid >= ladder.getXP() && mid < ladder.getX2() && layer!!.getY2() > ladder.getYP() && layer!!.getYP() < ladder.getY2()) {
                    return true
                }
            }
        }
        return false
    }

    open fun addSurfaces(platforms: BasicArrayList?) {
        this.surfaces.add(platforms)
    }

    open fun contains(target: GDGameLayer?, x: Int, y: Int): Boolean {
        for (list in this.bounds.keys) {
            if (!list!!.contains(target!!)) {
                continue
            }
            val rectangles: IntArray? = this.bounds.get(list)
            var r: Int = 0
            while (r < rectangles!!.size) {
                val left: Int = target!!.getXP() + rectangles!![r]
                val top: Int = target!!.getYP() + rectangles!![r + 1]
                if (x >= left && x < left + rectangles!![r + 2] && y >= top && y < top + rectangles!![r + 3]) {
                    return true
                }
                r += 4
            }
            return false
        }
        return x >= target!!.getXP() && x < target!!.getX2() && y >= target!!.getYP() && y < target!!.getY2()
    }

    open fun addSurfaces(platforms: BasicArrayList?, rectangles: IntArray?) {
        this.addSurfaces(platforms)
        this.bounds.put(platforms, rectangles)
    }

    open fun falling(layer: GDGameLayer?): Boolean {
        return this.body(layer)!!.vy > 0.0
    }

    open fun grounded(layer: GDGameLayer?): Boolean {
        return this.body(layer)!!.grounded
    }

    open fun markFootOrigin(layer: GDGameLayer?) {
        this.body(layer)!!.footOrigin = true
    }

    open fun canJump(layer: GDGameLayer?): Boolean {
        val body: GDPlatformMotion.Body? = this.body(layer)
        return !body!!.paused && (body!!.canJump || body!!.remainingMillis > 0L)
    }

    open fun allowJump(layer: GDGameLayer?) {
        this.body(layer)!!.canJump = true
    }

    open fun jumpSpeed(layer: GDGameLayer?): Double {
        return this.body(layer)!!.jumpSpeed
    }

    open fun configureEvaluator(characters: BasicArrayList?, gravity: Double, maxFall: Double, maxSpeed: Double, sustain: Double, height: Double) {
        var index: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                index++
            }
            if (!(index < characters!!.size())) {
                break
            }
            val layer: GDGameLayer = characters!!.get(index) as GDGameLayer
            val body: GDPlatformMotion.Body? = this.body(layer)
            if (body!!.evaluator) {
                continue
            }
            body!!.evaluator = true
            body!!.gravity = gravity
            body!!.maxFall = maxFall
            body!!.maxSpeed = maxSpeed
            this.setJumpSustain(layer, sustain)
            this.jumpHeight(layer, height)
        }
    }

    open fun gravity(layer: GDGameLayer?): Double {
        return this.body(layer)!!.gravity
    }

    open fun maxFall(layer: GDGameLayer?): Double {
        return this.body(layer)!!.maxFall
    }

    open fun sustain(layer: GDGameLayer?): Double {
        return this.body(layer)!!.sustainDuration
    }

    open fun gravity(layer: GDGameLayer?, value: Double) {
        val body: GDPlatformMotion.Body? = this.body(layer)
        body!!.gravity = Math.max(0.0, value)
        body!!.customGravity = true
    }

    open fun maxFall(layer: GDGameLayer?, value: Double) {
        val body: GDPlatformMotion.Body? = this.body(layer)
        body!!.maxFall = Math.max(0.0, value)
        body!!.customMaxFall = true
    }

    open fun sustain(layer: GDGameLayer?, value: Double) {
        val body: GDPlatformMotion.Body? = this.body(layer)
        body!!.sustainDuration = Math.max(0.0, value)
        body!!.customSustain = true
    }

    open fun jumpHeight(layer: GDGameLayer?, height: Double) {
        val body: GDPlatformMotion.Body? = this.body(layer)
        this.jumpSpeed(layer, GDPlatformerTrajectory.speedForHeight(height, body!!.sustainDuration, body!!.gravity, body!!.maxFall))
    }

    open fun drawJump(layer: GDGameLayer?, painter: GDPrimitiveDrawing?) {
        val body: GDPlatformMotion.Body? = this.body(layer)
        val frequency: Int = 30
        val samples: Int = 3 * frequency
        val x: IntArray = IntArray(samples)
        val held: IntArray = IntArray(samples)
        val released: IntArray = IntArray(samples)
        val speed: Double = this.maximumSpeed(layer)
        var index: Int = 0
        while (index < samples) {
            val time: Double = index.toDouble() / frequency.toDouble()
            x[index] = Math.round(speed * time).toInt()
            held[index] = Math.round(GDPlatformerTrajectory.jumpY(time, body!!.sustainDuration, body!!.jumpSpeed, body!!.gravity, body!!.maxFall)).toInt()
            released[index] = Math.round(GDPlatformerTrajectory.jumpY(time, 0.0, body!!.jumpSpeed, body!!.gravity, body!!.maxFall)).toInt()
            index++
        }
        painter!!.drawBand(x, held, released)
    }

    open fun evaluateJump(layer: GDGameLayer?, property: String?, value: Double, sustain: Double): Double {
        val body: GDPlatformMotion.Body? = this.body(layer)
        val speed: Double = body!!.jumpSpeed
        if (property!!.equals("JumpY")) {
            return GDPlatformerTrajectory.jumpY(value, sustain, speed, body!!.gravity, body!!.maxFall)
        }
        if (property!!.equals("JumpPeakTime") || property!!.equals("JumpPeakY")) {
            val peak: Double = GDPlatformerTrajectory.peakTime(sustain, speed, body!!.gravity, body!!.maxFall)
            return if (property!!.equals("JumpPeakTime")) peak else GDPlatformerTrajectory.jumpY(peak, sustain, speed, body!!.gravity, body!!.maxFall)
        }
        return GDPlatformerTrajectory.crossingTime(value, property!!.equals("JumpDownTime"), sustain, speed, body!!.gravity, body!!.maxFall)
    }

    open fun jumpSpeed(layer: GDGameLayer?, value: Double) {
        val body: GDPlatformMotion.Body? = this.body(layer)
        body!!.jumpSpeed = Math.max(0.0, value)
        body!!.customJumpSpeed = true
    }

    open fun coyoteTime(layer: GDGameLayer?, seconds: Double) {
        val body: GDPlatformMotion.Body? = this.body(layer)
        if (body!!.initialStep) {
            body!!.canJump = false
        }
        body!!.graceMillis = Math.max(0L, Math.round(seconds * 1000.0))
    }

    open fun canCoyoteJump(layer: GDGameLayer?): Boolean {
        return this.body(layer)!!.remainingMillis > 0L
    }

    open fun jumping(layer: GDGameLayer?): Boolean {
        return !this.onLadder(layer) && this.body(layer)!!.vy < 0.0
    }

    open fun hasBodies(): Boolean {
        return !this.bodies.isEmpty()
    }

    open fun usesLayerBounds(layer: GDGameLayer?): Boolean {
        return this.bodies.containsKey(layer) && this.body(layer)!!.maxSpeed > 0.0
    }

    open fun horizontalSpeed(layer: GDGameLayer?): Double {
        return this.body(layer)!!.vx
    }

    open fun moving(layer: GDGameLayer?): Boolean {
        val body: GDPlatformMotion.Body? = this.body(layer)
        return body!!.vx != 0.0 || body!!.vy != 0.0 || body!!.move != 0
    }

    open fun movingEvenALittle(layer: GDGameLayer?): Boolean {
        val body: GDPlatformMotion.Body? = this.body(layer)
        return body!!.vx != 0.0 || body!!.vy != 0.0
    }

    open fun setMaximumSpeed(layer: GDGameLayer?, value: Double) {
        this.body(layer)!!.speedLimit = Math.max(0.0, value)
    }

    open fun maximumSpeed(layer: GDGameLayer?): Double {
        val body: GDPlatformMotion.Body? = this.body(layer)
        return if (body!!.speedLimit >= 0.0) body!!.speedLimit else body!!.maxSpeed
    }

    open fun ignoreControls(layer: GDGameLayer?, ignore: Boolean) {
        this.body(layer)!!.ignoreControls = ignore
    }

    open fun jumpThrough(layer: GDGameLayer?, jumpThrough: Boolean) {
        this.body(layer)!!.jumpThrough = jumpThrough
    }

    open fun active(layer: GDGameLayer?, active: Boolean) {
        this.body(layer)!!.paused = !active
    }

    open fun configureDive(layer: GDGameLayer?, speed: Double, gravity: Double, limit: Double) {
        val body: GDPlatformMotion.Body? = this.body(layer)
        body!!.diveSpeed = speed
        body!!.diveGravity = gravity
        body!!.diveLimit = limit
    }

    open fun configureDash(layer: GDGameLayer?, initial: Double, acceleration: Double, maximum: Double, gravity: Double, minimumTime: Double, maximumTime: Double) {
        val body: GDPlatformMotion.Body? = this.body(layer)
        body!!.dashInitial = initial
        body!!.dashAcceleration = acceleration
        body!!.dashMax = maximum
        body!!.dashGravity = gravity
        body!!.minDuration = minimumTime
        body!!.maxDuration = maximumTime
    }

    open fun dash(layer: GDGameLayer?) {
        this.body(layer)!!.dashHeld = true
    }

    open fun dive(layer: GDGameLayer?) {
        val body: GDPlatformMotion.Body? = this.body(layer)
        if (!body!!.paused && !body!!.grounded && !body!!.diving && body!!.vy != 0.0) {
            body!!.requestDive = true
        }
    }

    open fun setJumpSustain(layer: GDGameLayer?, seconds: Double) {
        val body: GDPlatformMotion.Body? = this.body(layer)
        if (!body!!.customSustain) {
            body!!.sustainDuration = Math.max(0.0, seconds)
        }
    }

    open fun mapControls(layer: GDGameLayer?, up: String?, left: String?, down: String?, right: String?, jump: String?) {
        this.body(layer)!!.controls = arrayOf<String?>(up, left, down, right, jump)
    }

    open fun remappedControls(layer: GDGameLayer?, state: GDInstructionState?, defaults: Boolean) {
        val body: GDPlatformMotion.Body? = this.body(layer)
        if (body!!.controls!!.size == 0) {
            if (defaults) {
                this.defaultControls(layer, state)
            }
            return
        }
        if (body!!.ignoreControls || body!!.paused) {
            return
        }
        if (state!!.held(body!!.controls!![0])) {
            this.control(layer, "Up")
        }
        if (state!!.held(body!!.controls!![1])) {
            this.control(layer, "Left")
        }
        if (state!!.held(body!!.controls!![2])) {
            this.control(layer, "Down")
        }
        if (state!!.held(body!!.controls!![3])) {
            this.control(layer, "Right")
        }
        body!!.jumpHeld = state!!.held(body!!.controls!![4])
        if (state!!.justPressed(body!!.controls!![4])) {
            this.control(layer, "Jump")
        }
    }

    open fun defaultControls(layer: GDGameLayer?, state: GDInstructionState?) {
        val body: GDPlatformMotion.Body? = this.body(layer)
        if (body!!.ignoreControls || body!!.paused) {
            return
        }
        if (!this.ladders.isEmpty()) {
            if (state!!.held("Up")) {
                this.control(layer, "Up")
            }
            if (state!!.held("Down")) {
                this.control(layer, "Down")
            }
        }
        if (state!!.held("Left")) {
            this.control(layer, "Left")
        }
        if (state!!.held("Right")) {
            this.control(layer, "Right")
        }
        body!!.jumpHeld = state!!.held("Space") || state!!.held("Up") || state!!.held("LShift")
        if (state!!.justPressed("Space") || state!!.justPressed("Up") || state!!.justPressed("LShift")) {
            this.control(layer, "Jump")
        }
    }

    open fun touchControls(layer: GDGameLayer?, state: GDInstructionState?, mapper: String?, sticks: BasicArrayList?, buttons: BasicArrayList?) {
        val body: GDPlatformMotion.Body? = this.body(layer)
        if (body!!.paused || !state!!.enabled(layer, mapper)) {
            body!!.touchJumpHeld = false
            return
        }
        var i: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                i++
            }
            if (!(i < sticks!!.size())) {
                break
            }
            val stick: GDGameLayer = sticks!!.get(i) as GDGameLayer
            if (state!!.joystick(stick, false) <= 0.2) {
                continue
            }
            val direction: Double = state!!.joystick(stick, true)
            val angle: Double = Math.abs(direction)
            if (angle < 67.5) {
                this.control(layer, "Right")
            }
            if (angle > 112.5) {
                this.control(layer, "Left")
            }
            if (!this.ladders.isEmpty() && angle > 22.5 && angle < 157.5) {
                this.control(layer, (if (direction < 0.0) "Up" else "Down"))
            }
            break
        }
        val pressed: Boolean = state!!.pressingAny(buttons)
        if (pressed && !body!!.touchJumpHeld) {
            this.control(layer, "Jump")
        }
        body!!.touchJumpHeld = pressed
        body!!.jumpHeld = body!!.jumpHeld or pressed
    }

    open fun control(layer: GDGameLayer?, command: String?) {
        val body: GDPlatformMotion.Body? = this.body(layer)
        if ("Jump".equals(command, ignoreCase = true)) {
            body!!.jump = true
            body!!.jumpHeld = true
        }
        if ("Ladder".equals(command, ignoreCase = true)) {
            body!!.grabLadder = true
        }
        if ("Up".equals(command, ignoreCase = true)) {
            body!!.climb = -1
        }
        if ("Down".equals(command, ignoreCase = true)) {
            body!!.climb = 1
        }
        if ("Right".equals(command, ignoreCase = true)) {
            body!!.move++
        }
        if ("Left".equals(command, ignoreCase = true)) {
            body!!.move--
        }
    }

    open fun step(layer: GDGameLayer?, elapsed: Long, gravity: Double, maxFall: Double, jump: Double, maxSpeed: Double, acceleration: Double, deceleration: Double) {
        if (elapsed <= 0L || layer!!.isDestroyed()) {
            return
        }
        val body: GDPlatformMotion.Body? = this.body(layer)
        if (!body!!.customJumpSpeed) {
            body!!.jumpSpeed = jump
        }
        if (!body!!.customGravity) {
            body!!.gravity = gravity
        }
        if (!body!!.customMaxFall) {
            body!!.maxFall = maxFall
        }
        if (body!!.paused) {
            return
        }
        body!!.maxSpeed = maxSpeed
        val limit: Double = this.maximumSpeed(layer)
        val seconds: Double = Math.min(elapsed, 100L).toDouble() / 1000.0
        if (body!!.remainingMillis > 0L) {
            body!!.remainingMillis = Math.max(0L, body!!.remainingMillis - elapsed)
        }
        val ladder: Boolean = !this.ladders.isEmpty() && (body!!.climbing || body!!.grabLadder || body!!.climb != 0) && this.nearLadder(layer)
        body!!.climbing = ladder && (!body!!.jump || body!!.climb != 0)
        body!!.grabLadder = false
        if (body!!.climbing) {
            body!!.jump = false
            body!!.canJump = true
            body!!.sustainLeft = 0.0
        }
        val takingOff: Boolean = (body!!.canJump || body!!.remainingMillis > 0L) && body!!.jump
        if (takingOff) {
            body!!.remainingMillis = 0L
            body!!.vy = -body!!.jumpSpeed
            if (body!!.evaluator) {
                body!!.flightTime = 0.0
                body!!.flightSpeed = body!!.jumpSpeed
                body!!.flightSustain = body!!.sustainDuration
            }
            body!!.sustainLeft = body!!.sustainDuration
            body!!.canJump = false
        }
        body!!.jump = false
        if (!body!!.dashing && body!!.move != 0) {
            body!!.facing = if (body!!.move < 0) -1 else 1
        }
        if (body!!.dashHeld && body!!.dashReady && body!!.maxDuration > 0.0) {
            body!!.dashReady = false
            body!!.dashing = true
            body!!.dashTime = 0.0
            body!!.vx = body!!.facing.toDouble() * body!!.dashInitial
            body!!.vy = 0.0
            body!!.remainderY = 0.0
        }
        if (body!!.dashing && (body!!.requestDive || body!!.dashTime >= body!!.maxDuration || !body!!.dashHeld && body!!.dashTime >= body!!.minDuration)) {
            body!!.dashing = false
        }
        if (!body!!.dashHeld && body!!.grounded && !body!!.dashing) {
            body!!.dashReady = true
        }
        body!!.dashHeld = false
        if (body!!.dashing) {
            body!!.dashTime += seconds
            body!!.vx = body!!.facing.toDouble() * Math.min(body!!.dashMax, Math.abs(body!!.vx) + body!!.dashAcceleration * seconds)
        } else if (body!!.move != 0) {
            body!!.vx = Math.max(-limit, Math.min(limit, body!!.vx + Math.signum(body!!.move.toFloat()).toDouble() * acceleration * seconds))
        } else {
            body!!.vx = Math.signum(body!!.vx) * Math.max(0.0, Math.abs(body!!.vx) - deceleration * seconds)
        }
        body!!.move = 0
        if (body!!.requestDive && body!!.diveLimit > 0.0) {
            body!!.diving = true
            body!!.remainingMillis = 0L
            body!!.canJump = false
            body!!.vy = body!!.diveSpeed
            body!!.remainderY = 0.0
        }
        body!!.requestDive = false
        if (!body!!.jumpHeld && body!!.evaluator) {
            body!!.flightSustain = Math.min(body!!.flightTime, body!!.flightSustain)
        }
        if (!body!!.jumpHeld || body!!.vy >= 0.0 || body!!.dashing || body!!.diving) {
            body!!.sustainLeft = 0.0
        }
        body!!.jumpHeld = false
        val sustained: Double = Math.min(seconds, body!!.sustainLeft)
        body!!.sustainLeft -= sustained
        body!!.remainderX += body!!.vx * seconds
        if (body!!.evaluator && body!!.flightSpeed > 0.0 && !body!!.diving && !body!!.dashing && !body!!.climbing) {
            val before: Double = GDPlatformerTrajectory.jumpY(body!!.flightTime, body!!.flightSustain, body!!.flightSpeed, body!!.gravity, body!!.maxFall)
            body!!.flightTime += seconds
            val after: Double = GDPlatformerTrajectory.jumpY(body!!.flightTime, body!!.flightSustain, body!!.flightSpeed, body!!.gravity, body!!.maxFall)
            body!!.vy = (after - before) / seconds
            body!!.remainderY += after - before
        } else {
            body!!.flightSpeed = 0.0
            body!!.vy = if (body!!.diving) Math.min(body!!.diveLimit, body!!.vy + body!!.diveGravity * seconds) else Math.min(body!!.maxFall, body!!.vy + (if (body!!.dashing) body!!.dashGravity else body!!.gravity) * (seconds - sustained))
            if (body!!.climbing) {
                body!!.vy = body!!.climb.toDouble() * limit
            }
            body!!.remainderY += body!!.vy * seconds
        }
        body!!.climb = 0
        val dx: Int = body!!.remainderX.toInt()
        val dy: Int = body!!.remainderY.toInt()
        body!!.remainderX -= dx.toDouble()
        body!!.remainderY -= dy.toDouble()
        val x: Int = layer!!.getXP() + dx
        var y: Int = layer!!.getYP() + dy
        val height: Int = layer!!.getY2() - layer!!.getYP()
        val wasGrounded: Boolean = body!!.grounded
        body!!.grounded = false
        for (platforms in this.surfaces) {
            val fixed: IntArray? = this.bounds.getOrDefault(platforms, GDPlatformMotion.WHOLE_OBJECT)
            var i: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    i++
                }
                if (!(i < platforms!!.size())) {
                    break
                }
                val platform: GDGameLayer = platforms!!.get(i) as GDGameLayer
                if (platform === layer || platform.isDestroyed()) {
                    continue
                }
                val field: Boolean = platform.field !== GDMarchingField.EMPTY
                val grid: Boolean = platform.grid !== GDMutableGrid.EMPTY
                val rectangles: IntArray? = if (field) platform.field.hitboxes() else if (grid) platform.grid.bounds else fixed
                val whole: Boolean = rectangles!!.size == 0
                if ((field || grid) && whole) {
                    continue
                }
                var r: Int = 0
                var first_1 = true
                while (true) {
                    if (first_1) {
                        first_1 = false
                    } else {
                        r += 4
                    }
                    if (!(r < Math.max(4, rectangles!!.size))) {
                        break
                    }
                    val left: Int = (if (field) 0 else platform.getXP()) + (if (whole) 0 else rectangles!![r])
                    val right: Int = if (whole) platform.getX2() else left + rectangles!![r + 2]
                    if (x >= right || layer!!.getX2() + dx <= left) {
                        continue
                    }
                    val top: Int = (if (field) 0 else platform.getYP()) + (if (whole) 0 else rectangles!![r + 1])
                    val bottom: Int = if (whole) platform.getY2() else top + rectangles!![r + 3]
                    val footAtTop: Boolean = body!!.initialStep && body!!.footOrigin && layer!!.getYP() == top
                    val startsOnFloor: Boolean = (body!!.initialStep || grid) && !this.body(platform)!!.jumpThrough && (footAtTop || layer!!.getYP() + height / 2 <= top) && layer!!.getY2() > top
                    if (body!!.vy >= 0.0 && (layer!!.getY2() <= top || startsOnFloor) && y + height >= top) {
                        y = top - height
                        body!!.flightSpeed = 0.0
                        body!!.grounded = true
                        body!!.diving = false
                        body!!.canJump = true
                        body!!.vy = 0.0
                        body!!.remainderY = 0.0
                    } else if (!this.body(platform)!!.jumpThrough && body!!.vy < 0.0 && layer!!.getYP() >= bottom && y <= bottom) {
                        y = bottom
                        body!!.flightSpeed = 0.0
                        body!!.vy = 0.0
                        body!!.remainderY = 0.0
                    }
                }
            }
        }
        if (body!!.grounded) {
            body!!.remainingMillis = 0L
        } else if (wasGrounded && !takingOff && body!!.graceMillis >= 0L) {
            body!!.canJump = false
            body!!.remainingMillis = body!!.graceMillis
        }
        body!!.initialStep = false
        layer!!.setPosition(x, y, layer!!.getZP())
        layer!!.updateGDObject(elapsed)
    }

}


