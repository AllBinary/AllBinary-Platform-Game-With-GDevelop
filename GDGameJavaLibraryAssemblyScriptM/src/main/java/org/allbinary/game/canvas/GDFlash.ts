// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.graphics.color.BasicColor

// One running flash per behavior and object, advanced in layer time. 
@global export class GDFlash extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDFlash";
    }
    kind: string | null = null;
    halfPeriod: f64 = 0.0;
    elapsed: i64 = 0;
    duration: i64 = 0;
    running_f: bool = false;
    original: bool = false;
    opacity: f32 = 0.0;
    target: f64 = 0.0;
    color: BasicColor | null = null;
    tint: BasicColor | null = null;
    effect: string | null = null;

    jfields_GDFlash(): void {
    
    
    this.elapsed = 0;
    this.duration = 0;
    this.running_f = false;
    this.original = false;
    this.opacity = 0.0;
    this.target = 0.0;
    this.color = null;
    this.tint = null;
    this.effect = "";
    }
    

    jinit_GDFlash_2(kind: string | null, period: f64): GDFlash {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDFlash();
        this.kind = kind;
        this.halfPeriod = period;
        return this;
    }
    

    running(): bool {
        return this.running_f;
    }
    

    period_0(): f64 {
        return this.halfPeriod;
    }
    

    period_1(seconds: f64): void {
        if (JThrowable.pending !== null) return;
        { const jt = JMath.max(0.001, seconds); if (JThrowable.pending !== null) return; this.halfPeriod = jt; }; if (JThrowable.pending !== null) return;
    }
    

    start(layer: GDGameLayer | null, state: GDInstructionState | null, seconds: f64, tint: BasicColor | null, target: f64, effect: string | null): void {
        if (JThrowable.pending !== null) return;
        if (this.running_f && !JString.equals1(this.effect, effect)) { if (JThrowable.pending !== null) return;
            this.stop(layer, state); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (!this.running_f) {
            this.color = layer!.gdObject!.basicColor;
            this.opacity = layer!.gdObject!.opacity;
            { const jt = (JString.equals1(this.kind, "FlashEffect") ? JBoolean.parseBoolean(jnp(state!.effects(layer)).getOrDefault(effect, "false")) : layer!.isVisible()); if (JThrowable.pending !== null) return; this.original = jt; }; if (JThrowable.pending !== null) return;
            this.running_f = true;
            this.elapsed = (<i64>0);
        } if (JThrowable.pending !== null) return;
        this.tint = tint;
        this.effect = effect;
        { const jt = JMath.max(0, JMath.min(255, target)); if (JThrowable.pending !== null) return; this.target = jt; }; if (JThrowable.pending !== null) return;
        { const jt = (seconds > 0.0 ? this.elapsed + JMath.max((<i64>1), JMath.round(seconds * 1000.0)) : 0); if (JThrowable.pending !== null) return; this.duration = jt; }; if (JThrowable.pending !== null) return;
        this.step(layer, state, 0); if (JThrowable.pending !== null) return;
    }
    

    stop(layer: GDGameLayer | null, state: GDInstructionState | null): void {
        if (JThrowable.pending !== null) return;
        if (this.running_f) {
            this.running_f = false;
            this.apply(layer, state, false, 0); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    step(layer: GDGameLayer | null, state: GDInstructionState | null, delta: i64): void {
        if (JThrowable.pending !== null) return;
        if (!this.running_f) {
            return;
        }
        this.elapsed += delta;
        if (this.duration > (<i64>0) && this.elapsed >= this.duration) {
            this.stop(layer, state); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let phase: f64 = this.elapsed / JMath.max(1.0, 1000.0 * this.halfPeriod) % 2; if (JThrowable.pending !== null) return;
        let t: f64 = (phase <= 1.0 ? phase : 2.0 - phase);
        let ease: f64 = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t));
        this.apply(layer, state, phase < 1.0, ease); if (JThrowable.pending !== null) return;
    }
    

    apply(layer: GDGameLayer | null, state: GDInstructionState | null, on: bool, ease: f64): void {
        if (JThrowable.pending !== null) return;
        switch (this.kind) {
            case "Flash":
                layer!.setVisible(on != this.original); if (JThrowable.pending !== null) return;
                break;
            case "FlashColor":
                layer!.gdObject!.basicColor = (on ? this.tint : this.color);
                layer!.setBasicColor(layer!.gdObject!.basicColor); if (JThrowable.pending !== null) return;
                break;
            case "FlashOpacity":
                layer!.gdObject!.opacity = (<f32>(((<f64>(this.opacity)) + (this.target - (<f64>(this.opacity))) * ease)));
                layer!.updateGDObject(0); if (JThrowable.pending !== null) return;
                break;
            case "FlashEffect":
                jnp(state!.effects(layer)).put(this.effect, JBoolean.toString1(on != this.original)); if (JThrowable.pending !== null) return;
                break;
        } if (JThrowable.pending !== null) return;
    }
}

