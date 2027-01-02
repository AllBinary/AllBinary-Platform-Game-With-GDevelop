
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.util.BasicArrayList
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDObject
import java.util.WeakHashMap

open class GDEventForces : java.lang.Object {
    constructor() : super()

    open class Motion : java.lang.Object {
        constructor() : super()

        @JvmField var vx: Double = 0.0

        @JvmField var vy: Double = 0.0

        @JvmField var xFraction: Double = 0.0

        @JvmField var yFraction: Double = 0.0

        @JvmField var angleFraction: Double = 0.0

        @JvmField var impulseFrame: Long = -1L

        @JvmField var frameX: Double = 0.0

        @JvmField var frameY: Double = 0.0

    }

    private val motions: WeakHashMap<GDObject?, GDEventForces.Motion?> = WeakHashMap<GDObject?, GDEventForces.Motion?>()

    open fun setVelocity(layer: GDGameLayer?, x: Double, y: Double) {
        val motion: GDEventForces.Motion = GDEventForces.Motion()
        motion.vx = x
        motion.vy = y
        this.motions.put(layer!!.gdObject, motion)
    }

    open fun add(layer: GDGameLayer?, degrees: Double, speed: Double) {
        if (!this.motions.containsKey(layer!!.gdObject)) {
            this.motions.put(layer!!.gdObject, GDEventForces.Motion())
        }
        val motion: GDEventForces.Motion? = this.motions.get(layer!!.gdObject)
        motion!!.vx += Math.cos(Math.toRadians(degrees)) * speed
        motion!!.vy += Math.sin(Math.toRadians(degrees)) * speed
    }

    open fun speed(layer: GDGameLayer?): Double {
        if (!this.motions.containsKey(layer!!.gdObject)) {
            return 0.0
        }
        val motion: GDEventForces.Motion? = this.motions.get(layer!!.gdObject)
        return Math.hypot(motion!!.vx, motion!!.vy)
    }

    open fun angle(layer: GDGameLayer?): Double {
        if (!this.motions.containsKey(layer!!.gdObject)) {
            return layer!!.gdObject.ForceAngle().toDouble()
        }
        val motion: GDEventForces.Motion? = this.motions.get(layer!!.gdObject)
        return (360.0 + Math.toDegrees(Math.atan2(motion!!.vy, motion!!.vx))) % 360.0
    }

    open fun reflectNormal(layer: GDGameLayer?, nx: Double, ny: Double) {
        if (!this.motions.containsKey(layer!!.gdObject)) {
            return
        }
        val motion: GDEventForces.Motion? = this.motions.get(layer!!.gdObject)
        val dot: Double = motion!!.vx * nx + motion!!.vy * ny
        if (dot >= 0.0) {
            return
        }
        motion!!.vx -= 2.0 * dot * nx
        motion!!.vy -= 2.0 * dot * ny
        motion!!.xFraction = 0.0
        motion!!.yFraction = 0.0
    }

    open fun reflect(layer: GDGameLayer?, horizontal: Boolean, sign: Int) {
        if (!this.motions.containsKey(layer!!.gdObject)) {
            return
        }
        val motion: GDEventForces.Motion? = this.motions.get(layer!!.gdObject)
        if (horizontal) {
            motion!!.vx = sign.toDouble() * Math.abs(motion!!.vx)
            motion!!.xFraction = 0.0
        } else {
            motion!!.vy = sign.toDouble() * Math.abs(motion!!.vy)
            motion!!.yFraction = 0.0
        }
    }

    open fun stop(layer: GDGameLayer?) {
        this.motions.remove(layer!!.gdObject)
        layer!!.StopForce()
    }

