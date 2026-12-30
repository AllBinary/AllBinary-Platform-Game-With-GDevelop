// Generated Code Do Not Modify
// package org.allbinary.game.layout

// Per-instance aiming and post-event movement from the Turret behavior. 
::GDTurret <- class(::JObject) {
    static jclassname = "GDTurret";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    name = null;
    minimum = 0.0;
    maximum = 0.0;
    speedMax = 0.0;
    acceleration = 0.0;
    deceleration = 0.0;
    rotate = false;
    origin = 0.0;
    angle = 0.0;
    speed = 0.0;
    clockwise = false;
    counterClockwise = false;
    moved = false;

    function initFields_GDTurret() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_GDTurret_7(name, minimum, maximum, speedMax, acceleration, deceleration, rotate) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDTurret();
        this.name = name;
        this.minimum = minimum;
        this.maximum = maximum;
        this.speedMax = speedMax;
        this.acceleration = acceleration;
        this.deceleration = deceleration;
        this.rotate = rotate;
        this.angle = this.limit_1((((minimum + maximum)) / (2.0).tofloat()));
        this.origin = ((((minimum + maximum)) / (2.0).tofloat()) - 180.0);
        return this;
    }
    

    function degrees_1(value) {
        return (value - (360.0 * ::Math.floor_1((value / (360.0).tofloat()))));
    }
    

    function limit_1(value) {
        if ((this.minimum == this.maximum)) {
            return ::GDTurret.degrees_1(value);
        }
        if ((this.minimum < this.maximum)) {
            return ::Math.max_2(this.minimum, ::Math.min_2(this.maximum, value));
        }
        return value;
    }
    

    function target_3(anyType, x, y) {
        local direction = ::Math.toDegrees_1(::Math.atan2_2((y - (anyType.Y_0()).tofloat()), (x - (anyType.X_0()).tofloat())));
        return (this.origin + ::GDTurret.degrees_1((direction - this.origin)));
    }
    

    function angle_0() {
        return this.angle;
    }
    

    function moving_0() {
        return this.moved;
    }
    

    function moveClockwise_0() {
        this.clockwise = true;
    }
    

    function moveCounterClockwise_0() {
        this.counterClockwise = true;
    }
    

    function moveToward_4(anyType, x, y, margin) {
        local target = this.target_3(anyType, x, y);
        if ((this.minimum < this.maximum)) {
            if ((this.angle > (target + margin))) {
                this.moveCounterClockwise_0();
            }
            if ((this.angle < (target - margin))) {
                this.moveClockwise_0();
            }
        } else if ((this.minimum == this.maximum)) {
            if ((::GDTurret.degrees_1(((180.0 + target) - this.angle)) < (180.0 - margin))) {
                this.moveCounterClockwise_0();
            }
            if ((::GDTurret.degrees_1(((180.0 + this.angle) - target)) < (180.0 - margin))) {
                this.moveClockwise_0();
            }
        }
    }
    

    function aimToward_3(layer, x, y) {
        this.aim_2(layer, this.target_3(layer.gdObject, x, y));
    }
    

    function aim_2(layer, value) {
        this.angle = this.limit_1(value);
        if (this.rotate) {
            layer.gdObject.setAngle_2(::jshort(::jd2i(this.angle)), layer);
        }
    }
    

    function step_2(layer, elapsedMillis) {
        local seconds = (((elapsedMillis).tofloat()).tofloat() / 1000.0);
        if ((this.clockwise == this.counterClockwise)) {
            if ((this.speed > 0.0)) {
                this.speed = ::Math.max_2(0, (this.speed - (this.deceleration * seconds)));
            } else if ((this.speed < 0.0)) {
                this.speed = ::Math.min_2(0, (this.speed + (this.deceleration * seconds)));
            }
        } else {
            this.speed = (this.speed + (((this.clockwise ? this.acceleration : -this.acceleration)) * seconds));
            this.speed = ::Math.max_2(-this.speedMax, ::Math.min_2(this.speedMax, this.speed));
        }
        this.aim_2(layer, (this.angle + (this.speed * seconds)));
        this.moved = (this.speed != 0.0);
        this.clockwise = false;
        this.counterClockwise = false;
    }
}


