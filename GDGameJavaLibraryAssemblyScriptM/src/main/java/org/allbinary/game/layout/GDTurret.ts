// Generated Code Do Not Modify
// package org.allbinary.game.layout
// import org.allbinary.game.layer.GDGameLayer

// Per-instance aiming and post-event movement from the Turret behavior. 
@global export class GDTurret extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.GDTurret";
    }
    name: string | null = null;
    minimum: f64 = 0.0;
    maximum: f64 = 0.0;
    speedMax: f64 = 0.0;
    acceleration: f64 = 0.0;
    deceleration: f64 = 0.0;
    rotate: bool = false;
    origin: f64 = 0.0;
    angle_f: f64 = 0.0;
    speed: f64 = 0.0;
    clockwise: bool = false;
    counterClockwise: bool = false;
    moved: bool = false;

    jfields_GDTurret(): void {
    
    
    
    
    
    
    
    
    
    this.speed = 0.0;
    this.clockwise = false;
    this.counterClockwise = false;
    this.moved = false;
    }
    

    jinit_GDTurret_7(name: string | null, minimum: f64, maximum: f64, speedMax: f64, acceleration: f64, deceleration: f64, rotate: bool): GDTurret {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDTurret();
        this.name = name;
        this.minimum = minimum;
        this.maximum = maximum;
        this.speedMax = speedMax;
        this.acceleration = acceleration;
        this.deceleration = deceleration;
        this.rotate = rotate;
        { const jt = this.limit((minimum + maximum) / 2.0); if (JThrowable.pending !== null) return this; this.angle_f = jt; }; if (JThrowable.pending !== null) return this;
        this.origin = (minimum + maximum) / 2.0 - 180.0; if (JThrowable.pending !== null) return this;
        return this;
    }
    

    static degrees(value: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return value - 360.0 * JMath.floor(value / 360.0);
    }
    

    limit(value: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (this.minimum == this.maximum) {
            return GDTurret.degrees(value);
        } if (JThrowable.pending !== null) return 0.0;
        if (this.minimum < this.maximum) {
            return JMath.max(this.minimum, JMath.min(this.maximum, value));
        } if (JThrowable.pending !== null) return 0.0;
        return value;
    }
    

    target(anyType: GDObject | null, x: f64, y: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let direction: f64 = JMath.toDegrees(JMath.atan2(y - (<f64>((<f64>(anyType!.Y())))), x - (<f64>((<f64>(anyType!.X())))))); if (JThrowable.pending !== null) return 0.0;
        return this.origin + GDTurret.degrees(direction - this.origin);
    }
    

    angle(): f64 {
        return this.angle_f;
    }
    

    moving(): bool {
        return this.moved;
    }
    

    moveClockwise(): void {
        if (JThrowable.pending !== null) return;
        this.clockwise = true;
    }
    

    moveCounterClockwise(): void {
        if (JThrowable.pending !== null) return;
        this.counterClockwise = true;
    }
    

    moveToward(anyType: GDObject | null, x: f64, y: f64, margin: f64): void {
        if (JThrowable.pending !== null) return;
        let target: f64 = this.target(anyType, x, y); if (JThrowable.pending !== null) return;
        if (this.minimum < this.maximum) {
            if (this.angle_f > target + margin) {
                this.moveCounterClockwise(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (this.angle_f < target - margin) {
                this.moveClockwise(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } else if (this.minimum == this.maximum) {
            if (GDTurret.degrees(180.0 + target - this.angle_f) < 180.0 - margin) { if (JThrowable.pending !== null) return;
                this.moveCounterClockwise(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (GDTurret.degrees(180.0 + this.angle_f - target) < 180.0 - margin) { if (JThrowable.pending !== null) return;
                this.moveClockwise(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    aimToward(layer: GDGameLayer | null, x: f64, y: f64): void {
        if (JThrowable.pending !== null) return;
        this.aim(layer, this.target(layer!.gdObject, x, y)); if (JThrowable.pending !== null) return;
    }
    

    aim(layer: GDGameLayer | null, value: f64): void {
        if (JThrowable.pending !== null) return;
        { const jt = this.limit(value); if (JThrowable.pending !== null) return; this.angle_f = jt; }; if (JThrowable.pending !== null) return;
        if (this.rotate) {
            layer!.gdObject!.setAngle_2((<i16>JMath.toInt(this.angle_f)), layer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    step(layer: GDGameLayer | null, elapsedMillis: i64): void {
        if (JThrowable.pending !== null) return;
        let seconds: f64 = (<f64>(elapsedMillis)) / 1000.0; if (JThrowable.pending !== null) return;
        if (this.clockwise == this.counterClockwise) {
            if (this.speed > 0.0) {
                { const jt = JMath.max(0, this.speed - this.deceleration * seconds); if (JThrowable.pending !== null) return; this.speed = jt; }; if (JThrowable.pending !== null) return;
            } else if (this.speed < 0.0) {
                { const jt = JMath.min(0, this.speed + this.deceleration * seconds); if (JThrowable.pending !== null) return; this.speed = jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } else {
            this.speed += ((this.clockwise ? this.acceleration : -this.acceleration)) * seconds;
            { const jt = JMath.max(-this.speedMax, JMath.min(this.speedMax, this.speed)); if (JThrowable.pending !== null) return; this.speed = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.aim(layer, this.angle_f + this.speed * seconds); if (JThrowable.pending !== null) return;
        this.moved = this.speed != 0.0;
        this.clockwise = false;
        this.counterClockwise = false;
    }
}

