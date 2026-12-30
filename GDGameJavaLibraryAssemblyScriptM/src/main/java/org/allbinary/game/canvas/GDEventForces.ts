// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.WeakHashMap
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject
// import org.allbinary.util.BasicArrayList

// Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
@global export class GDEventForces extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDEventForces";
    }
    motions: JWeakHashMap | null = null;

    jfields_GDEventForces(): void {
    this.motions = new JWeakHashMap().jinit_JWeakHashMap_0();
    }

    jinit_GDEventForces_0(): GDEventForces {
        super.jinit_JObject_0();
        this.jfields_GDEventForces();
        return this;
    }
    

    setVelocity(layer: GDGameLayer | null, x: f64, y: f64): void {
        if (JThrowable.pending !== null) return;
        let motion: Motion | null = new Motion().jinit_Motion_0(); if (JThrowable.pending !== null) return;
        motion!.vx = x;
        motion!.vy = y;
        this.motions!.put(layer!.gdObject, motion); if (JThrowable.pending !== null) return;
    }
    

    add(layer: GDGameLayer | null, degrees: f64, speed: f64): void {
        if (JThrowable.pending !== null) return;
        if (!this.motions!.containsKey(layer!.gdObject)) { if (JThrowable.pending !== null) return;
            this.motions!.put(layer!.gdObject, new Motion().jinit_Motion_0()); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let motion: Motion | null = changetype<Motion | null>(this.motions!.get(layer!.gdObject)); if (JThrowable.pending !== null) return;
        { const jo = motion; const jl = jo!.vx; const jt = JMath.cos(JMath.toRadians(degrees)) * speed; if (JThrowable.pending !== null) return; jo!.vx = jl + jt; }; if (JThrowable.pending !== null) return;
        { const jo = motion; const jl = jo!.vy; const jt = JMath.sin(JMath.toRadians(degrees)) * speed; if (JThrowable.pending !== null) return; jo!.vy = jl + jt; }; if (JThrowable.pending !== null) return;
    }
    

    speed(layer: GDGameLayer | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (!this.motions!.containsKey(layer!.gdObject)) { if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        let motion: Motion | null = changetype<Motion | null>(this.motions!.get(layer!.gdObject)); if (JThrowable.pending !== null) return 0.0;
        return JMath.hypot(motion!.vx, motion!.vy);
    }
    

    angle(layer: GDGameLayer | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (!this.motions!.containsKey(layer!.gdObject)) { if (JThrowable.pending !== null) return 0.0;
            return (<f64>(layer!.gdObject!.ForceAngle()));
        } if (JThrowable.pending !== null) return 0.0;
        let motion: Motion | null = changetype<Motion | null>(this.motions!.get(layer!.gdObject)); if (JThrowable.pending !== null) return 0.0;
        return (360.0 + JMath.toDegrees(JMath.atan2(motion!.vy, motion!.vx))) % 360.0;
    }
    

    reflectNormal(layer: GDGameLayer | null, nx: f64, ny: f64): void {
        if (JThrowable.pending !== null) return;
        if (!this.motions!.containsKey(layer!.gdObject)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let motion: Motion | null = changetype<Motion | null>(this.motions!.get(layer!.gdObject)); if (JThrowable.pending !== null) return;
        let dot: f64 = motion!.vx * nx + motion!.vy * ny;
        if (dot >= 0.0) {
            return;
        }
        motion!.vx -= 2.0 * dot * nx;
        motion!.vy -= 2.0 * dot * ny;
        motion!.xFraction = 0;
        motion!.yFraction = 0;
    }
    

    reflect(layer: GDGameLayer | null, horizontal: bool, sign: i32): void {
        if (JThrowable.pending !== null) return;
        if (!this.motions!.containsKey(layer!.gdObject)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let motion: Motion | null = changetype<Motion | null>(this.motions!.get(layer!.gdObject)); if (JThrowable.pending !== null) return;
        if (horizontal) {
            { const jo = motion; const jt = sign * JMath.abs(motion!.vx); if (JThrowable.pending !== null) return; jo!.vx = jt; }; if (JThrowable.pending !== null) return;
            motion!.xFraction = 0;
        } else {
            { const jo = motion; const jt = sign * JMath.abs(motion!.vy); if (JThrowable.pending !== null) return; jo!.vy = jt; }; if (JThrowable.pending !== null) return;
            motion!.yFraction = 0;
        } if (JThrowable.pending !== null) return;
    }
    

    stop(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        this.motions!.remove1(layer!.gdObject); if (JThrowable.pending !== null) return;
        layer!.StopForce(); if (JThrowable.pending !== null) return;
    }
    

    impulse(layer: GDGameLayer | null, degrees: f64, speed: f64, elapsed: i64): void {
        if (JThrowable.pending !== null) return;
        if (elapsed <= (<i64>0) || layer!.isDestroyed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (!this.motions!.containsKey(layer!.gdObject)) { if (JThrowable.pending !== null) return;
            this.motions!.put(layer!.gdObject, new Motion().jinit_Motion_0()); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let motion: Motion | null = changetype<Motion | null>(this.motions!.get(layer!.gdObject)); if (JThrowable.pending !== null) return;
        let distance: f64 = speed * (<f64>(elapsed)) / 1000.0; if (JThrowable.pending !== null) return;
        this.advance(layer, motion, JMath.cos(JMath.toRadians(degrees)) * distance, JMath.sin(JMath.toRadians(degrees)) * distance, elapsed); if (JThrowable.pending !== null) return;
    }
    

    component(layer: GDGameLayer | null, horizontal: bool, frame: i64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let motion: Motion | null = changetype<Motion | null>(this.motions!.get(layer!.gdObject)); if (JThrowable.pending !== null) return 0.0;
        if (motion == null) {
            return 0.0;
        }
        let base: f64 = (horizontal ? motion!.vx : motion!.vy);
        if (motion!.impulseFrame != frame) {
            return base;
        }
        return base + ((horizontal ? motion!.frameX : motion!.frameY));
    }
    

    impulseXY_4(layer: GDGameLayer | null, vx: f64, vy: f64, elapsed: i64): void {
        if (JThrowable.pending !== null) return;
        this.moveBy(layer, vx * (<f64>(elapsed)) / 1000.0, vy * (<f64>(elapsed)) / 1000.0, elapsed); if (JThrowable.pending !== null) return;
    }
    

    impulseXY_5(layer: GDGameLayer | null, vx: f64, vy: f64, elapsed: i64, frame: i64): void {
        if (JThrowable.pending !== null) return;
        this.impulseXY_4(layer, vx, vy, elapsed); if (JThrowable.pending !== null) return;
        let motion: Motion | null = changetype<Motion | null>(this.motions!.get(layer!.gdObject)); if (JThrowable.pending !== null) return;
        if (motion!.impulseFrame != frame) {
            motion!.frameX = 0;
            motion!.frameY = 0;
            motion!.impulseFrame = frame;
        }
        motion!.frameX += vx;
        motion!.frameY += vy;
    }
    

    moveBy(layer: GDGameLayer | null, dx: f64, dy: f64, elapsed: i64): void {
        if (JThrowable.pending !== null) return;
        if (!this.motions!.containsKey(layer!.gdObject)) { if (JThrowable.pending !== null) return;
            this.motions!.put(layer!.gdObject, new Motion().jinit_Motion_0()); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.advance(layer, this.motions!.get(layer!.gdObject), dx, dy, elapsed); if (JThrowable.pending !== null) return;
    }
    

    rotate(layer: GDGameLayer | null, degrees: f64): void {
        if (JThrowable.pending !== null) return;
        if (!this.motions!.containsKey(layer!.gdObject)) { if (JThrowable.pending !== null) return;
            this.motions!.put(layer!.gdObject, new Motion().jinit_Motion_0()); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let motion: Motion | null = changetype<Motion | null>(this.motions!.get(layer!.gdObject)); if (JThrowable.pending !== null) return;
        motion!.angleFraction += degrees;
        let turn: i32 = (<i32>(JMath.round(motion!.angleFraction))); if (JThrowable.pending !== null) return;
        motion!.angleFraction -= turn;
        if (turn != 0) {
            layer!.gdObject!.setAngle_2((<i16>(((<i32>((<i32>(layer!.gdObject!.Angle_0())))) + turn))), layer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    advance(layer: GDGameLayer | null, motion: Motion | null, x: f64, y: f64, elapsed: i64): void {
        if (JThrowable.pending !== null) return;
        motion!.xFraction += x;
        motion!.yFraction += y;
        let dx: i32 = (<i32>(JMath.round(motion!.xFraction))); if (JThrowable.pending !== null) return;
        let dy: i32 = (<i32>(JMath.round(motion!.yFraction))); if (JThrowable.pending !== null) return;
        motion!.xFraction -= dx;
        motion!.yFraction -= dy;
        layer!.setPosition(layer!.getXP() + dx, layer!.getYP() + dy, layer!.getZP()); if (JThrowable.pending !== null) return;
        layer!.updateGDObject(elapsed); if (JThrowable.pending !== null) return;
    }
    

    step(layers: BasicArrayList | null, elapsed: i64): void {
        if (JThrowable.pending !== null) return;
        if (elapsed <= (<i64>0)) {
            return;
        }
        for (let i: i32 = 0; (i < layers!.size()) && JThrowable.pending === null; i++) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.get(i)); if (JThrowable.pending !== null) return;
            if (!this.motions!.containsKey(layer!.gdObject) || layer!.isDestroyed()) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            let motion: Motion | null = changetype<Motion | null>(this.motions!.get(layer!.gdObject)); if (JThrowable.pending !== null) return;
            this.advance(layer, motion, motion!.vx * elapsed / 1000.0, motion!.vy * elapsed / 1000.0, elapsed); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.motions!.clear(); if (JThrowable.pending !== null) return;
    }
}

@global export class Motion extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Motion";
    }
    vx: f64 = 0.0;
    vy: f64 = 0.0;
    xFraction: f64 = 0.0;
    yFraction: f64 = 0.0;
    angleFraction: f64 = 0.0;
    impulseFrame: i64 = 0;
    frameX: f64 = 0.0;
    frameY: f64 = 0.0;

    jfields_Motion(): void {
        this.vx = 0.0;
        this.vy = 0.0;
        this.xFraction = 0.0;
        this.yFraction = 0.0;
        this.angleFraction = 0.0;
        this.impulseFrame = (<i64>(-1));
        this.frameX = 0.0;
        this.frameY = 0.0;
    }

    jinit_Motion_0(): Motion {
        super.jinit_JObject_0();
        this.jfields_Motion();
        return this;
    }
}

