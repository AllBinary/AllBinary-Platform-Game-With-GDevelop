/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
//sameFolderImports - not GWT import - same folder const GDObject
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
// Per-instance aiming and post-event movement from the Turret behavior. 
export class GDTurret extends Object {
    static degrees(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value - 360 * Math.floor(value / 360);
    }
    constructor(name, minimum, maximum, speedMax, acceleration, deceleration, rotate) {
        super();
        this.angle_ = 0.0;
        this.speed = 0.0;
        this.clockwise = false;
        this.counterClockwise = false;
        this.moved = false;
        this.name = name;
        this.minimum = minimum;
        this.maximum = maximum;
        this.speedMax = speedMax;
        this.acceleration = acceleration;
        this.deceleration = deceleration;
        this.rotate = rotate;
        this.angle_ = this.limit((minimum + maximum) / 2);
        this.origin = (minimum + maximum) / 2 - 180;
    }
    limit(value) {
        if (this.minimum == this.maximum) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return GDTurret.degrees(value);
            ;
        }
        if (this.minimum < this.maximum) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return Math.max(this.minimum, Math.min(this.maximum, value));
            ;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    target(anyType, x, y) {
        let direction = Math.toDegrees(Math.atan2(y - anyType.Y(), x - anyType.X()));
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.origin + GDTurret.degrees(direction - this.origin);
    }
    angle() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.angle_;
    }
    moving() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.moved;
    }
    moveClockwise() {
        this.clockwise = true;
    }
    moveCounterClockwise() {
        this.counterClockwise = true;
    }
    moveToward(anyType, x, y, margin) {
        let target = this.target(anyType, x, y);
        ;
        if (this.minimum < this.maximum) {
            if (this.angle_ > target + margin) {
                this.moveCounterClockwise();
            }
            if (this.angle_ < target - margin) {
                this.moveClockwise();
            }
        }
        else if (this.minimum == this.maximum) {
            if (GDTurret.degrees(180 + target - this.angle_) < 180 - margin) {
                this.moveCounterClockwise();
            }
            if (GDTurret.degrees(180 + this.angle_ - target) < 180 - margin) {
                this.moveClockwise();
            }
        }
    }
    aimToward(layer, x, y) {
        this.aim(layer, this.target(layer.gdObject, x, y));
    }
    aim(layer, value) {
        this.angle_ = this.limit(value);
        if (this.rotate) {
            layer.gdObject.setAngle$overload2((jr$d2i(this.angle_) << 16 >> 16), layer);
        }
    }
    step(layer, elapsedMillis) {
        let seconds = Number(elapsedMillis) / 1000.0;
        ;
        if (this.clockwise == this.counterClockwise) {
            if (this.speed > 0) {
                this.speed = Math.max(0, this.speed - this.deceleration * seconds);
            }
            else if (this.speed < 0) {
                this.speed = Math.min(0, this.speed + this.deceleration * seconds);
            }
        }
        else {
            this.speed += ((this.clockwise ? this.acceleration : -this.acceleration)) * seconds;
            this.speed = Math.max(-this.speedMax, Math.min(this.speedMax, this.speed));
        }
        this.aim(layer, this.angle_ + this.speed * seconds);
        this.moved = this.speed != 0;
        this.clockwise = false;
        this.counterClockwise = false;
    }
}
