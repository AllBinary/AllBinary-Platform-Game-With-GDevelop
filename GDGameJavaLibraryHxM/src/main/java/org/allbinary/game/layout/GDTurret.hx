// Generated Code Do Not Modify
package org.allbinary.game.layout;

import org.allbinary.game.layer.GDGameLayer;

// Per-instance aiming and post-event movement from the Turret behavior. 
class GDTurret {
    public final name : String;
    private final minimum : Float;
    private final maximum : Float;
    private final speedMax : Float;
    private final acceleration : Float;
    private final deceleration : Float;
    private final rotate : Bool;
    private final origin : Float;
    private var angleField : Float;
    private var speed : Float = 0.0;
    private var clockwise : Bool = false;
    private var counterClockwise : Bool = false;
    private var moved : Bool = false;
    public function new(name : String, minimum : Float, maximum : Float, speedMax : Float, acceleration : Float, deceleration : Float, rotate : Bool) {
        this.name = name;
        this.minimum = minimum;
        this.maximum = maximum;
        this.speedMax = speedMax;
        this.acceleration = acceleration;
        this.deceleration = deceleration;
        this.rotate = rotate;
        this.angleField = this.limit((minimum + maximum) / 2.0);
        this.origin = (minimum + maximum) / 2.0 - 180.0;
    }

    private static function degrees(value : Float) : Float {
        return value - 360.0 * Math.ffloor(value / 360.0);
    }

    private function limit(value : Float) : Float {
        if (this.minimum == this.maximum) {
            return jre.lang.JavaNumber.toFloat(GDTurret.degrees(value));
        }
        if (this.minimum < this.maximum) {
            return jre.lang.JavaMath.dmax(this.minimum, jre.lang.JavaMath.dmin(this.maximum, value));
        }
        return value;
    }

    private function target(anyType : GDObject, x : Float, y : Float) : Float {
        final direction : Float = ((Math.atan2(y- jre.lang.JavaNumber.toFloat(anyType.Y()), x- jre.lang.JavaNumber.toFloat(anyType.X()))) * 180 / Math.PI);
        return this.origin + GDTurret.degrees(direction - this.origin);
    }

    public function angle() : Float {
        return this.angleField;
    }

    public function moving() : Bool {
        return this.moved;
    }

    public function moveClockwise() : Void {
        this.clockwise = true;
    }

    public function moveCounterClockwise() : Void {
        this.counterClockwise = true;
    }

    public function moveToward(anyType : GDObject, x : Float, y : Float, margin : Float) : Void {
        final target : Float = this.target(anyType, x, y);
        if (this.minimum < this.maximum) {
            if (this.angleField > target + margin) {
                this.moveCounterClockwise();
            }
            if (this.angleField < target - margin) {
                this.moveClockwise();
            }
        } else if (this.minimum == this.maximum) {
            if (GDTurret.degrees(180.0 + target - this.angleField) < 180.0 - margin) {
                this.moveCounterClockwise();
            }
            if (GDTurret.degrees(180.0 + this.angleField - target) < 180.0 - margin) {
                this.moveClockwise();
            }
        }
    }

    public function aimToward(layer : GDGameLayer, x : Float, y : Float) : Void {
        this.aim(layer, this.target(layer.gdObject, x, y));
    }

    public function aim(layer : GDGameLayer, value : Float) : Void {
        this.angleField = this.limit(value);
        if (this.rotate) {
            layer.gdObject.setAngle((((jre.lang.JavaMath.d2i(this.angleField)) << 16) >> 16), layer);
        }
    }

    public function step(layer : GDGameLayer, elapsedMillis : haxe.Int64) : Void {
        final seconds : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(elapsedMillis)) /1000.0;
        if (this.clockwise == this.counterClockwise) {
            if (this.speed > 0.0) {
                this.speed = jre.lang.JavaMath.dmax(0, this.speed - this.deceleration * seconds);
            } else if (this.speed < 0.0) {
                this.speed = jre.lang.JavaMath.dmin(0, this.speed + this.deceleration * seconds);
            }
        } else {
            this.speed += ((this.clockwise ? this.acceleration : -this.acceleration)) * seconds;
            this.speed = jre.lang.JavaMath.dmax(-this.speedMax, jre.lang.JavaMath.dmin(this.speedMax, this.speed));
        }
        this.aim(layer, this.angleField + this.speed * seconds);
        this.moved = this.speed != 0.0;
        this.clockwise = false;
        this.counterClockwise = false;
    }

}

