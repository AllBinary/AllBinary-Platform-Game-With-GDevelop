
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.util.BasicArrayList
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDObject
import java.util.IdentityHashMap
import java.util.WeakHashMap

open class GDFlock : java.lang.Object {
    companion object {
        private fun settingMask(key: String?): Int {
            when (key!!) {
                "MaxSpeed" -> {
                    return 1
                }
                "MaxAcceleration" -> {
                    return 2
                }
                "AlignmentWeight" -> {
                    return 4
                }
                "SeparationWeight" -> {
                    return 8
                }
                "CohesionWeight" -> {
                    return 16
                }
                "AlignmentRadius" -> {
                    return 32
                }
                "SeparationRadius" -> {
                    return 64
                }
                "CohesionRadius" -> {
                    return 128
                }
                else -> {
                    return 0
                }
            }
            throw IllegalStateException()
        }

        private fun apply(bird: GDFlock.Bird?, key: String?, value: Double) {
            when (key!!) {
                "MaxSpeed" -> {
                    bird!!.speed = Math.max(0.0, value)
                }
                "MaxAcceleration" -> {
                    bird!!.acceleration = Math.max(0.0, value)
                }
                "AlignmentWeight" -> {
                    bird!!.alignment = value
                }
                "SeparationWeight" -> {
                    bird!!.separation = value
                }
                "CohesionWeight" -> {
                    bird!!.cohesion = value
                }
                "AlignmentRadius" -> {
                    bird!!.alignmentRadius = Math.max(0.0, value)
                }
                "SeparationRadius" -> {
                    bird!!.separationRadius = Math.max(0.0, value)
                }
                "CohesionRadius" -> {
                    bird!!.cohesionRadius = Math.max(0.0, value)
                }
                else -> {
                }
            }
        }

    }

    constructor() : super()

    private val flock: WeakHashMap<GDGameLayer?, GDFlock.Bird?> = WeakHashMap<GDGameLayer?, GDFlock.Bird?>()

    private val stepped: IdentityHashMap<BasicArrayList?, Long?> = IdentityHashMap<BasicArrayList?, Long?>()

    private var birds: Array<GDFlock.Bird?>? = arrayOfNulls<GDFlock.Bird>(0)

    open class Bird : java.lang.Object {
        constructor() : super()

        @JvmField var x: Double = 0.0

        @JvmField var y: Double = 0.0

        @JvmField var vx: Double = 0.0

        @JvmField var vy: Double = 0.0

        @JvmField var ax: Double = 0.0

        @JvmField var ay: Double = 0.0

        @JvmField var requestX: Double = 0.0

        @JvmField var requestY: Double = 0.0

        @JvmField var speed: Double = 360.0

        @JvmField var acceleration: Double = 360.0

        @JvmField var cohesion: Double = 1.0

        @JvmField var separation: Double = 10.0

        @JvmField var alignment: Double = 1.0

        @JvmField var cohesionRadius: Double = 64.0

        @JvmField var separationRadius: Double = 32.0

        @JvmField var alignmentRadius: Double = 48.0

        @JvmField var rotate: Boolean = true

        @JvmField var configured: Boolean = false

        @JvmField var changed: Int = 0

        open fun point(dx: Double, dy: Double, weight: Double) {
            val length: Double = Math.hypot(dx, dy)
            if (length > 0.0) {
                this.requestX += weight * dx / length
                this.requestY += weight * dy / length
            }
        }

