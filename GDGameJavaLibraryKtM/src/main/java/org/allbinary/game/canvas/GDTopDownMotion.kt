
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.game.layer.GDGameLayer
import java.util.HashMap
import java.util.WeakHashMap

open class GDTopDownMotion : java.lang.Object {
    companion object {
        private fun stoppingCell(position: Int, speed: Double, deceleration: Double, cellSize: Int, offset: Int): Int {
            val distance: Double = if (deceleration > 0.0) speed * Math.abs(speed) / (2.0 * deceleration) else 0.0
            val index: Double = ((position - offset).toDouble() + distance) / cellSize.toDouble()
            return offset + cellSize * (if (speed < 0.0) Math.floor(index) else Math.ceil(index)).toInt()
        }

        private fun arrivalVelocity(distance: Int, limit: Double, deceleration: Double, dt: Double): Double {
            if (dt <= 0.0) {
                return 0.0
            }
            val speed: Double = if (deceleration > 0.0) Math.min(limit, Math.sqrt(2.0 * deceleration * Math.abs(distance).toDouble())) else limit
            return Math.copySign(Math.min(speed, Math.abs(distance).toDouble() / dt), distance.toDouble())
        }

    }

    constructor() : super()

    open class Motion : java.lang.Object {
        constructor() : super()

        @JvmField var vx: Double = 0.0

        @JvmField var vy: Double = 0.0

        @JvmField var remainderX: Double = 0.0

        @JvmField var remainderY: Double = 0.0

        @JvmField var remainderAngle: Double = 0.0

        @JvmField var movementAngle: Double = 0.0

        @JvmField var speedSetting: Double = -1.0

        @JvmField var decelerationSetting: Double = -1.0

        @JvmField var defaultControls: Int = -1

        @JvmField var controls: Int = 0

        @JvmField var cellSize: Int = 0

        @JvmField var offsetX: Int = 0

        @JvmField var offsetY: Int = 0

        @JvmField var brakingX: Boolean = false

        @JvmField var brakingY: Boolean = false

        @JvmField var pixelIsometric: Boolean = false

        @JvmField var navigationCollision: Boolean = false

        @JvmField var targetX: Int = 0

        @JvmField var targetY: Int = 0

        @JvmField val barriers: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()

    }

    private val motions: WeakHashMap<GDGameLayer?, GDTopDownMotion.Motion?> = WeakHashMap<GDGameLayer?, GDTopDownMotion.Motion?>()

    private val bounds: HashMap<String?, Array<IntArray?>?> = HashMap<String?, Array<IntArray?>?>()

    open fun reset() {
        this.motions.clear()
        this.bounds.clear()
    }

    open fun grid(layer: GDGameLayer?, cellSize: Int, offsetX: Int, offsetY: Int) {
        val motion: GDTopDownMotion.Motion? = this.motion(layer)
        motion!!.cellSize = cellSize
        motion!!.offsetX = offsetX
        motion!!.offsetY = offsetY
    }

    open fun usesGrid(layer: GDGameLayer?): Boolean {
        return this.motions.containsKey(layer) && this.motions.get(layer)!!.cellSize > 0
    }

    open fun velocity(layer: GDGameLayer?, horizontal: Boolean): Double {
        val motion: GDTopDownMotion.Motion? = this.motion(layer)
        return if (horizontal) motion!!.vx else motion!!.vy
    }

    open fun angle(layer: GDGameLayer?): Double {
        return this.motion(layer)!!.movementAngle
    }

    open fun animateDirection(layer: GDGameLayer?, prefix: String?, directions: Int, offset: Double) {
        val body: GDTopDownMotion.Motion? = this.motion(layer)
        if (directions < 1 || !this.moving(layer)) {
            return
        }
        val degrees: Double = Math.toDegrees(Math.atan2(body!!.vy, body!!.vx)) - offset
        val heading: Int = Math.floorMod(Math.round(degrees * directions.toDouble() / 360.0).toInt(), directions)
        val animation: String = layer!!.gdObject.getAnimation(prefix + heading)
        if (layer!!.gdObject.setAnimation(animation)) {
            layer!!.resetAnimation()
        }
    }

    open fun active(layer: GDGameLayer?, state: GDInstructionState?, behavior: String?): Boolean {
        if (state!!.enabled(layer, behavior)) {
            return true
        }
        val body: GDTopDownMotion.Motion? = this.motion(layer)
        body!!.controls = 0
        body!!.vx = 0.0
        body!!.vy = 0.0
        body!!.remainderX = 0.0
        body!!.remainderY = 0.0
        body!!.brakingX = false
        body!!.brakingY = false
        body!!.barriers.clear()
        return false
    }

