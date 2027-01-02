
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDObject
import java.util.IdentityHashMap

open class GDHedgehogMotion : java.lang.Object {
    companion object {
        private fun approach(value: Double, target: Double, change: Double): Double {
            return if (value < target) Math.min(target, value + change) else Math.max(target, value - change)
        }

    }

    constructor() : super()

    open class Body : java.lang.Object {
        @JvmField var x: Double = 0.0

        @JvmField var y: Double = 0.0

        @JvmField var vx: Double = 0.0

        @JvmField var vy: Double = 0.0

        @JvmField var grounded: Boolean = false

        @JvmField var placed: Boolean = false

        @JvmField var left: Boolean = false

        @JvmField var right: Boolean = false

        @JvmField var jump: Boolean = false

        @JvmField var previousJump: Boolean = false

        constructor(layer: GDGameLayer?) : super() {
            this.x = layer!!.getXP().toDouble()
            this.y = layer!!.getYP().toDouble()
        }

    }

    open class Profile : java.lang.Object {
        private val edges: ArrayList<IntArray?> = ArrayList<IntArray?>()

        constructor(encoded: String?) : super() {
            var index: Int = 0
            while (index < encoded!!.length) {
                val edge: IntArray = IntArray(4)
                var i: Int = 0
                while (i < edge.size) {
                    val end: Int = (encoded!! as java.lang.String).indexOf(44, index)
                    edge[i] = java.lang.Integer.parseInt(encoded!!.substring(index, end))
                    index = end + 1
                    i++
                }
                this.edges.add(edge)
            }
        }

        internal fun support(x: Double, bottom: Double, above: Double, below: Double): Double {
            var nearest: Double = java.lang.Double.POSITIVE_INFINITY
            var i: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    i++
                }
                if (!(i < this.edges.size)) {
                    break
                }
                val edge: IntArray? = this.edges.get(i)
                if (x < edge!![0].toDouble() || x >= edge!![2].toDouble()) {
                    continue
                }
                val y: Double = edge!![1].toDouble() + (x - edge!![0].toDouble()) * (edge!![3] - edge!![1]).toDouble() / (edge!![2] - edge!![0]).toDouble()
                if (bottom - above <= y && y <= bottom + below) {
                    nearest = Math.min(nearest, y)
                }
            }
            return nearest
        }

    }

    private val bodies: IdentityHashMap<GDGameLayer?, GDHedgehogMotion.Body?> = IdentityHashMap<GDGameLayer?, GDHedgehogMotion.Body?>()

    private fun body(layer: GDGameLayer?): GDHedgehogMotion.Body? {
        if (!this.bodies.containsKey(layer)) {
            this.bodies.put(layer, GDHedgehogMotion.Body(layer))
        }
        return this.bodies.get(layer)
    }

    open fun reset() {
        this.bodies.clear()
    }

    open fun control(layer: GDGameLayer?, control: String?) {
        val body: GDHedgehogMotion.Body? = this.body(layer)
        if ("Left".equals(control)) {
            body!!.left = true
        } else if ("Right".equals(control)) {
            body!!.right = true
        } else if ("Jump".equals(control)) {
            body!!.jump = true
        }
    }

    open fun step(layer: GDGameLayer?, state: GDInstructionState?, profile: GDHedgehogMotion.Profile?, milliseconds: Long, name: String?, controls: Boolean, gravity: Double, jump: Double, maxSpeed: Double, fallLimit: Double, acceleration: Double, airAcceleration: Double, friction: Double, braking: Double, jumpReducer: Double, originToFoot: Double, sensor: Double) {
        val body: GDHedgehogMotion.Body? = this.body(layer)
        val anyType: GDObject = layer!!.gdObject
        val foot: Double = anyType.height.toDouble()
        if (controls) {
            body!!.left = body!!.left or state!!.held("Left")
            body!!.right = body!!.right or state!!.held("Right")
            body!!.jump = body!!.jump or state!!.held("Space")
        }
        if (Math.round(body!!.x) != layer!!.getXP().toLong() || Math.round(body!!.y) != layer!!.getYP().toLong()) {
            body!!.x = layer!!.getXP().toDouble()
            body!!.y = layer!!.getYP().toDouble()
            body!!.grounded = false
        }
        if (!body!!.placed) {
            body!!.y -= foot - originToFoot
            body!!.placed = true
        }
        val direction: Int = (if (body!!.right) 1 else 0) - (if (body!!.left) 1 else 0)
        if (!body!!.jump && body!!.previousJump && body!!.vy < -jump * jumpReducer) {
            body!!.vy = -jump * jumpReducer
        }
        val steps: Int = Math.max(1, Math.ceil(Math.min(100L, milliseconds).toDouble() / 8.0).toInt())
        val dt: Double = Math.min(100L, milliseconds).toDouble() * 0.001 / steps.toDouble()
        var i: Int = 0
        while (i < steps) {
            val bottom: Double = body!!.y + foot
            val rate: Double = if (body!!.grounded) if (direction == 0) friction else if (body!!.vx * direction.toDouble() < 0.0) braking else acceleration else airAcceleration
            if (direction != 0 || body!!.grounded) {
                body!!.vx = GDHedgehogMotion.approach(body!!.vx, direction.toDouble() * maxSpeed, rate * dt)
            }
            if (body!!.grounded && body!!.jump && !body!!.previousJump) {
                body!!.vy = -jump
                body!!.grounded = false
            }
            val dx: Double = body!!.vx * dt
            body!!.x += dx
            body!!.vy = Math.min(fallLimit, body!!.vy + gravity * dt)
            val dy: Double = body!!.vy * dt
            val snap: Double = if (body!!.grounded) Math.max(3.0, Math.abs(dx) + 1.0) else 1.0
            val surface: Double = profile!!.support(body!!.x + sensor, bottom, snap, Math.max(snap, dy))
            if (body!!.vy >= 0.0 && java.lang.Double.isFinite(surface)) {
                body!!.y = surface - foot
                body!!.vy = 0.0
                body!!.grounded = true
            } else {
                body!!.grounded = false
                body!!.y += dy
            }
            i++
        }
        anyType.setX(Math.round(body!!.x).toInt())
        anyType.setY(Math.round(body!!.y).toInt())
        layer!!.updatePosition()
        val prefix: String = "__behavior." + name + "."
        state!!.variables.set(anyType, prefix + "GroundSpeed", body!!.vx)
        state!!.variables.set(anyType, prefix + "SpeedX", body!!.vx)
        state!!.variables.set(anyType, prefix + "SpeedY", body!!.vy)
        state!!.variables.set(anyType, prefix + "IsOnFloor", body!!.grounded)
        state!!.variables.set(anyType, prefix + "IsJumping", (!body!!.grounded && body!!.vy < 0.0))
        state!!.variables.set(anyType, prefix + "IsLeftKeyPressed", body!!.left)
        state!!.variables.set(anyType, prefix + "IsRightKeyPressed", body!!.right)
        body!!.previousJump = body!!.jump
        body!!.left = false
        body!!.right = false
        body!!.jump = false
    }

}