        open fun steer(neighbors: Array<GDFlock.Bird?>?, size: Int) {
            var separateX: Double = 0.0
            var separateY: Double = 0.0
            var alignX: Double = 0.0
            var alignY: Double = 0.0
            var gatherX: Double = 0.0
            var gatherY: Double = 0.0
            val close: Double = this.separationRadius * this.separationRadius
            val parallel: Double = this.alignmentRadius * this.alignmentRadius
            val gather: Double = this.cohesionRadius * this.cohesionRadius
            var i: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    i++
                }
                if (!(i < size)) {
                    break
                }
                val other: GDFlock.Bird? = neighbors!![i]
                if (other === this) {
                    continue
                }
                val dx: Double = other!!.x - this.x
                val dy: Double = other!!.y - this.y
                val distance: Double = dx * dx + dy * dy
                if (distance < close && distance > 0.0) {
                    separateX -= dx / distance
                    separateY -= dy / distance
                }
                if (distance < parallel) {
                    alignX += other!!.vx
                    alignY += other!!.vy
                }
                if (distance < gather) {
                    gatherX += dx
                    gatherY += dy
                }
            }
            this.point(separateX, separateY, this.separation)
            this.point(alignX, alignY, this.alignment)
            this.point(gatherX, gatherY, this.cohesion)
            val desired: Double = Math.hypot(this.requestX, this.requestY)
            val factor: Double = if (desired > 0.0) this.speed / desired else 0.0
            this.ax = this.requestX * factor - this.vx
            this.ay = this.requestY * factor - this.vy
            val length: Double = Math.hypot(this.ax, this.ay)
            if (length > this.acceleration) {
                this.ax *= this.acceleration / length
                this.ay *= this.acceleration / length
            }
            this.requestX = 0.0
            this.requestY = 0.0
        }

        open fun move(layer: GDGameLayer?, seconds: Double) {
            val oldX: Double = this.vx
            val oldY: Double = this.vy
            this.vx += this.ax * seconds
            this.vy += this.ay * seconds
            val length: Double = Math.hypot(this.vx, this.vy)
            if (length > this.speed) {
                this.vx *= this.speed / length
                this.vy *= this.speed / length
            }
            this.x += (oldX + this.vx) * seconds * 0.5
            this.y += (oldY + this.vy) * seconds * 0.5
            val anyType: GDObject = layer!!.gdObject
            anyType.setX(Math.round(this.x).toInt())
            anyType.setY(Math.round(this.y).toInt())
            if (this.rotate && length > 0.0) {
                val heading: Short = Math.floorMod(Math.round(Math.toDegrees(Math.atan2(this.vy, this.vx))).toInt(), 360).toShort()
                if (layer!!.worldImage!!.size > 0) {
                    anyType.setAngle(heading)
                } else {
                    anyType.setAngle(heading, layer)
                }
            }
            layer!!.updatePosition()
        }

    }

    private fun bird(layer: GDGameLayer?): GDFlock.Bird? {
        if (!this.flock.containsKey(layer)) {
            val bird: GDFlock.Bird = GDFlock.Bird()
            bird.x = layer!!.getXP().toDouble()
            bird.y = layer!!.getYP().toDouble()
            this.flock.put(layer, bird)
        }
        return this.flock.get(layer)
    }

    open fun set(layer: GDGameLayer?, key: String?, value: Double) {
        val bird: GDFlock.Bird? = this.bird(layer)
        bird!!.changed = bird!!.changed or GDFlock.settingMask(key)
        GDFlock.apply(bird, key, value)
    }

    open fun needsConfiguration(layer: GDGameLayer?): Boolean {
        return !this.bird(layer)!!.configured
    }

    open fun initial(layer: GDGameLayer?, key: String?, value: Double) {
        val bird: GDFlock.Bird? = this.bird(layer)
        if (bird!!.changed and GDFlock.settingMask(key) == 0) {
            GDFlock.apply(bird, key, value)
        }
    }

    open fun seek(layer: GDGameLayer?, target: GDGameLayer?, weight: Double) {
        this.seek(layer, target!!.gdObject.CenterX().toDouble(), target!!.gdObject.CenterY().toDouble(), weight)
    }

    open fun seek(layer: GDGameLayer?, x: Double, y: Double, weight: Double) {
        this.bird(layer)!!.point(x - layer!!.gdObject.CenterX().toDouble(), y - layer!!.gdObject.CenterY().toDouble(), weight)
    }

    open fun avoid(layer: GDGameLayer?, x: Double, y: Double, radius: Double, weight: Double) {
        val bird: GDFlock.Bird? = this.bird(layer)
        val speed: Double = Math.hypot(bird!!.vx, bird!!.vy)
        if (speed == 0.0 || radius <= 0.0) {
            return
        }
        val dx: Double = x - layer!!.gdObject.CenterX().toDouble()
        val dy: Double = y - layer!!.gdObject.CenterY().toDouble()
        val distance: Double = (bird!!.vy * dx - bird!!.vx * dy) / speed
        if (distance > 0.0 && distance < radius) {
            bird!!.point(-dy, dx, weight)
        } else if (distance < 0.0 && distance > -radius) {
            bird!!.point(dy, -dx, weight)
        }
    }

    open fun step(layers: BasicArrayList?, frame: Long, elapsed: Long, rotate: Boolean) {
        if (this.stepped.containsKey(layers) && this.stepped.get(layers)!! == frame) {
            return
        }
        this.stepped.put(layers, frame)
        val size: Int = layers!!.size()
        if (this.birds!!.size < size) {
            this.birds = arrayOfNulls<GDFlock.Bird>(size)
        }
        var i: Int = 0
        while (i < size) {
            val layer: GDGameLayer = layers!!.get(i) as GDGameLayer
            val bird: GDFlock.Bird? = this.bird(layer)
            if (layer.getXP().toLong() != Math.round(bird!!.x)) {
                bird!!.x = layer.getXP().toDouble()
            }
            if (layer.getYP().toLong() != Math.round(bird!!.y)) {
                bird!!.y = layer.getYP().toDouble()
            }
            bird!!.rotate = rotate
            bird!!.configured = true
            this.birds!![i] = bird
            i++
        }
        var i_1: Int = 0
        while (i_1 < size) {
            this.birds!![i_1]!!.steer(this.birds, size)
            i_1++
        }
        val seconds: Double = Math.max(0L, elapsed).toDouble() * 0.001
        var i_2: Int = 0
        while (i_2 < size) {
            this.birds!![i_2]!!.move(layers!!.get(i_2) as GDGameLayer, seconds)
            i_2++
        }
    }

    open fun remove(layer: GDGameLayer?) {
        this.flock.remove(layer)
    }

    open fun clear() {
        this.flock.clear()
        this.stepped.clear()
        this.birds = arrayOfNulls<GDFlock.Bird>(0)
    }

}


