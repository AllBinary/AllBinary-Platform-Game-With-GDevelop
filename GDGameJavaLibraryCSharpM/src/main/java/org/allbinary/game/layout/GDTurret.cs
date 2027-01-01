// Generated Code Do Not Modify

using System;
using System.Linq;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;

namespace org.allbinary.game.layout;

// Per-instance aiming and post-event movement from the Turret behavior. 
public class GDTurret
{
    public readonly string name;
    private readonly double minimum;
    private readonly double maximum;
    private readonly double speedMax;
    private readonly double acceleration;
    private readonly double deceleration;
    private readonly bool rotate;
    private readonly double origin;
    private double angleField;
    private double speed = 0.0;
    private bool clockwise = false;
    private bool counterClockwise = false;
    private bool moved = false;
    public GDTurret(string name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate)
    {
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

    private static double degrees(double value)
    {
        return value - 360 * Math.Floor(value / 360.0);
    }

    private double limit(double value)
    {
        if (this.minimum == this.maximum) {
            return GDTurret.degrees(value);
        }
        if (this.minimum < this.maximum) {
            return Math.Max(this.minimum, Math.Min(this.maximum, value));
        }
        return value;
    }

    private double target(GDObject anyType, double x, double y)
    {
        double direction = ((Math.Atan2(y - anyType.Y(), x - anyType.X())) * 57.29577951308232);
        return this.origin + GDTurret.degrees(direction - this.origin);
    }

    public virtual double angle()
    {
        return this.angleField;
    }

    public virtual bool moving()
    {
        return this.moved;
    }

    public virtual void moveClockwise()
    {
        this.clockwise = true;
    }

    public virtual void moveCounterClockwise()
    {
        this.counterClockwise = true;
    }

    public virtual void moveToward(GDObject anyType, double x, double y, double margin)
    {
        double target = this.target(anyType, x, y);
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

    public virtual void aimToward(GDGameLayer layer, double x, double y)
    {
        this.aim(layer, this.target(layer.gdObject, x, y));
    }

    public virtual void aim(GDGameLayer layer, double value)
    {
        this.angleField = this.limit(value);
        if (this.rotate) {
            layer.gdObject.setAngle(((short) this.angleField), layer);
        }
    }

    public virtual void step(GDGameLayer layer, long elapsedMillis)
    {
        double seconds = ((double) elapsedMillis) / 1000.0;
        if (this.clockwise == this.counterClockwise) {
            if (this.speed > 0.0) {
                this.speed = Math.Max(0, this.speed - this.deceleration * seconds);
            } else if (this.speed < 0.0) {
                this.speed = Math.Min(0, this.speed + this.deceleration * seconds);
            }
        } else {
            this.speed += ((this.clockwise ? this.acceleration : -this.acceleration)) * seconds;
            this.speed = Math.Max(-this.speedMax, Math.Min(this.speedMax, this.speed));
        }
        this.aim(layer, this.angleField + this.speed * seconds);
        this.moved = this.speed != 0.0;
        this.clockwise = false;
        this.counterClockwise = false;
    }

}

