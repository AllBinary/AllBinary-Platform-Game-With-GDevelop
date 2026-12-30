// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.Arrays
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDMarchingField
// import org.allbinary.game.layer.GDPrimitiveDrawing

// A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
@global export class GDFieldPath extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDFieldPath";
    }
    width: f64 = 0.0;
    height: f64 = 0.0;
    minimumLength: f64 = 0.0;
    x: StaticArray<f64> | null = null;
    y: StaticArray<f64> | null = null;
    count: i32 = 0;
    frame: i64 = 0;
    length: f64 = 0.0;
    start: bool = false;
    vertex: bool = false;
    done: bool = false;
    drawing: bool = false;
    hitX: f64 = 0.0;
    hitY: f64 = 0.0;

    jfields_GDFieldPath(): void {
    
    
    
    this.x = new StaticArray<f64>(32);
    this.y = new StaticArray<f64>(32);
    this.count = 0;
    this.frame = (<i64>(-1));
    this.length = 0.0;
    this.start = false;
    this.vertex = false;
    this.done = false;
    this.drawing = false;
    this.hitX = 0.0;
    this.hitY = 0.0;
    }
    

    jinit_GDFieldPath_3(width: f64, height: f64, minimumLength: f64): GDFieldPath {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDFieldPath();
        { const jt = JMath.max(1, width); if (JThrowable.pending !== null) return this; this.width = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = JMath.max(1, height); if (JThrowable.pending !== null) return this; this.height = jt; }; if (JThrowable.pending !== null) return this;
        this.minimumLength = minimumLength;
        return this;
    }
    

    append(x: f64, y: f64): void {
        if (JThrowable.pending !== null) return;
        if (this.count == this.x!.length) {
            { const jt = JArrays.copyOf(this.x, this.count * 2); if (JThrowable.pending !== null) return; this.x = jt; }; if (JThrowable.pending !== null) return;
            { const jt = JArrays.copyOf(this.y, this.count * 2); if (JThrowable.pending !== null) return; this.y = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.count > 0) {
            { const jl = this.length; const jt = JMath.hypot(JArrays.get(this.x, this.count - 1) - x, JArrays.get(this.y, this.count - 1) - y); if (JThrowable.pending !== null) return; this.length = JMath.toInt(jl + jt); }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        JArrays.put(this.x, this.count, x); if (JThrowable.pending !== null) return;
        JArrays.put(this.y, this.count, y); if (JThrowable.pending !== null) return;
        this.count++;
    }
    

    reset(down: bool, x: f64, y: f64): void {
        if (JThrowable.pending !== null) return;
        this.start = false;
        this.vertex = false;
        this.done = false;
        this.drawing = down;
        this.count = 0;
        this.length = 0;
        if (down) {
            this.append(x, y); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    step(frame: i64, down: bool, x: f64, y: f64): bool {
        if (JThrowable.pending !== null) return false;
        if (this.frame == frame) {
            return false;
        }
        this.frame = frame;
        this.start = false;
        this.vertex = false;
        this.done = false;
        if (!this.drawing && down) {
            this.reset(true, x, y); if (JThrowable.pending !== null) return false;
            this.start = true;
        } else if (this.drawing) {
            let last: i32 = this.count - 1;
            if (JMath.floor(x / this.width) != JMath.floor(JArrays.get(this.x, last) / this.width) || JMath.floor(y / this.height) != JMath.floor(JArrays.get(this.y, last) / this.height)) { if (JThrowable.pending !== null) return false;
                this.append(x, y); if (JThrowable.pending !== null) return false;
                this.vertex = true;
            } if (JThrowable.pending !== null) return false;
            if (!down) {
                this.drawing = false;
                this.done = (<f64>(this.length)) >= this.minimumLength;
                this.vertex = false;
            }
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    condition(type: string | null): bool {
        if (JThrowable.pending !== null) return false;
        if (JString.endsWith1(type, "::PathIsStarted")) { if (JThrowable.pending !== null) return false;
            return this.start;
        } if (JThrowable.pending !== null) return false;
        if (JString.endsWith1(type, "::VertexIsAdded")) { if (JThrowable.pending !== null) return false;
            return this.vertex;
        } if (JThrowable.pending !== null) return false;
        if (JString.endsWith1(type, "::PathIsDone")) { if (JThrowable.pending !== null) return false;
            return this.done;
        } if (JThrowable.pending !== null) return false;
        if (JString.endsWith1(type, "::IsDrawingPath")) { if (JThrowable.pending !== null) return false;
            return this.drawing;
        } if (JThrowable.pending !== null) return false;
        if (JString.endsWith1(type, "::PathIsLongEnough")) { if (JThrowable.pending !== null) return false;
            return (<f64>(this.length)) >= this.minimumLength;
        } if (JThrowable.pending !== null) return false;
        if (JString.endsWith1(type, "::HasIntersection")) { if (JThrowable.pending !== null) return false;
            return this.crossed();
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    crossed(): bool {
        if (JThrowable.pending !== null) return false;
        let last: i32 = this.count - 1;
        if (last < 3) {
            return false;
        }
        let ax: f64 = JArrays.get(this.x, last - 1); if (JThrowable.pending !== null) return false;
        let ay: f64 = JArrays.get(this.y, last - 1); if (JThrowable.pending !== null) return false;
        let dx: f64 = JArrays.get(this.x, last) - ax; if (JThrowable.pending !== null) return false;
        let dy: f64 = JArrays.get(this.y, last) - ay; if (JThrowable.pending !== null) return false;
        for (let i: i32 = 1; i < last - 1; i++) {
            let ex: f64 = JArrays.get(this.x, i) - JArrays.get(this.x, i - 1); if (JThrowable.pending !== null) return false;
            let ey: f64 = JArrays.get(this.y, i) - JArrays.get(this.y, i - 1); if (JThrowable.pending !== null) return false;
            let divisor: f64 = dx * ey - dy * ex;
            if (divisor == 0.0) {
                continue;
            }
            let ux: f64 = JArrays.get(this.x, i - 1) - ax; if (JThrowable.pending !== null) return false;
            let uy: f64 = JArrays.get(this.y, i - 1) - ay; if (JThrowable.pending !== null) return false;
            let t: f64 = (ux * ey - uy * ex) / divisor; if (JThrowable.pending !== null) return false;
            let u: f64 = (ux * dy - uy * dx) / divisor; if (JThrowable.pending !== null) return false;
            if (t >= 0.0 && t <= 1.0 && u >= 0.0 && u <= 1.0) {
                this.hitX = ax + t * dx;
                this.hitY = ay + t * dy;
                return true;
            }
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    intersects(field: GDMarchingField | null, x: f64, y: f64): bool {
        if (JThrowable.pending !== null) return false;
        for (let i: i32 = 0; i <= this.count; i++) {
            let px: f64 = (i == this.count ? x : JArrays.get(this.x, i)); if (JThrowable.pending !== null) return false;
            let py: f64 = (i == this.count ? y : JArrays.get(this.y, i)); if (JThrowable.pending !== null) return false;
            if (field!.contains(px, py)) { if (JThrowable.pending !== null) return false;
                this.hitX = px;
                this.hitY = py;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    deposit(field: GDMarchingField | null): void {
        if (JThrowable.pending !== null) return;
        for (let i: i32 = 1; i < this.count; i++) {
            field!.stroke_7(JArrays.get(this.x, i - 1), JArrays.get(this.y, i - 1), JArrays.get(this.x, i), JArrays.get(this.y, i), 10, 1.5, false); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    display(layer: GDGameLayer | null, x: f64, y: f64): void {
        if (JThrowable.pending !== null) return;
        if (!((layer!.primitiveDrawing instanceof GDPrimitiveDrawing))) {
            return;
        }
        let painter: GDPrimitiveDrawing | null = changetype<GDPrimitiveDrawing | null>(layer!.primitiveDrawing);
        painter!.clearShapes(); if (JThrowable.pending !== null) return;
        if (!this.drawing) {
            return;
        }
        for (let i: i32 = 1; i <= this.count; i++) {
            let px: f64 = (i == this.count ? x : JArrays.get(this.x, i)); if (JThrowable.pending !== null) return;
            let py: f64 = (i == this.count ? y : JArrays.get(this.y, i)); if (JThrowable.pending !== null) return;
            painter!.draw(false, JMath.toInt(JArrays.get(this.x, i - 1)) - layer!.getXP(), JMath.toInt(JArrays.get(this.y, i - 1)) - layer!.getYP(), JMath.toInt(px) - layer!.getXP(), JMath.toInt(py) - layer!.getYP(), 4); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