    open fun usePixelIsometry(layer: GDGameLayer?) {
        this.motion(layer)!!.pixelIsometric = true
    }

    open fun needsBounds(): Boolean {
        return this.bounds.isEmpty()
    }

    open fun registerBounds(name: String?, animation: Int, originX: Double, originY: Double, polygons: Array<DoubleArray?>?) {
        val rectangles: ArrayList<IntArray?> = ArrayList<IntArray?>()
        for (points in polygons!!) {
            if (points!!.size < 6) {
                continue
            }
            var left: Double = points!![0]
            var right: Double = left
            var top: Double = points!![1]
            var bottom: Double = top
            var i: Int = 2
            while (i < points!!.size) {
                left = Math.min(left, points!![i])
                right = Math.max(right, points!![i])
                top = Math.min(top, points!![i + 1])
                bottom = Math.max(bottom, points!![i + 1])
                i += 2
            }
            if (right > left && bottom > top) {
                rectangles.add(intArrayOf(Math.floor(left - originX).toInt(), Math.floor(top - originY).toInt(), Math.ceil(right - originX).toInt(), Math.ceil(bottom - originY).toInt()))
            }
        }
        this.bounds.put(name + "/" + animation, (rectangles as java.util.Collection<Any?>).toArray(arrayOfNulls<IntArray>(0)) as Array<IntArray?>)
    }

    private fun motion(layer: GDGameLayer?): GDTopDownMotion.Motion? {
        if (!this.motions.containsKey(layer)) {
            this.motions.put(layer, GDTopDownMotion.Motion())
        }
        return this.motions.get(layer)
    }

    open fun movingAround(layer: GDGameLayer?, center: Double, tolerance: Double): Boolean {
        if (!this.moving(layer)) {
            return false
        }
        val body: GDTopDownMotion.Motion? = this.motion(layer)
        val delta: Double = Math.toDegrees(Math.atan2(body!!.vy, body!!.vx)) - center
        return Math.abs(Math.IEEEremainder(delta, 360.0)) <= tolerance
    }

    open fun moving(layer: GDGameLayer?): Boolean {
        val body: GDTopDownMotion.Motion? = this.motions.get(layer)
        return body != null && (body!!.vx != 0.0 || body!!.vy != 0.0)
    }

    open fun remappedControls(layer: GDGameLayer?, state: GDInstructionState?, behavior: String?, up: String?, left: String?, down: String?, right: String?) {
        if (!state!!.enabled(layer, behavior)) {
            return
        }
        if (!up!!.isEmpty() && state!!.held(up)) {
            this.control(layer, "Up")
        }
        if (!left!!.isEmpty() && state!!.held(left)) {
            this.control(layer, "Left")
        }
        if (!down!!.isEmpty() && state!!.held(down)) {
            this.control(layer, "Down")
        }
        if (!right!!.isEmpty() && state!!.held(right)) {
            this.control(layer, "Right")
        }
    }

    open fun control(layer: GDGameLayer?, name: String?) {
        val body: GDTopDownMotion.Motion? = this.motion(layer)
        if ("Left".equals(name, ignoreCase = true)) {
            body!!.controls = body!!.controls or 1
        }
        if ("Right".equals(name, ignoreCase = true)) {
            body!!.controls = body!!.controls or 2
        }
        if ("Up".equals(name, ignoreCase = true)) {
            body!!.controls = body!!.controls or 4
        }
        if ("Down".equals(name, ignoreCase = true)) {
            body!!.controls = body!!.controls or 8
        }
    }

    open fun useNavigationCollision(layer: GDGameLayer?) {
        this.motion(layer)!!.navigationCollision = true
    }

    open fun separate(layer: GDGameLayer?, obstacle: GDGameLayer?) {
        val body: GDTopDownMotion.Motion? = this.motion(layer)
        if (!body!!.barriers.contains(obstacle)) {
            body!!.barriers.add(obstacle)
        }
        this.pushOut(layer, obstacle, body)
    }

