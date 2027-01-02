
/* Generated Code Do Not Modify */
package org.allbinary.game.layout

import org.allbinary.game.layer.GDGameLayer

open class GDTurret : java.lang.Object {
    companion object {
        private fun degrees(value: Double): Double {
            return value - 360.0 * Math.floor(value / 360.0)
        }

    }

    @JvmField var name: String? = null

    private var minimum: Double = 0.0

    private var maximum: Double = 0.0

    private var speedMax: Double = 0.0

    private var acceleration: Double = 0.0

    private var deceleration: Double = 0.0

    private var rotate: Boolean = false

    private var origin: Double = 0.0

    private var angle: Double = 0.0

    private var speed: Double = 0.0

    private var clockwise: Boolean = false

    private var counterClockwise: Boolean = false

    private var moved: Boolean = false

    constructor(name: String?, minimum: Double, maximum: Double, speedMax: Double, acceleration: Double, deceleration: Double, rotate: Boolean) : super() {
        this.name = name
        this.minimum = minimum
        this.maximum = maximum
        this.speedMax = speedMax
        this.acceleration = acceleration
        this.deceleration = deceleration
        this.rotate = rotate
        this.angle = this.limit((minimum + maximum) / 2.0)
        this.origin = (minimum + maximum) / 2.0 - 180.0
    }

    private fun limit(value: Double): Double {
        if (this.minimum == this.maximum) {
            return GDTurret.degrees(value)
        }
        if (this.minimum < this.maximum) {
            return Math.max(this.minimum, Math.min(this.maximum, value))
        }
        return value
    }

    private fun target(anyType: GDObject?, x: Double, y: Double): Double {
        val direction: Double = Math.toDegrees(Math.atan2(y - anyType!!.Y().toDouble(), x - anyType!!.X().toDouble()))
        return this.origin + GDTurret.degrees(direction - this.origin)
    }

    open fun angle(): Double {
        return this.angle
    }

    open fun moving(): Boolean {
        return this.moved
    }

    open fun moveClockwise() {
        this.clockwise = true
    }

    open fun moveCounterClockwise() {
        this.counterClockwise = true
    }

    open fun moveToward(anyType: GDObject?, x: Double, y: Double, margin: Double) {
        val target: Double = this.target(anyType, x, y)
        if (this.minimum < this.maximum) {
            if (this.angle > target + margin) {
                this.moveCounterClockwise()
            }
            if (this.angle < target - margin) {
                this.moveClockwise()
            }
        } else if (this.minimum == this.maximum) {
            if (GDTurret.degrees(180.0 + target - this.angle) < 180.0 - margin) {
                this.moveCounterClockwise()
            }
            if (GDTurret.degrees(180.0 + this.angle - target) < 180.0 - margin) {
                this.moveClockwise()
            }
        }
    }

    open fun aimToward(layer: GDGameLayer?, x: Double, y: Double) {
        this.aim(layer, this.target(layer!!.gdObject, x, y))
    }

    open fun aim(layer: GDGameLayer?, value: Double) {
        this.angle = this.limit(value)
        if (this.rotate) {
            layer!!.gdObject.setAngle(this.angle.toInt().toShort(), layer)
        }
    }

    open fun step(layer: GDGameLayer?, elapsedMillis: Long) {
        val seconds: Double = elapsedMillis.toDouble() / 1000.0
        if (this.clockwise == this.counterClockwise) {
            if (this.speed > 0.0) {
                this.speed = Math.max(0.0, this.speed - this.deceleration * seconds)
            } else if (this.speed < 0.0) {
                this.speed = Math.min(0.0, this.speed + this.deceleration * seconds)
            }
        } else {
            this.speed += (if (this.clockwise) this.acceleration else -this.acceleration) * seconds
            this.speed = Math.max(-this.speedMax, Math.min(this.speedMax, this.speed))
        }
        this.aim(layer, this.angle + this.speed * seconds)
        this.moved = this.speed != 0.0
        this.clockwise = false
        this.counterClockwise = false
    }

}


