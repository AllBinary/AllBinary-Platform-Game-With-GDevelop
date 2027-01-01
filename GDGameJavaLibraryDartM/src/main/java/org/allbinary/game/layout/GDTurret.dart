// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layout

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';

// Per-instance aiming and post-event movement from the Turret behavior. 
class GDTurret {
    dynamic name;
    double minimum = 0.0;
    double maximum = 0.0;
    double speedMax = 0.0;
    double acceleration = 0.0;
    double deceleration = 0.0;
    bool rotate = false;
    double origin = 0.0;
    double angle_jfield = 0.0;
    double speed = 0.0;
    bool clockwise = false;
    bool counterClockwise = false;
    bool moved = false;

    // Java field initializers run after the base constructor
    void initFieldsGDTurret() {
    
    
    
    
    
    
    
    
    
    this.speed = 0.0;
    this.clockwise = false;
    this.counterClockwise = false;
    this.moved = false;
    }
    

    GDTurret(String name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate) {
        this.initFieldsGDTurret();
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
    

    static double degrees(double value) {
        return value - 360.0 * JMath.floor(value / 360.0);
    }
    

    double limit(double value) {
        if (this.minimum == this.maximum) {
            return GDTurret.degrees(value);
        }
        if (this.minimum < this.maximum) {
            return JMath.maxDouble(this.minimum, JMath.minDouble(this.maximum, value));
        }
        return value;
    }
    

    double target(GDObject anyType, double x, double y) {
        final double direction = JMath.toDegrees(JMath.atan2(y - (anyType.Y()).toDouble(), x - (anyType.X()).toDouble()));
        return this.origin + GDTurret.degrees(direction - this.origin);
    }
    

    double angle() {
        return this.angle_jfield;
    }
    

    bool moving() {
        return this.moved;
    }
    

    void moveClockwise() {
        this.clockwise = true;
    }
    

    void moveCounterClockwise() {
        this.counterClockwise = true;
    }
    

    void moveToward(GDObject anyType, double x, double y, double margin) {
        final double target = this.target(anyType, x, y);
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
    

    void aimToward(dynamic layer, double x, double y) {
        this.aim(layer, this.target(layer.gdObject, x, y));
    }
    

    void aim(dynamic layer, double value) {
        this.angle_jfield = this.limit(value);
        if (this.rotate) {
            layer.gdObject.setAngle(jshort(JMath.toInt32(this.angle_jfield)), layer);
        }
    }
    

    void step(GDGameLayer layer, int elapsedMillis) {
        final double seconds = (elapsedMillis).toDouble() / 1000.0;
        if (this.clockwise == this.counterClockwise) {
            if (this.speed > 0.0) {
                this.speed = JMath.maxDouble(0.0, this.speed - this.deceleration * seconds);
            } else if (this.speed < 0.0) {
                this.speed = JMath.minDouble(0.0, this.speed + this.deceleration * seconds);
            }
        } else {
            this.speed += ((this.clockwise ? this.acceleration : -this.acceleration)) * seconds;
            this.speed = JMath.maxDouble(-this.speedMax, JMath.minDouble(this.speedMax, this.speed));
        }
        this.aim(layer, this.angle_jfield + this.speed * seconds);
        this.moved = this.speed != 0.0;
        this.clockwise = false;
        this.counterClockwise = false;
    }
}