    private fun pushOut(layer: GDGameLayer?, obstacle: GDGameLayer?, body: GDTopDownMotion.Motion?) {
        val surfaces: IntArray = obstacle!!.tileSurfaces
        if (surfaces !== GDGameLayer.NO_TILE_SURFACES) {
            var i: Int = 0
            while (i < surfaces.size) {
                this.separateRectangle(layer, body, obstacle!!.getXP() + surfaces[i], obstacle!!.getYP() + surfaces[i + 1], obstacle!!.getXP() + surfaces[i + 2], obstacle!!.getYP() + surfaces[i + 3])
                i += 4
            }
            return
        }
        val key: String = obstacle!!.gdObject.name + "/" + obstacle!!.gdObject.animation
        if (this.bounds.containsKey(key)) {
            for (rectangle in this.bounds.get(key)!!) {
                this.separateRectangle(layer, body, obstacle!!.getXP() + rectangle!![0], obstacle!!.getYP() + rectangle!![1], obstacle!!.getXP() + rectangle!![2], obstacle!!.getYP() + rectangle!![3])
            }
        } else {
            this.separateRectangle(layer, body, obstacle!!.getXP(), obstacle!!.getYP(), obstacle!!.getXP() + obstacle!!.gdObject.width, obstacle!!.getYP() + obstacle!!.gdObject.height)
        }
    }

    private fun separateRectangle(layer: GDGameLayer?, body: GDTopDownMotion.Motion?, minX: Int, minY: Int, maxX: Int, maxY: Int) {
        val x: Int = layer!!.getXP()
        val y: Int = layer!!.getYP()
        val key: String = layer!!.gdObject.name + "/" + layer!!.gdObject.animation
        val shapes: Array<IntArray?>? = this.bounds.get(key)
        if (shapes != null) {
            for (shape in shapes!!) {
                this.resolveOverlap(layer, body, layer!!.getXP() + shape!![2] - minX, maxX - layer!!.getXP() - shape!![0], layer!!.getYP() + shape!![3] - minY, maxY - layer!!.getYP() - shape!![1])
            }
        } else {
            this.resolveOverlap(layer, body, x + layer!!.gdObject.width - minX, maxX - x, y + layer!!.gdObject.height - minY, maxY - y)
        }
    }

    private fun resolveOverlap(layer: GDGameLayer?, body: GDTopDownMotion.Motion?, left: Int, right: Int, top: Int, bottom: Int) {
        val x: Int = layer!!.getXP()
        val y: Int = layer!!.getYP()
        if (left <= 0 || right <= 0 || top <= 0 || bottom <= 0) {
            return
        }
        if (Math.min(left, right) < Math.min(top, bottom)) {
            layer!!.setPosition(x + (if (left < right) -left else right), y, layer!!.getZP())
            body!!.vx = 0.0
            body!!.remainderX = 0.0
        } else {
            layer!!.setPosition(x, y + (if (top < bottom) -top else bottom), layer!!.getZP())
            body!!.vy = 0.0
            body!!.remainderY = 0.0
        }
        layer!!.updateGDObject(0L)
    }

    open fun ignoreDefaultControls(layer: GDGameLayer?, ignore: Boolean) {
        this.motion(layer)!!.defaultControls = if (ignore) 0 else 1
    }

    open fun setting(layer: GDGameLayer?, speed: Boolean, initial: Double): Double {
        val motion: GDTopDownMotion.Motion? = this.motion(layer)
        val setting: Double = if (speed) motion!!.speedSetting else motion!!.decelerationSetting
        return if (setting < 0.0) initial else setting
    }

    open fun configure(layer: GDGameLayer?, speed: Boolean, value: Double) {
        if (speed) {
            this.motion(layer)!!.speedSetting = Math.max(0.0, value)
        } else {
            this.motion(layer)!!.decelerationSetting = Math.max(0.0, value)
        }
    }

