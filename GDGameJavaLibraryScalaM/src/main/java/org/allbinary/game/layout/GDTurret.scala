/* Generated Code Do Not Modify */
package org.allbinary.game.layout

import _root_.org.allbinary.game.layer.GDGameLayer

/** Per-instance aiming and post-event movement from the Turret behavior. */
final class GDTurret(param_name : String, param_minimum : Double, param_maximum : Double, param_speedMax : Double, param_acceleration : Double, param_deceleration : Double, param_rotate : Boolean) {
    import _root_.org.allbinary.game.layout.GDTurret.{*}

    var name : String = scala.compiletime.uninitialized

    private var minimum : Double = scala.compiletime.uninitialized

    private var maximum : Double = scala.compiletime.uninitialized

    private var speedMax : Double = scala.compiletime.uninitialized

    private var acceleration : Double = scala.compiletime.uninitialized

    private var deceleration : Double = scala.compiletime.uninitialized

    private var rotate : Boolean = scala.compiletime.uninitialized

    private var origin : Double = scala.compiletime.uninitialized

    private var angle_GDTurret : Double = scala.compiletime.uninitialized

    private var speed : Double = scala.compiletime.uninitialized

    private var clockwise : Boolean = scala.compiletime.uninitialized

    private var counterClockwise : Boolean = scala.compiletime.uninitialized

    private var moved : Boolean = scala.compiletime.uninitialized

    //Constructor
    {
        val name : String = param_name
        val minimum : Double = param_minimum
        val maximum : Double = param_maximum
        val speedMax : Double = param_speedMax
        val acceleration : Double = param_acceleration
        val deceleration : Double = param_deceleration
        val rotate : Boolean = param_rotate
        this.name = name
        this.minimum = minimum
        this.maximum = maximum
        this.speedMax = speedMax
        this.acceleration = acceleration
        this.deceleration = deceleration
        this.rotate = rotate
        this.angle_GDTurret = this.limit((minimum + maximum) / 2)
        this.origin = ((minimum + maximum) / 2) - 180
    }

    private def limit(value : Double) : Double = {
        if (this.minimum == this.maximum) {
            return GDTurret.degrees(value)
        }
        if (this.minimum < this.maximum) {
            return Math.max(this.minimum, Math.min(this.maximum, value))
        }
        return value
    }

    private def target(anyType : GDObject, x : Double, y : Double) : Double = {
        val direction : Double = Math.toDegrees(Math.atan2(y - anyType.Y(), x - anyType.X()))
        return this.origin + GDTurret.degrees(direction - this.origin)
    }

    def angle() : Double = {
        return this.angle_GDTurret
    }

    def moving() : Boolean = {
        return this.moved
    }

    def moveClockwise() : Unit = {
        this.clockwise = true
    }

    def moveCounterClockwise() : Unit = {
        this.counterClockwise = true
    }

    def moveToward(anyType : GDObject, x : Double, y : Double, margin : Double) : Unit = {
        val target : Double = this.target(anyType, x, y)
        if (this.minimum < this.maximum) {
            if (this.angle_GDTurret > (target + margin)) {
                this.moveCounterClockwise()
            }
            if (this.angle_GDTurret < (target - margin)) {
                this.moveClockwise()
            }
        } else if (this.minimum == this.maximum) {
            if (GDTurret.degrees((180 + target) - this.angle_GDTurret) < (180 - margin)) {
                this.moveCounterClockwise()
            }
            if (GDTurret.degrees((180 + this.angle_GDTurret) - target) < (180 - margin)) {
                this.moveClockwise()
            }
        }
    }

    def aimToward(layer : GDGameLayer, x : Double, y : Double) : Unit = {
        this.aim(layer, this.target(layer.gdObject, x, y))
    }

    def aim(layer : GDGameLayer, value : Double) : Unit = {
        this.angle_GDTurret = this.limit(value)
        if (this.rotate) {
            layer.gdObject.setAngle(this.angle_GDTurret.toShort, layer)
        }
    }

    def step(layer : GDGameLayer, elapsedMillis : Long) : Unit = {
        val seconds : Double = elapsedMillis / 1000.0
        if (this.clockwise == this.counterClockwise) {
            if (this.speed > 0) {
                this.speed = Math.max(0, this.speed - (this.deceleration * seconds))
            } else if (this.speed < 0) {
                this.speed = Math.min(0, this.speed + (this.deceleration * seconds))
            }
        } else {
            this.speed += ((if (this.clockwise) this.acceleration else -this.acceleration)) * seconds
            this.speed = Math.max(-this.speedMax, Math.min(this.speedMax, this.speed))
        }
        this.aim(layer, this.angle_GDTurret + (this.speed * seconds))
        this.moved = this.speed != 0
        this.clockwise = false
        this.counterClockwise = false
    }

}

object GDTurret {
    private def degrees(value : Double) : Double = {
        return value - (360 * Math.floor(value / 360))
    }

}


