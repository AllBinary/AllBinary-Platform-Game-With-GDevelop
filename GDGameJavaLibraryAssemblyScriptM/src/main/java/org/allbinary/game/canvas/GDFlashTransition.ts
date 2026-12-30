// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.Arrays
// import javax.microedition.lcdui.Graphics

// The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
@global export class GDFlashTransition extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDFlashTransition";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDFlashTransition.jclinitDone) return;
        const jsaved = JThrowable.take(); GDFlashTransition.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDFlashTransition.jclinitDone = true;
        GDFlashTransition.jclinit_NONE(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_NONE: StaticArray<GDFlashTransition | null> | null = null;
    static get NONE(): StaticArray<GDFlashTransition | null> | null {
        GDFlashTransition.jclinit();
        return GDFlashTransition.jv_NONE;
    }
    static set NONE(value: StaticArray<GDFlashTransition | null> | null) {
        GDFlashTransition.jclinit();
        GDFlashTransition.jv_NONE = value;
    }
    static jclinit_NONE(): void {
        GDFlashTransition.jv_NONE = new StaticArray<GDFlashTransition | null>(0);
    }
    clock: GDInstructionState | null = null;
    start: i64 = 0;
    duration: i64 = 0;
    color: i32 = 0;
    opacity: i32 = 0;
    type: string | null = null;
    direction: string | null = null;
    row: StaticArray<i32> | null = null;

    jfields_GDFlashTransition(): void {
    
    
    
    
    
    
    
    this.row = new StaticArray<i32>(0);
    }
    

    jinit_GDFlashTransition_6(clock: GDInstructionState | null, color: i32, seconds: f64, type: string | null, direction: string | null, opacity: i32): GDFlashTransition {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDFlashTransition();
        this.clock = clock;
        { const jt = clock!.sceneTime(); if (JThrowable.pending !== null) return this; this.start = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = JMath.max((<i64>0), JMath.round(seconds * 1000.0)); if (JThrowable.pending !== null) return this; this.duration = jt; }; if (JThrowable.pending !== null) return this;
        this.color = color & 0xffffff;
        { const jt = (opacity <= 0 ? 255 : JMath.min(255, opacity)); if (JThrowable.pending !== null) return this; this.opacity = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = (JString.isEmpty0(type) ? "Flash" : type); if (JThrowable.pending !== null) return this; this.type = jt; }; if (JThrowable.pending !== null) return this;
        this.direction = direction;
        return this;
    }
    

    ended(): bool {
        if (JThrowable.pending !== null) return false;
        return this.clock!.sceneTime() - this.start >= this.duration;
    }
    

    progress(): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let elapsed: i64 = JMath.max((<i64>0), this.clock!.sceneTime() - this.start); if (JThrowable.pending !== null) return 0.0;
        let t: f64 = (this.duration == (<i64>0) ? 1 : JMath.min(1.0, (<f64>(elapsed)) / (<f64>(this.duration)))); if (JThrowable.pending !== null) return 0.0;
        if (JString.equals1(this.direction, "Backward")) { if (JThrowable.pending !== null) return 0.0;
            return 1.0 - t;
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.equals1(this.direction, "Both")) { if (JThrowable.pending !== null) return 0.0;
            return JMath.min(2.0 * t, 2.0 * (1.0 - t));
        } if (JThrowable.pending !== null) return 0.0;
        return t;
    }
    

    paint(graphics: Graphics | null): void {
        if (JThrowable.pending !== null) return;
        let progress: f64 = this.progress(); if (JThrowable.pending !== null) return;
        if (progress <= 0.0) {
            return;
        }
        let left: i32 = graphics!.getClipX(); if (JThrowable.pending !== null) return;
        let top: i32 = graphics!.getClipY(); if (JThrowable.pending !== null) return;
        let width: i32 = graphics!.getClipWidth(); if (JThrowable.pending !== null) return;
        let height: i32 = graphics!.getClipHeight(); if (JThrowable.pending !== null) return;
        if (width <= 0 || height <= 0) {
            return;
        }
        let alpha: i32 = (JString.equals1(this.type, "Flash") ? (<i32>(JMath.round(progress * (<f64>(this.opacity))))) : this.opacity); if (JThrowable.pending !== null) return;
        if (alpha == 0) {
            return;
        }
        let w: i32 = (JString.equals1(this.type, "Horizontal") ? (<i32>(JMath.round(progress * (<f64>(width))))) : width); if (JThrowable.pending !== null) return;
        let h: i32 = (JString.equals1(this.type, "Vertical") ? (<i32>(JMath.round(progress * (<f64>(height))))) : height); if (JThrowable.pending !== null) return;
        if (w == 0 || h == 0) {
            return;
        }
        let circle: bool = JString.equals1(this.type, "Circular") && progress < 1.0; if (JThrowable.pending !== null) return;
        let radius: i32 = JMath.toInt(JMath.ceil((JMath.hypot(width, height) * 0.5 + 1.0) * progress)); if (JThrowable.pending !== null) return;
        if (alpha == 255) {
            let original: i32 = graphics!.getColor(); if (JThrowable.pending !== null) return;
            { do {
                graphics!.setColor((<i32><u32>0xff000000) | this.color); if (JThrowable.pending !== null) break;
                if (circle) {
                    graphics!.fillArc(left + width / 2 - radius, top + height / 2 - radius, radius * 2, radius * 2, 0, 360); if (JThrowable.pending !== null) break;
                } else {
                    graphics!.fillRect(left, top, w, h); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } while (false);
            { const jfin_N82752 = JThrowable.take();
                graphics!.setColor(original); if (JThrowable.pending !== null) return; if (JThrowable.pending === null) JThrowable.pending = jfin_N82752;
            } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) return; }
            return;
        } if (JThrowable.pending !== null) return;
        if (this.row!.length < w) {
            this.row = new StaticArray<i32>(w);
        }
        JArrays.fill(this.row, (alpha << 24) | this.color); if (JThrowable.pending !== null) return;
        for (let y: i32 = 0; y < h; y++) {
            let inset: i32 = 0;
            if (circle) {
                let dy: i32 = y - height / 2; if (JThrowable.pending !== null) return;
                if (JMath.abs(dy) >= radius) { if (JThrowable.pending !== null) return;
                    continue;
                } if (JThrowable.pending !== null) return;
                let half: i32 = JMath.toInt(JMath.sqrt((<f64>(radius)) * (<f64>(radius)) - (<f64>(dy)) * (<f64>(dy)))); if (JThrowable.pending !== null) return;
                { const jt = JMath.max(0, width / 2 - half); if (JThrowable.pending !== null) return; inset = jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            graphics!.drawRGB(this.row, 0, w, left + inset, top + y, w - 2 * inset, 1, true); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