    open fun step(layer: GDGameLayer?, state: GDInstructionState?, elapsed: Long, initialControls: Boolean, diagonals: Boolean, defaultSpeed: Double, acceleration: Double, defaultDeceleration: Double, rotate: Boolean, turnRate: Double, offset: Double, movementOffset: Double) {
        val body: GDTopDownMotion.Motion? = this.motion(layer)
        val speed: Double = if (body!!.speedSetting < 0.0) defaultSpeed else body!!.speedSetting
        val defaults: Boolean = if (body!!.defaultControls < 0) initialControls else body!!.defaultControls == 1
        val deceleration: Double = if (body!!.decelerationSetting < 0.0) defaultDeceleration else body!!.decelerationSetting
        val dt: Double = Math.max(0L, elapsed).toDouble() * 0.001
        val keys: Int = body!!.controls
        body!!.controls = 0
        val x: Int = (if (keys and 2 != 0 || defaults && state!!.held("Right")) 1 else 0) - (if (keys and 1 != 0 || defaults && state!!.held("Left")) 1 else 0)
        val y: Int = if (!diagonals && x != 0) 0 else (if (keys and 8 != 0 || defaults && state!!.held("Down")) 1 else 0) - (if (keys and 4 != 0 || defaults && state!!.held("Up")) 1 else 0)
        val grid: Boolean = body!!.cellSize > 0 && movementOffset == 0.0
        val brakeX: Boolean = grid && x == 0 && Math.abs(body!!.vx) > 1.0E-5
        val brakeY: Boolean = grid && y == 0 && Math.abs(body!!.vy) > 1.0E-5
        if (brakeX && !body!!.brakingX) {
            body!!.targetX = GDTopDownMotion.stoppingCell(layer!!.getXP(), body!!.vx, deceleration, body!!.cellSize, body!!.offsetX)
        }
        if (brakeY && !body!!.brakingY) {
            body!!.targetY = GDTopDownMotion.stoppingCell(layer!!.getYP(), body!!.vy, deceleration, body!!.cellSize, body!!.offsetY)
        }
        body!!.brakingX = brakeX
        body!!.brakingY = brakeY
        val active: Boolean = x != 0 || y != 0
        val heading: Double = Math.atan2(y.toDouble(), x.toDouble()) + Math.toRadians(movementOffset)
        val goalX: Double = if (active) speed * Math.cos(heading) else 0.0
        val goalY: Double = if (active) speed * Math.sin(heading) else 0.0
        val difference: Double = Math.hypot(goalX - body!!.vx, goalY - body!!.vy)
        val limit: Double = dt * (if (active) acceleration else deceleration)
        if (difference <= limit) {
            body!!.vx = goalX
            body!!.vy = goalY
        } else {
            body!!.vx += (goalX - body!!.vx) * limit / difference
            body!!.vy += (goalY - body!!.vy) * limit / difference
        }
        if (brakeX) {
            body!!.vx = GDTopDownMotion.arrivalVelocity(body!!.targetX - layer!!.getXP(), speed, deceleration, dt)
            if (!diagonals) {
                body!!.vy = 0.0
            }
        }
        if (brakeY) {
            body!!.vy = GDTopDownMotion.arrivalVelocity(body!!.targetY - layer!!.getYP(), speed, deceleration, dt)
            if (!diagonals) {
                body!!.vx = 0.0
            }
        }
        if (!this.moving(layer)) {
            body!!.barriers.clear()
            return
        }
        body!!.movementAngle = Math.toDegrees(Math.atan2(body!!.vy, body!!.vx))
        if (body!!.pixelIsometric) {
            val projected: Double = Math.sqrt(0.5) * dt
            body!!.remainderX += (body!!.vx - body!!.vy) * projected
            body!!.remainderY += (body!!.vx + body!!.vy) * projected * 0.5
        } else {
            body!!.remainderX += body!!.vx * dt
            body!!.remainderY += body!!.vy * dt
        }
        val dx: Int = body!!.remainderX.toInt()
        val dy: Int = body!!.remainderY.toInt()
        body!!.remainderX -= dx.toDouble()
        body!!.remainderY -= dy.toDouble()
        if (rotate) {
            val diff: Double = Math.IEEEremainder(Math.toDegrees(Math.atan2(body!!.vy, body!!.vx)) + offset - layer!!.gdObject.Angle().toDouble(), 360.0)
            body!!.remainderAngle += Math.max(-turnRate * dt, Math.min(diff, turnRate * dt))
            val change: Int = body!!.remainderAngle.toInt()
            body!!.remainderAngle -= change.toDouble()
            if (change != 0) {
                layer!!.gdObject.setAngle((layer!!.gdObject.Angle().toInt() + change).toShort(), layer)
            }
        }
        if (brakeX && layer!!.getXP() + dx == body!!.targetX) {
            body!!.vx = 0.0
            body!!.remainderX = 0.0
        }
        if (brakeY && layer!!.getYP() + dy == body!!.targetY) {
            body!!.vy = 0.0
            body!!.remainderY = 0.0
        }
        var nextX: Int = layer!!.getXP() + dx
        var nextY: Int = layer!!.getYP() + dy
        if (body!!.navigationCollision && !state!!.navigation.traversable(nextX, nextY)) {
            if (state!!.navigation.traversable(nextX, layer!!.getYP())) {
                nextY = layer!!.getYP()
            } else if (state!!.navigation.traversable(layer!!.getXP(), nextY)) {
                nextX = layer!!.getXP()
            } else {
                nextX = layer!!.getXP()
                nextY = layer!!.getYP()
            }
        }
        body!!.navigationCollision = false
        layer!!.setPosition(nextX, nextY, layer!!.getZP())
        layer!!.updateGDObject(elapsed)
        for (barrier in body!!.barriers) {
            if (!barrier!!.isDestroyed()) {
                this.pushOut(layer, barrier, body)
            }
        }
        body!!.barriers.clear()
    }

}


