// Generated Code Do Not Modify
module org_allbinary_game_layout_GDTurret;

import jall;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layout_GDObject;

//Per-instance aiming and post-event movement from the Turret behavior.
final class GDTurret : JObjectBase
{
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    string name; alias name_jfield = name;
    private double minimum = 0; alias minimum_jfield = minimum;
    private double maximum = 0; alias maximum_jfield = maximum;
    private double speedMax = 0; alias speedMax_jfield = speedMax;
    private double acceleration = 0; alias acceleration_jfield = acceleration;
    private double deceleration = 0; alias deceleration_jfield = deceleration;
    private bool rotate; alias rotate_jfield = rotate;
    private double origin = 0; alias origin_jfield = origin;
    private double angle_jfield = 0;
    private double speed = 0; alias speed_jfield = speed;
    private bool clockwise; alias clockwise_jfield = clockwise;
    private bool counterClockwise; alias counterClockwise_jfield = counterClockwise;
    private bool moved; alias moved_jfield = moved;
    

    this(string name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate)
    {
        this.name = name;
        this.minimum = minimum;
        this.maximum = maximum;
        this.speedMax = speedMax;
        this.acceleration = acceleration;
        this.deceleration = deceleration;
        this.rotate = rotate;
        this.angle_jfield = this.limit((minimum + maximum) / 2.0);
        this.origin = (minimum + maximum) / 2.0 - 180.0;
    }
    

    static double degrees(double value)
    {
        return value - 360.0 * Math.floor(value / 360.0);
    }
    

    private double limit(double value)
    {
        if (this.minimum == this.maximum) {
            return GDTurret.degrees(value);
        }
        if (this.minimum < this.maximum) {
            return Math.max(this.minimum, Math.min(this.maximum, value));
        }
        return value;
    }
    

    private double target(GDObject anyType, double x, double y)
    {
        double direction = Math.toDegrees(Math.atan2(y - cast(double) (anyType.Y()), x - cast(double) (anyType.X())));
        return this.origin + GDTurret.degrees(direction - this.origin);
    }
    

    double angle()
    {
        return this.angle_jfield;
    }
    

    bool moving()
    {
        return this.moved_jfield;
    }
    

    void moveClockwise()
    {
        this.clockwise = true;
    }
    

    void moveCounterClockwise()
    {
        this.counterClockwise = true;
    }
    

    void moveToward(GDObject anyType, double x, double y, double margin)
    {
        double target = this.target(anyType, x, y);
        if (this.minimum < this.maximum) {
            if (this.angle_jfield > target + margin) {
                this.moveCounterClockwise();
            }
            if (this.angle_jfield < target - margin) {
                this.moveClockwise();
            }
        } else if (this.minimum == this.maximum) {
            if (GDTurret.degrees(180.0 + target - this.angle_jfield) < 180.0 - margin) {
                this.moveCounterClockwise();
            }
            if (GDTurret.degrees(180.0 + this.angle_jfield - target) < 180.0 - margin) {
                this.moveClockwise();
            }
        }
    }
    

    void aimToward(GDGameLayer layer, double x, double y)
    {
        this.aim(layer, this.target(layer.gdObject, x, y));
    }
    

    void aim(GDGameLayer layer, double value)
    {
        this.angle_jfield = this.limit(value);
        if (this.rotate) {
            layer.gdObject.setAngle(cast(short) jdoubleToInt(this.angle_jfield), layer);
        }
    }
    

    void step(GDGameLayer layer, long elapsedMillis)
    {
        double seconds = cast(double) (elapsedMillis) / 1000.0;
        if (this.clockwise == this.counterClockwise) {
            if (this.speed > 0.0) {
                this.speed = Math.max(0, this.speed - this.deceleration * seconds);
            } else if (this.speed < 0.0) {
                this.speed = Math.min(0, this.speed + this.deceleration * seconds);
            }
        } else {
            this.speed += ((this.clockwise ? this.acceleration : -this.acceleration)) * seconds;
            this.speed = Math.max(-this.speedMax, Math.min(this.speedMax, this.speed));
        }
        this.aim(layer, this.angle_jfield + this.speed * seconds);
        this.moved_jfield = this.speed != 0.0;
        this.clockwise = false;
        this.counterClockwise = false;
    }
}

