// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
@global export class GDPlatformerTrajectory extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDPlatformerTrajectory";
    }
    

    jinit_GDPlatformerTrajectory_0(): GDPlatformerTrajectory {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        return this;
    }
    

    static jumpY(time: f64, sustain: f64, speed: f64, gravity: f64, maxFall: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (gravity <= 0.0) {
            return -speed * time;
        }
        let fallTime: f64 = JMath.min(time, maxFall / gravity); if (JThrowable.pending !== null) return 0.0;
        let falling: f64 = gravity * fallTime * fallTime / 2.0 + maxFall * (time - fallTime); if (JThrowable.pending !== null) return 0.0;
        let held: f64 = JMath.min(time, sustain); if (JThrowable.pending !== null) return 0.0;
        let decay: f64 = JMath.min(time - held, speed / gravity); if (JThrowable.pending !== null) return 0.0;
        return falling - speed * (held + decay) + gravity * decay * decay / 2.0;
    }
    

    static peakTime(sustain: f64, speed: f64, gravity: f64, maxFall: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (gravity <= 0.0) {
            return 0.0;
        }
        if (speed <= JMath.min(maxFall, gravity * sustain)) { if (JThrowable.pending !== null) return 0.0;
            return speed / gravity;
        } if (JThrowable.pending !== null) return 0.0;
        let peak: f64 = (sustain + speed / gravity) / 2.0; if (JThrowable.pending !== null) return 0.0;
        if (peak <= maxFall / gravity) { if (JThrowable.pending !== null) return 0.0;
            return peak;
        } if (JThrowable.pending !== null) return 0.0;
        return sustain + (speed - maxFall) / gravity;
    }
    

    static speedForHeight(height: f64, sustain: f64, gravity: f64, maxFall: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (gravity <= 0.0) {
            return 0.0;
        }
        let energy: f64 = 2 * JMath.abs(height) * gravity; if (JThrowable.pending !== null) return 0.0;
        let heldSpeed: f64 = JMath.sqrt(energy); if (JThrowable.pending !== null) return 0.0;
        let change: f64 = gravity * sustain;
        if (heldSpeed <= JMath.min(change, maxFall)) { if (JThrowable.pending !== null) return 0.0;
            return heldSpeed;
        } if (JThrowable.pending !== null) return 0.0;
        let common: f64 = JMath.sqrt(2.0 * (change * change + energy)); if (JThrowable.pending !== null) return 0.0;
        if (common <= 2.0 * maxFall) {
            return common - change;
        }
        return maxFall - change + JMath.sqrt(JMath.max(0, change * change + energy - maxFall * maxFall));
    }
    

    static crossingTime(y: f64, descending: bool, sustain: f64, speed: f64, gravity: f64, maxFall: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (gravity <= 0.0 || maxFall <= 0.0) {
            return 0.0;
        }
        let peak: f64 = GDPlatformerTrajectory.peakTime(sustain, speed, gravity, maxFall); if (JThrowable.pending !== null) return 0.0;
        if (y <= GDPlatformerTrajectory.jumpY(peak, sustain, speed, gravity, maxFall)) { if (JThrowable.pending !== null) return 0.0;
            return peak;
        } if (JThrowable.pending !== null) return 0.0;
        if (!descending && y >= 0.0) {
            return 0.0;
        }
        let left: f64 = (descending ? peak : 0);
        let right: f64 = (descending ? JMath.max(sustain + speed / gravity, maxFall / gravity) : peak); if (JThrowable.pending !== null) return 0.0;
        if (descending) {
            let terminalY: f64 = GDPlatformerTrajectory.jumpY(right, sustain, speed, gravity, maxFall); if (JThrowable.pending !== null) return 0.0;
            if (y >= terminalY) {
                return right + (y - terminalY) / maxFall;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        for (let i: i32 = 0; i < 48; i++) {
            let middle: f64 = (left + right) / 2.0; if (JThrowable.pending !== null) return 0.0;
            if ((GDPlatformerTrajectory.jumpY(middle, sustain, speed, gravity, maxFall) < y) == descending) { if (JThrowable.pending !== null) return 0.0;
                left = middle;
            } else { if (JThrowable.pending !== null) return 0.0;
                right = middle;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return (left + right) / 2.0;
    }
}

