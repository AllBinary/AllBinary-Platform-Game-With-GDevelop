// Generated Code Do Not Modify
// package org.allbinary.game.layout

// Per-instance aiming and post-event movement from the Turret behavior. 
class GDTurret : JObjectBase
{
    string name;
    double minimum_GDTurret;
    double maximum_GDTurret;
    double speedMax_GDTurret;
    double acceleration_GDTurret;
    double deceleration_GDTurret;
    bool rotate_GDTurret;
    double origin_GDTurret;
    double angle_GDTurret;
    double speed_GDTurret;
    bool clockwise_GDTurret;
    bool counterClockwise_GDTurret;
    bool moved_GDTurret;
    

    GDTurret@ jinit_GDTurret(string name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate)
    {
        this.name = name;
        this.minimum_GDTurret = minimum;
        this.maximum_GDTurret = maximum;
        this.speedMax_GDTurret = speedMax;
        this.acceleration_GDTurret = acceleration;
        this.deceleration_GDTurret = deceleration;
        this.rotate_GDTurret = rotate;
        this.angle_GDTurret = this.limit((minimum + maximum) / 2.0);
        this.origin_GDTurret = (minimum + maximum) / 2.0 - 180.0;
        return this;
    }
    

    double limit(double value)
    {
        if (this.minimum_GDTurret == this.maximum_GDTurret) {
            return GDTurret::degrees(value);
        }
        if (this.minimum_GDTurret < this.maximum_GDTurret) {
            return Math::max(this.minimum_GDTurret, Math::min(this.maximum_GDTurret, value));
        }
        return value;
    }
    

    double target(GDObject@ anyType, double x, double y)
    {
        double direction = Math::toDegrees(Math::atan2(y - double(anyType.Y()), x - double(anyType.X())));
        return this.origin_GDTurret + GDTurret::degrees(direction - this.origin_GDTurret);
    }
    

    double angle()
    {
        return this.angle_GDTurret;
    }
    

    bool moving()
    {
        return this.moved_GDTurret;
    }
    

    void moveClockwise()
    {
        this.clockwise_GDTurret = true;
    }
    

    void moveCounterClockwise()
    {
        this.counterClockwise_GDTurret = true;
    }
    

    void moveToward(GDObject@ anyType, double x, double y, double margin)
    {
        double target = this.target(anyType, x, y);
        if (this.minimum_GDTurret < this.maximum_GDTurret) {
            if (target + margin < this.angle_GDTurret) {
                this.moveCounterClockwise();
            }
            if (this.angle_GDTurret < target - margin) {
                this.moveClockwise();
            }
        } else if (this.minimum_GDTurret == this.maximum_GDTurret) {
            if (GDTurret::degrees(180.0 + target - this.angle_GDTurret) < 180.0 - margin) {
                this.moveCounterClockwise();
            }
            if (GDTurret::degrees(180.0 + this.angle_GDTurret - target) < 180.0 - margin) {
                this.moveClockwise();
            }
        }
    }
    

    void aimToward(GDGameLayer@ layer, double x, double y)
    {
        this.aim(layer, this.target(layer.gdObject, x, y));
    }
    

    void aim(GDGameLayer@ layer, double value)
    {
        this.angle_GDTurret = this.limit(value);
        if (this.rotate_GDTurret) {
            layer.gdObject.setAngle(int16(jdoubleToInt(this.angle_GDTurret)), layer);
        }
    }
    

    void step(GDGameLayer@ layer, int64 elapsedMillis)
    {
        double seconds = double(elapsedMillis) / 1000.0;
        if (this.clockwise_GDTurret == this.counterClockwise_GDTurret) {
            if (0.0 < this.speed_GDTurret) {
                this.speed_GDTurret = Math::max(0, this.speed_GDTurret - this.deceleration_GDTurret * seconds);
            } else if (this.speed_GDTurret < 0.0) {
                this.speed_GDTurret = Math::min(0, this.speed_GDTurret + this.deceleration_GDTurret * seconds);
            }
        } else {
            this.speed_GDTurret += ((this.clockwise_GDTurret ? this.acceleration_GDTurret : -this.acceleration_GDTurret)) * seconds;
            this.speed_GDTurret = Math::max(-this.speedMax_GDTurret, Math::min(this.speedMax_GDTurret, this.speed_GDTurret));
        }
        this.aim(layer, this.angle_GDTurret + this.speed_GDTurret * seconds);
        this.moved_GDTurret = this.speed_GDTurret != 0.0;
        this.clockwise_GDTurret = false;
        this.counterClockwise_GDTurret = false;
    }
}

namespace GDTurret
{
    

    double degrees(double value)
    {
        return value - 360.0 * Math::floor(value / 360.0);
    }
}

