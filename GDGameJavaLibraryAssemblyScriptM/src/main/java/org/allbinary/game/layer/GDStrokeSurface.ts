// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import java.util.Arrays
// import javax.microedition.lcdui.Graphics

// Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
@global export class GDStrokeSurface extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDStrokeSurface";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDStrokeSurface.jclinitDone) return;
        const jsaved = JThrowable.take(); GDStrokeSurface.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDStrokeSurface.jclinitDone = true;
        GDStrokeSurface.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDStrokeSurface | null = null;
    static get EMPTY(): GDStrokeSurface | null {
        GDStrokeSurface.jclinit();
        return GDStrokeSurface.jv_EMPTY;
    }
    static set EMPTY(value: GDStrokeSurface | null) {
        GDStrokeSurface.jclinit();
        GDStrokeSurface.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDStrokeSurface.jv_EMPTY = new GDStrokeSurface().jinit_GDStrokeSurface_2(0, 0);
    }
    stride: i32 = 0;
    rows: i32 = 0;
    pixels: StaticArray<i32> | null = null;
    left_f: i32 = 0;
    top_f: i32 = 0;
    right: i32 = 0;
    bottom: i32 = 0;
    color: i32 = 0;

    jfields_GDStrokeSurface(): void {
    
    
    
    
    
    this.right = 0;
    this.bottom = 0;
    this.color = (<i32><u32>0xff000000);
    }
    

    jinit_GDStrokeSurface_2(width: i32, height: i32): GDStrokeSurface {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDStrokeSurface();
        this.stride = width;
        this.rows = height;
        this.pixels = new StaticArray<i32>(width * height);
        this.left_f = width;
        this.top_f = height;
        return this;
    }
    

    width(): i32 {
        if (JThrowable.pending !== null) return 0;
        return JMath.max(0, this.right - this.left_f);
    }
    

    height(): i32 {
        if (JThrowable.pending !== null) return 0;
        return JMath.max(0, this.bottom - this.top_f);
    }
    

    left(): i32 {
        return this.left_f;
    }
    

    top(): i32 {
        return this.top_f;
    }
    

    setColor(rgb: i32): void {
        if (JThrowable.pending !== null) return;
        if (this != GDStrokeSurface.EMPTY) {
            this.color = (<i32><u32>0xff000000) | rgb;
        }
    }
    

    clear(): void {
        if (JThrowable.pending !== null) return;
        if (this.width() == 0) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        for (let y: i32 = this.top_f; y < this.bottom; y++) {
            JArrays.fill(this.pixels, y * this.stride + this.left_f, y * this.stride + this.right, 0); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.left_f = this.stride;
        this.right = 0;
        this.top_f = this.rows;
        this.bottom = 0;
    }
    

    stroke(x1: f64, y1: f64, x2: f64, y2: f64, diameter: f64): void {
        if (JThrowable.pending !== null) return;
        if (diameter <= 0.0 || this == GDStrokeSurface.EMPTY) {
            return;
        }
        let radius: f64 = JMath.max(0.5, diameter / 2.0); if (JThrowable.pending !== null) return;
        let minX: i32 = JMath.max(0, JMath.toInt(JMath.floor(JMath.min(x1, x2) - radius))); if (JThrowable.pending !== null) return;
        let minY: i32 = JMath.max(0, JMath.toInt(JMath.floor(JMath.min(y1, y2) - radius))); if (JThrowable.pending !== null) return;
        let maxX: i32 = JMath.min(this.stride - 1, JMath.toInt(JMath.ceil(JMath.max(x1, x2) + radius))); if (JThrowable.pending !== null) return;
        let maxY: i32 = JMath.min(this.rows - 1, JMath.toInt(JMath.ceil(JMath.max(y1, y2) + radius))); if (JThrowable.pending !== null) return;
        let dx: f64 = x2 - x1;
        let dy: f64 = y2 - y1;
        let squared: f64 = dx * dx + dy * dy;
        for (let y: i32 = minY; y <= maxY; y++) {
            for (let x: i32 = minX; x <= maxX; x++) {
                let t: f64 = (squared == 0.0 ? 0 : JMath.max(0, JMath.min(1, (((<f64>(x)) - x1) * dx + ((<f64>(y)) - y1) * dy) / squared))); if (JThrowable.pending !== null) return;
                let rx: f64 = (<f64>(x)) - x1 - t * dx;
                let ry: f64 = (<f64>(y)) - y1 - t * dy;
                if (rx * rx + ry * ry <= radius * radius) {
                    JArrays.put(this.pixels, y * this.stride + x, this.color); if (JThrowable.pending !== null) return;
                    { const jt = JMath.min(this.left_f, x); if (JThrowable.pending !== null) return; this.left_f = jt; }; if (JThrowable.pending !== null) return;
                    { const jt = JMath.min(this.top_f, y); if (JThrowable.pending !== null) return; this.top_f = jt; }; if (JThrowable.pending !== null) return;
                    { const jt = JMath.max(this.right, x + 1); if (JThrowable.pending !== null) return; this.right = jt; }; if (JThrowable.pending !== null) return;
                    { const jt = JMath.max(this.bottom, y + 1); if (JThrowable.pending !== null) return; this.bottom = jt; }; if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    pixel(x: i32, y: i32): i32 {
        if (x < this.left_f || x >= this.right || y < this.top_f || y >= this.bottom) {
            return 0;
        }
        return JArrays.get(this.pixels, y * this.stride + x);
    }
    

    snapshot(): GDStrokeSurface | null {
        if (JThrowable.pending !== null) return null;
        if (this.width() == 0) { if (JThrowable.pending !== null) return null;
            return GDStrokeSurface.EMPTY;
        } if (JThrowable.pending !== null) return null;
        let image: GDStrokeSurface | null = new GDStrokeSurface().jinit_GDStrokeSurface_2(this.width(), this.height()); if (JThrowable.pending !== null) return null;
        image!.left = 0;
        image!.top = 0;
        image!.right = image!.stride;
        image!.bottom = image!.rows;
        for (let row: i32 = 0; row < image!.rows; row++) {
            JSystem.arraycopy(this.pixels, (row + this.top_f) * this.stride + this.left_f, image!.pixels, row * image!.stride, image!.stride); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return image;
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.width() > 0 && this.height() > 0) { if (JThrowable.pending !== null) return;
            graphics!.drawRGB(this.pixels, this.top_f * this.stride + this.left_f, this.stride, x + this.left_f, y + this.top_f, this.width(), this.height(), true); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