    open fun impulse(layer: GDGameLayer?, degrees: Double, speed: Double, elapsed: Long) {
        if (elapsed <= 0L || layer!!.isDestroyed()) {
            return
        }
        if (!this.motions.containsKey(layer!!.gdObject)) {
            this.motions.put(layer!!.gdObject, GDEventForces.Motion())
        }
        val motion: GDEventForces.Motion? = this.motions.get(layer!!.gdObject)
        val distance: Double = speed * elapsed.toDouble() / 1000.0
        this.advance(layer, motion, Math.cos(Math.toRadians(degrees)) * distance, Math.sin(Math.toRadians(degrees)) * distance, elapsed)
    }

    open fun component(layer: GDGameLayer?, horizontal: Boolean, frame: Long): Double {
        val motion: GDEventForces.Motion? = this.motions.get(layer!!.gdObject)
        if (motion == null) {
            return 0.0
        }
        val base: Double = if (horizontal) motion!!.vx else motion!!.vy
        if (motion!!.impulseFrame != frame) {
            return base
        }
        return base + (if (horizontal) motion!!.frameX else motion!!.frameY)
    }

    open fun impulseXY(layer: GDGameLayer?, vx: Double, vy: Double, elapsed: Long) {
        this.moveBy(layer, vx * elapsed.toDouble() / 1000.0, vy * elapsed.toDouble() / 1000.0, elapsed)
    }

    open fun impulseXY(layer: GDGameLayer?, vx: Double, vy: Double, elapsed: Long, frame: Long) {
        this.impulseXY(layer, vx, vy, elapsed)
        val motion: GDEventForces.Motion? = this.motions.get(layer!!.gdObject)
        if (motion!!.impulseFrame != frame) {
            motion!!.frameX = 0.0
            motion!!.frameY = 0.0
            motion!!.impulseFrame = frame
        }
        motion!!.frameX += vx
        motion!!.frameY += vy
    }

    open fun moveBy(layer: GDGameLayer?, dx: Double, dy: Double, elapsed: Long) {
        if (!this.motions.containsKey(layer!!.gdObject)) {
            this.motions.put(layer!!.gdObject, GDEventForces.Motion())
        }
        this.advance(layer, this.motions.get(layer!!.gdObject), dx, dy, elapsed)
    }

    open fun rotate(layer: GDGameLayer?, degrees: Double) {
        if (!this.motions.containsKey(layer!!.gdObject)) {
            this.motions.put(layer!!.gdObject, GDEventForces.Motion())
        }
        val motion: GDEventForces.Motion? = this.motions.get(layer!!.gdObject)
        motion!!.angleFraction += degrees
        val turn: Int = Math.round(motion!!.angleFraction).toInt()
        motion!!.angleFraction -= turn.toDouble()
        if (turn != 0) {
            layer!!.gdObject.setAngle((layer!!.gdObject.Angle().toInt() + turn).toShort(), layer)
        }
    }

    private fun advance(layer: GDGameLayer?, motion: GDEventForces.Motion?, x: Double, y: Double, elapsed: Long) {
        motion!!.xFraction += x
        motion!!.yFraction += y
        val dx: Int = Math.round(motion!!.xFraction).toInt()
        val dy: Int = Math.round(motion!!.yFraction).toInt()
        motion!!.xFraction -= dx.toDouble()
        motion!!.yFraction -= dy.toDouble()
        layer!!.setPosition(layer!!.getXP() + dx, layer!!.getYP() + dy, layer!!.getZP())
        layer!!.updateGDObject(elapsed)
    }

    open fun step(layers: BasicArrayList?, elapsed: Long) {
        if (elapsed <= 0L) {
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
            if (!(i < layers!!.size())) {
                break
            }
            val layer: GDGameLayer = layers!!.get(i) as GDGameLayer
            if (!this.motions.containsKey(layer.gdObject) || layer.isDestroyed()) {
                continue
            }
            val motion: GDEventForces.Motion? = this.motions.get(layer.gdObject)
            this.advance(layer, motion, motion!!.vx * elapsed.toDouble() / 1000.0, motion!!.vy * elapsed.toDouble() / 1000.0, elapsed)
        }
    }

    open fun reset() {
        this.motions.clear()
    }

}


