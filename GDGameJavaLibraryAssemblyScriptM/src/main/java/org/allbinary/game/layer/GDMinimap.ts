// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import java.util.ArrayList
// import java.util.Arrays
// import javax.microedition.lcdui.Graphics
// import org.allbinary.util.BasicArrayList

// Projects live layer positions into a fixed map or a player-relative radar. 
@global export class GDMinimap extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDMinimap";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDMinimap.jclinitDone) return;
        const jsaved = JThrowable.take(); GDMinimap.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDMinimap.jclinitDone = true;
        GDMinimap.jclinit_NONE(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_NONE: GDMinimap | null = null;
    static get NONE(): GDMinimap | null {
        GDMinimap.jclinit();
        return GDMinimap.jv_NONE;
    }
    static set NONE(value: GDMinimap | null) {
        GDMinimap.jclinit();
        GDMinimap.jv_NONE = value;
    }
    static jclinit_NONE(): void {
        GDMinimap.jv_NONE = new GDMinimap().jinit_GDMinimap_0();
    }
    dots: JArrayList | null = null;
    pixels: StaticArray<i32> | null = null;
    used: i32 = 0;
    count: i32 = 0;
    width: i32 = 0;
    height: i32 = 0;
    shiftX: i32 = 0;
    shiftY: i32 = 0;
    follow: bool = false;
    round: bool = false;
    rotate: bool = false;
    sweep: f64 = 0.0;
    speed: f64 = 0.0;
    focusX: f64 = 0.0;
    focusY: f64 = 0.0;
    angle: f64 = 0.0;
    radiusX: f64 = 0.0;
    radiusY: f64 = 0.0;
    scaleX: f64 = 0.0;
    scaleY: f64 = 0.0;

    jfields_GDMinimap(): void {
    this.dots = new JArrayList().jinit_JArrayList_0();
    this.pixels = new StaticArray<i32>(0);
    this.used = 0;
    this.count = 0;
    this.width = 0;
    this.height = 0;
    this.shiftX = 0;
    this.shiftY = 0;
    this.follow = false;
    this.round = false;
    this.rotate = false;
    this.sweep = 0.0;
    this.speed = 0.0;
    this.focusX = 0.0;
    this.focusY = 0.0;
    this.angle = 0.0;
    this.radiusX = 0.0;
    this.radiusY = 0.0;
    this.scaleX = 0.0;
    this.scaleY = 0.0;
    }

    jinit_GDMinimap_0(): GDMinimap {
        super.jinit_JObject_0();
        this.jfields_GDMinimap();
        return this;
    }
    

    begin(map: GDGameLayer | null, follow: bool, round: bool, rotate: bool, padding: f64, range: f64, speed: f64, left: f64, top: f64, areaWidth: f64, areaHeight: f64, shiftX: i32, shiftY: i32, elapsed: i64): void {
        if (JThrowable.pending !== null) return;
        this.used = 0;
        this.width = map!.gdObject!.width;
        this.height = map!.gdObject!.height;
        this.shiftX = shiftX;
        this.shiftY = shiftY;
        this.follow = follow;
        this.round = round;
        this.rotate = rotate;
        this.speed = speed;
        this.sweep = (this.sweep + (<f64>(elapsed)) * speed * 0.001) % 360.0; if (JThrowable.pending !== null) return;
        this.focusX = left + areaWidth / 2.0; if (JThrowable.pending !== null) return;
        this.focusY = top + areaHeight / 2.0; if (JThrowable.pending !== null) return;
        this.angle = 0.0;
        { const jt = JMath.max(1, (<f64>(this.width)) / 2.0 - padding); if (JThrowable.pending !== null) return; this.radiusX = jt; }; if (JThrowable.pending !== null) return;
        { const jt = JMath.max(1, (<f64>(this.height)) / 2.0 - padding); if (JThrowable.pending !== null) return; this.radiusY = jt; }; if (JThrowable.pending !== null) return;
        { const jt = this.radiusX / JMath.max(1, (follow ? range : areaWidth / 2.0)); if (JThrowable.pending !== null) return; this.scaleX = jt; }; if (JThrowable.pending !== null) return;
        { const jt = this.radiusY / JMath.max(1, (follow ? range : areaHeight / 2.0)); if (JThrowable.pending !== null) return; this.scaleY = jt; }; if (JThrowable.pending !== null) return;
    }
    

    focus(candidates: BasicArrayList | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.follow || candidates!.size() == 0) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let target: GDGameLayer | null = changetype<GDGameLayer | null>(candidates!.get(0)); if (JThrowable.pending !== null) return;
        { const jt = (<f64>(target!.gdObject!.CenterX() + this.shiftX - target!.viewOriginX)); if (JThrowable.pending !== null) return; this.focusX = jt; }; if (JThrowable.pending !== null) return;
        { const jt = (<f64>(target!.gdObject!.CenterY() + this.shiftY - target!.viewOriginY)); if (JThrowable.pending !== null) return; this.focusY = jt; }; if (JThrowable.pending !== null) return;
        if (this.rotate) {
            { const jt = (<f64>(-target!.gdObject!.Angle_0())); if (JThrowable.pending !== null) return; this.angle = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    mark(layers: BasicArrayList | null, color: string | null, shape: string | null, size: f64, edge: bool, rotateMarker: bool): void {
        if (JThrowable.pending !== null) return;
        let rgb: i32 = GDRichText.rgb(color); if (JThrowable.pending !== null) return;
        let cos: f64 = JMath.cos(JMath.toRadians(this.angle)); if (JThrowable.pending !== null) return;
        let sin: f64 = JMath.sin(JMath.toRadians(this.angle)); if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < layers!.size()) && JThrowable.pending === null; i++) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.get(i)); if (JThrowable.pending !== null) return;
            if (layer!.isDestroyed()) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            let dx: f64 = (<f64>(layer!.gdObject!.CenterX() + this.shiftX - layer!.viewOriginX)) - this.focusX; if (JThrowable.pending !== null) return;
            let dy: f64 = (<f64>(layer!.gdObject!.CenterY() + this.shiftY - layer!.viewOriginY)) - this.focusY; if (JThrowable.pending !== null) return;
            let x: f64 = (dx * cos - dy * sin) * this.scaleX;
            let y: f64 = (dy * cos + dx * sin) * this.scaleY;
            let distance: f64 = (this.round ? JMath.hypot(x / this.radiusX, y / this.radiusY) : JMath.max(JMath.abs(x / this.radiusX), JMath.abs(y / this.radiusY))); if (JThrowable.pending !== null) return;
            if (distance > 1.0) {
                if (!edge) {
                    continue;
                }
                x /= distance; if (JThrowable.pending !== null) return;
                y /= distance; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (this.used == this.dots!.size()) { if (JThrowable.pending !== null) return;
                this.dots!.add1(new StaticArray<i32>(6)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            let dot: StaticArray<i32> | null = this.dots!.get(this.used++); if (JThrowable.pending !== null) return;
            JArrays.put(dot, 0, (<i32>(JMath.round(x)))); if (JThrowable.pending !== null) return;
            JArrays.put(dot, 1, (<i32>(JMath.round(y)))); if (JThrowable.pending !== null) return;
            JArrays.put(dot, 2, rgb); if (JThrowable.pending !== null) return;
            JArrays.put(dot, 3, JMath.max(1, (<i32>(JMath.round(size / 2.0))))); if (JThrowable.pending !== null) return;
            JArrays.put(dot, 4, (JString.equals1("Square", shape) ? 4 : (JString.equals1("Triangle", shape) ? 3 : (JString.equals1("Star", shape) ? 10 : (JString.equals1("Diamond", shape) ? 8 : 0))))); if (JThrowable.pending !== null) return;
            JArrays.put(dot, 5, JMath.toInt(this.angle) + ((rotateMarker ? layer!.gdObject!.Angle_0() : 0))); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    finish(): void {
        if (JThrowable.pending !== null) return;
        this.count = this.used;
    }
    

    line(x1: i32, y1: i32, x2: i32, y2: i32, rgb: i32): void {
        if (JThrowable.pending !== null) return;
        let length: i32 = JMath.max(1, JMath.max(JMath.abs(x2 - x1), JMath.abs(y2 - y1))); if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i <= length; i++) {
            let x: i32 = x1 + JMath.roundf((<f32>((x2 - x1))) * (<f32>(i)) / (<f32>(length))); if (JThrowable.pending !== null) return;
            let y: i32 = y1 + JMath.roundf((<f32>((y2 - y1))) * (<f32>(i)) / (<f32>(length))); if (JThrowable.pending !== null) return;
            if (x >= 0 && x < this.width && y >= 0 && y < this.height) {
                JArrays.put(this.pixels, y * this.width + x, (<i32><u32>0xff000000) | rgb); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paint(graphics: Graphics | null, left: i32, top: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.width <= 0 || this.height <= 0) {
            return;
        }
        if (this.pixels!.length != this.width * this.height) {
            this.pixels = new StaticArray<i32>(this.width * this.height);
        } else {
            JArrays.fill(this.pixels, 0); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let cx: i32 = this.width / 2; if (JThrowable.pending !== null) return;
        let cy: i32 = this.height / 2; if (JThrowable.pending !== null) return;
        if (this.speed != 0.0) {
            this.line(cx, cy, cx + JMath.toInt((this.radiusX * JMath.cos(JMath.toRadians(this.sweep)))), cy + JMath.toInt((this.radiusY * JMath.sin(JMath.toRadians(this.sweep)))), 0x55bb99); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < this.count; i++) {
            let dot: StaticArray<i32> | null = changetype<StaticArray<i32> | null>(this.dots!.get(i)); if (JThrowable.pending !== null) return;
            let x: i32 = cx + JArrays.get(dot, 0); if (JThrowable.pending !== null) return;
            let y: i32 = cy + JArrays.get(dot, 1); if (JThrowable.pending !== null) return;
            let r: i32 = JArrays.get(dot, 3); if (JThrowable.pending !== null) return;
            if (JArrays.get(dot, 4) == 0 || JArrays.get(dot, 4) == 4) { if (JThrowable.pending !== null) return;
                for (let row: i32 = -r; row <= r; row++) {
                    let extent: i32 = (JArrays.get(dot, 4) == 4 ? r : JMath.toInt(JMath.sqrt(r * r - row * row))); if (JThrowable.pending !== null) return;
                    this.line(x - extent, y + row, x + extent, y + row, JArrays.get(dot, 2)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
                let sides: i32 = (JArrays.get(dot, 4) == 8 ? 4 : JArrays.get(dot, 4)); if (JThrowable.pending !== null) return;
                let previousX: i32 = x;
                let previousY: i32 = y;
                for (let point: i32 = 0; point <= sides; point++) {
                    let angle: f64 = JMath.toRadians((<f64>(JArrays.get(dot, 5))) + (<f64>(point)) * 360.0 / (<f64>(sides))); if (JThrowable.pending !== null) return;
                    let radius: i32 = (sides == 10 && point % 2 == 1 ? r / 2 : r); if (JThrowable.pending !== null) return;
                    let nextX: i32 = x + (<i32>(JMath.round((<f64>(radius)) * JMath.cos(angle)))); if (JThrowable.pending !== null) return;
                    let nextY: i32 = y + (<i32>(JMath.round((<f64>(radius)) * JMath.sin(angle)))); if (JThrowable.pending !== null) return;
                    if (point > 0) {
                        this.line(previousX, previousY, nextX, nextY, JArrays.get(dot, 2)); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    previousX = nextX;
                    previousY = nextY;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        graphics!.drawRGB(this.pixels, 0, this.width, left, top, this.width, this.height, true); if (JThrowable.pending !== null) return;
    }
}

