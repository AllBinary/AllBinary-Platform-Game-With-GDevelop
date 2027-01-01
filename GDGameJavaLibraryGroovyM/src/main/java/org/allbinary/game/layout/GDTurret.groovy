/* Generated Code Do Not Modify */
package org.allbinary.game.layout;

import org.allbinary.game.layer.GDGameLayer;

/** Per-instance aiming and post-event movement from the Turret behavior. */
@groovy.transform.CompileStatic
public final class GDTurret {
    @groovy.transform.PackageScope final String name;

    private final double minimum;

    private final double maximum;

    private final double speedMax;

    private final double acceleration;

    private final double deceleration;

    private final boolean rotate;

    private final double origin;

    private double angle;

    private double speed;

    private boolean clockwise;

    private boolean counterClockwise;

    private boolean moved;

    GDTurret(final String name, final double minimum, final double maximum, final double speedMax, final double acceleration, final double deceleration, final boolean rotate) {
        this.@name = name;
        this.@minimum = minimum;
        this.@maximum = maximum;
        this.@speedMax = speedMax;
        this.@acceleration = acceleration;
        this.@deceleration = deceleration;
        this.@rotate = rotate;
        this.@angle = this.limit((minimum + maximum) / 2);
        this.@origin = (minimum + maximum) / 2 - 180;
    }

    private static double degrees(final double value) {
        return value - 360 * Math.floor(value / 360);
    }

    private double limit(final double value) {
        if (this.minimum == this.maximum) {
            return GDTurret.degrees(value);
        }
        if (this.minimum < this.maximum) {
            return Math.max(this.minimum, Math.min(this.maximum, value));
        }
        return value;
    }

    private double target(final GDObject anyType, final double x, final double y) {
        final double direction = Math.toDegrees(Math.atan2(y - anyType.Y(), x - anyType.X()));
        return this.origin + GDTurret.degrees(direction - this.origin);
    }

    public double angle() {
        return this.angle;
    }

    public boolean moving() {
        return this.moved;
    }

    public void moveClockwise() {
        this.@clockwise = true;
    }

    public void moveCounterClockwise() {
        this.@counterClockwise = true;
    }

    public void moveToward(final GDObject anyType, final double x, final double y, final double margin) {
        final double target = this.target(anyType, x, y);
        if (this.minimum < this.maximum) {
            if (this.angle > target + margin) {
                this.moveCounterClockwise();
            }
            if (this.angle < target - margin) {
                this.moveClockwise();
            }
        } else if (this.minimum == this.maximum) {
            if (GDTurret.degrees(180 + target - this.angle) < 180 - margin) {
                this.moveCounterClockwise();
            }
            if (GDTurret.degrees(180 + this.angle - target) < 180 - margin) {
                this.moveClockwise();
            }
        }
    }

    public void aimToward(final GDGameLayer layer, final double x, final double y) {
        this.aim(layer, this.target(layer.@gdObject, x, y));
    }

    public void aim(final GDGameLayer layer, final double value) {
        this.@angle = this.limit(value);
        if (this.rotate) {
            layer.@gdObject.setAngle(((short) this.angle), layer);
        }
    }

    public void step(final GDGameLayer layer, final long elapsedMillis) {
        final double seconds = elapsedMillis / 1000.0d;
        if (this.clockwise == this.counterClockwise) {
            if (this.speed > 0) {
                this.@speed = Math.max(0, this.speed - this.deceleration * seconds);
            } else if (this.speed < 0) {
                this.@speed = Math.min(0, this.speed + this.deceleration * seconds);
            }
        } else {
            this.@speed += (this.clockwise ? this.acceleration : -this.acceleration) * seconds;
            this.@speed = Math.max(-this.speedMax, Math.min(this.speedMax, this.speed));
        }
        this.aim(layer, this.angle + this.speed * seconds);
        this.@moved = this.speed != 0;
        this.@clockwise = false;
        this.@counterClockwise = false;
    }

}


