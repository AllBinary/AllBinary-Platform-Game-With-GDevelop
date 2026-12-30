// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Clockwise phase follows the four edge durations, with a movable origin. 
@global export class GDRectanglePath extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDRectanglePath";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDRectanglePath.jclinitDone) return;
        const jsaved = JThrowable.take(); GDRectanglePath.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDRectanglePath.jclinitDone = true;
        GDRectanglePath.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDRectanglePath | null = null;
    static get EMPTY(): GDRectanglePath | null {
        GDRectanglePath.jclinit();
        return GDRectanglePath.jv_EMPTY;
    }
    static set EMPTY(value: GDRectanglePath | null) {
        GDRectanglePath.jclinit();
        GDRectanglePath.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDRectanglePath.jv_EMPTY = new GDRectanglePath().jinit_GDRectanglePath_0();
    }
    left: f64 = 0.0;
    right: f64 = 0.0;
    top: f64 = 0.0;
    bottom: f64 = 0.0;
    horizontal: f64 = 0.0;
    vertical: f64 = 0.0;
    progress: f64 = 0.0;
    easing: string | null = null;
    previousX: i32 = 0;
    previousY: i32 = 0;
    clockwise: bool = false;

    jfields_GDRectanglePath(): void {
    
    
    
    
    
    
    this.progress = 0.0;
    this.easing = "";
    
    
    
    }
    

    jinit_GDRectanglePath_0(): GDRectanglePath {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDRectanglePath();
        return this;
    }
    

    jinit_GDRectanglePath_8(layer: GDGameLayer | null, width: f64, height: f64, horizontal: f64, vertical: f64, clockwise: bool, corner: string | null, easing: string | null): GDRectanglePath {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDRectanglePath();
        { const jt = layer!.getXP(); if (JThrowable.pending !== null) return this; this.previousX = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = layer!.getYP(); if (JThrowable.pending !== null) return this; this.previousY = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.previousX - ((JString.contains1(corner, "right") ? width : 0)); if (JThrowable.pending !== null) return this; this.left = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.previousY - ((JString.startsWith1(corner, "Bottom") ? height : 0)); if (JThrowable.pending !== null) return this; this.top = jt; }; if (JThrowable.pending !== null) return this;
        this.right = this.left + width;
        this.bottom = this.top + height;
        { const jt = JMath.max(0.001, horizontal); if (JThrowable.pending !== null) return this; this.horizontal = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = JMath.max(0.001, vertical); if (JThrowable.pending !== null) return this; this.vertical = jt; }; if (JThrowable.pending !== null) return this;
        this.clockwise = clockwise;
        this.easing = easing;
        this.corner(corner); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    duration(): f64 {
        return 2.0 * (this.horizontal + this.vertical);
    }
    

    nearestCorner(x: f64, y: f64): void {
        if (JThrowable.pending !== null) return;
        let rightSide: bool = JMath.abs(this.right - x) < JMath.abs(this.left - x); if (JThrowable.pending !== null) return;
        let bottomSide: bool = JMath.abs(this.bottom - y) < JMath.abs(this.top - y); if (JThrowable.pending !== null) return;
        if (bottomSide) {
            this.corner((rightSide ? "Bottom-right corner" : "Bottom-left corner")); if (JThrowable.pending !== null) return;
        } else {
            this.corner((rightSide ? "Top-right corner" : "Top-left corner")); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    corner(corner: string | null): void {
        if (JThrowable.pending !== null) return;
        switch (corner) {
            case "Top-right corner":
                { const jt = this.horizontal / this.duration(); if (JThrowable.pending !== null) return; this.progress = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "Bottom-right corner":
                this.progress = 0.5;
                break;
            case "Bottom-left corner":
                { const jt = 0.5 + this.horizontal / this.duration(); if (JThrowable.pending !== null) return; this.progress = jt; }; if (JThrowable.pending !== null) return;
                break;
            default:
                this.progress = 0.0;
        } if (JThrowable.pending !== null) return;
    }
    

    edge(): i32 {
        if (JThrowable.pending !== null) return 0;
        let t: f64 = this.progress * this.duration(); if (JThrowable.pending !== null) return 0;
        if (t < this.horizontal) {
            return 0;
        }
        if (t < this.horizontal + this.vertical) {
            return 1;
        }
        if (t < 2.0 * this.horizontal + this.vertical) {
            return 2;
        }
        return 3;
    }
    

    matches(condition: string | null): bool {
        if (JThrowable.pending !== null) return false;
        let edge: i32 = this.edge(); if (JThrowable.pending !== null) return false;
        let moving: i32 = (edge + ((this.clockwise ? 0 : 2))) % 4; if (JThrowable.pending !== null) return false;
        switch (condition) {
            case "IsMovingClockwise":
                return this.clockwise;
            case "IsMovingRight":
                return moving == 0;
            case "IsMovingDown":
                return moving == 1;
            case "IsMovingLeft":
                return moving == 2;
            case "IsMovingUp":
                return moving == 3;
            case "IsOnTop":
                return edge == 0;
            case "IsOnRight":
                return edge == 1;
            case "IsOnBottom":
                return edge == 2;
            case "IsOnLeft":
                return edge == 3;
            default:
                { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(condition)); return false; }
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    value(property: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        switch (property) {
            case "HorizontalEdgeDuration":
                return this.horizontal;
            case "VerticalEdgeDuration":
                return this.vertical;
            case "Left":
                return this.left;
            case "Right":
                return this.right;
            case "Top":
                return this.top;
            case "Bottom":
                return this.bottom;
            case "Width":
                return this.right - this.left;
            case "Height":
                return this.bottom - this.top;
            case "LoopDuration":
                return this.duration();
            case "CurrentTime":
                return this.progress * this.duration();
            default:
                { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(property)); return 0.0; }
        } if (JThrowable.pending !== null) return 0.0;
        return 0.0;
    }
    

    toggle(): void {
        if (JThrowable.pending !== null) return;
        this.clockwise = !this.clockwise;
    }
    

    set(property: string | null, value: f64): void {
        if (JThrowable.pending !== null) return;
        switch (property) {
            case "SetLeft":
                this.left = value;
                break;
            case "SetRight":
                this.right = value;
                break;
            case "SetTop":
                this.top = value;
                break;
            case "SetBottom":
                this.bottom = value;
                break;
            case "SetHorizontalEdgeDuration":
                { const jt = JMath.max(0.001, value); if (JThrowable.pending !== null) return; this.horizontal = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "SetVerticalEdgeDuration":
                { const jt = JMath.max(0.001, value); if (JThrowable.pending !== null) return; this.vertical = jt; }; if (JThrowable.pending !== null) return;
                break;
            default:
                { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(property)); return; }
        } if (JThrowable.pending !== null) return;
    }
    

    ease(t: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (JString.equals1("easeInOutSine", this.easing)) { if (JThrowable.pending !== null) return 0.0;
            return (1.0 - JMath.cos(JMath.PI * t)) * 0.5;
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.equals1("easeInOutBack", this.easing)) { if (JThrowable.pending !== null) return 0.0;
            let s: f64 = 1.70158 * 1.525;
            let x: f64 = (t < 0.5 ? 2.0 * t : 2.0 * t - 2.0);
            return (t < 0.5 ? x * x * ((s + 1.0) * x - s) / 2.0 : (x * x * ((s + 1.0) * x + s) + 2.0) / 2.0);
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.equals1("easeInOutQuad", this.easing)) { if (JThrowable.pending !== null) return 0.0;
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        } if (JThrowable.pending !== null) return 0.0;
        return t;
    }
    

    step(layer: GDGameLayer | null, millis: i64): void {
        if (JThrowable.pending !== null) return;
        if (this == GDRectanglePath.EMPTY) {
            return;
        }
        let dx: i32 = layer!.getXP() - this.previousX; if (JThrowable.pending !== null) return;
        let dy: i32 = layer!.getYP() - this.previousY; if (JThrowable.pending !== null) return;
        this.left += (<f64>(dx));
        this.right += (<f64>(dx));
        this.top += (<f64>(dy));
        this.bottom += (<f64>(dy));
        let time: f64 = this.duration() * this.progress; if (JThrowable.pending !== null) return;
        let edge: i32 = this.edge(); if (JThrowable.pending !== null) return;
        let x: f64 = this.left;
        let y: f64 = this.top;
        let width: f64 = this.right - this.left;
        let height: f64 = this.bottom - this.top;
        switch (edge) {
            case 0:
                { const jt = width * this.ease(time / this.horizontal); if (JThrowable.pending !== null) return; x += jt; }; if (JThrowable.pending !== null) return;
                break;
            case 1:
                x = this.right;
                { const jt = height * this.ease((time - this.horizontal) / this.vertical); if (JThrowable.pending !== null) return; y += jt; }; if (JThrowable.pending !== null) return;
                break;
            case 2:
                y = this.bottom;
                { const jt = this.right - width * this.ease((time - this.horizontal - this.vertical) / this.horizontal); if (JThrowable.pending !== null) return; x = jt; }; if (JThrowable.pending !== null) return;
                break;
            case 3:
                { const jt = this.bottom - height * this.ease((time - 2.0 * this.horizontal - this.vertical) / this.vertical); if (JThrowable.pending !== null) return; y = jt; }; if (JThrowable.pending !== null) return;
                break;
            default:
                { JThrowable.raise(new JIllegalStateException().jinit_JIllegalStateException_0()); return; }
        } if (JThrowable.pending !== null) return;
        { const jt = (<i32>(JMath.round(x))); if (JThrowable.pending !== null) return; this.previousX = jt; }; if (JThrowable.pending !== null) return;
        { const jt = (<i32>(JMath.round(y))); if (JThrowable.pending !== null) return; this.previousY = jt; }; if (JThrowable.pending !== null) return;
        layer!.gdObject!.setX_1_int(this.previousX); if (JThrowable.pending !== null) return;
        layer!.gdObject!.setY_1_int(this.previousY); if (JThrowable.pending !== null) return;
        layer!.updatePosition(); if (JThrowable.pending !== null) return;
        { const jl = this.progress; const jt = (<f64>((<i64>(((this.clockwise ? 1 : -1)))) * millis)) / (1000.0 * this.duration()); if (JThrowable.pending !== null) return; this.progress = jl + jt; }; if (JThrowable.pending !== null) return;
        { const jl = this.progress; const jt = JMath.floor(this.progress); if (JThrowable.pending !== null) return; this.progress = jl - jt; }; if (JThrowable.pending !== null) return;
    }
}

