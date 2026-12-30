// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import java.util.Arrays
// import javax.microedition.lcdui.Graphics

// Screen controls and outline for a primitive drawing object. 
@global export class GDViewControl extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDViewControl";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDViewControl.jclinitDone) return;
        const jsaved = JThrowable.take(); GDViewControl.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDViewControl.jclinitDone = true;
        GDViewControl.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDViewControl | null = null;
    static get EMPTY(): GDViewControl | null {
        GDViewControl.jclinit();
        return GDViewControl.jv_EMPTY;
    }
    static set EMPTY(value: GDViewControl | null) {
        GDViewControl.jclinit();
        GDViewControl.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDViewControl.jv_EMPTY = new GDViewControl().jinit_GDViewControl_0();
    }
    width: i32 = 0;
    size: i32 = 0;
    color: i32 = 0;
    trackHeight: i32 = 0;
    low: f64 = 0.0;
    high: f64 = 0.0;
    spacing: f64 = 0.0;
    value_f: f64 = 0.0;
    checkbox_f: bool = false;
    checked_f: bool = false;
    readOnly: bool = false;
    topAligned: bool = false;
    border: bool = false;
    left: i32 = 0;
    top: i32 = 0;
    right: i32 = 0;
    bottom: i32 = 0;
    outline: i32 = 0;
    thickness: i32 = 0;
    drawBorder: bool = false;
    pixels: StaticArray<i32> | null = null;
    lineColor: i32 = 0;
    filledWidth: i32 = 0;

    jfields_GDViewControl(): void {
    this.width = 0;
    this.size = 0;
    this.color = 0;
    this.trackHeight = 0;
    this.low = 0.0;
    this.high = 0.0;
    this.spacing = 0.0;
    this.value_f = 0.0;
    this.checkbox_f = false;
    this.checked_f = false;
    this.readOnly = false;
    this.topAligned = false;
    this.border = false;
    this.left = 0;
    this.top = 0;
    this.right = 0;
    this.bottom = 0;
    this.outline = 0;
    this.thickness = 1;
    this.drawBorder = false;
    this.pixels = new StaticArray<i32>(0);
    this.lineColor = 0;
    this.filledWidth = -1;
    }

    jinit_GDViewControl_0(): GDViewControl {
        super.jinit_JObject_0();
        this.jfields_GDViewControl();
        return this;
    }
    

    meter(width: i32, height: i32, maximum: f64, value: f64): void {
        if (JThrowable.pending !== null) return;
        if (width < 1 || height < 1 || width > 4096 || height > 4096 || width * height > 4194304) {
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1("Invalid continuous bar dimensions")); return; }
        } if (JThrowable.pending !== null) return;
        this.slider(width, height, 1, 0x1877d3, 0, maximum, 0, value); if (JThrowable.pending !== null) return;
        this.readOnly = true;
        this.topAligned = true;
    }
    

    maximum(): f64 {
        return this.high;
    }
    

    isMeter(): bool {
        return this.topAligned;
    }
    

    parseColor(tint: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return GDRichText.rgb(JString.replace2(tint, " ", ""));
    }
    

    slider(length: i32, height: i32, thumb: i32, tint: i32, minimum: f64, maximum: f64, interval: f64, initial: f64): void {
        if (JThrowable.pending !== null) return;
        { const jt = JMath.max(1, length); if (JThrowable.pending !== null) return; this.width = jt; }; if (JThrowable.pending !== null) return;
        { const jt = JMath.max(1, height); if (JThrowable.pending !== null) return; this.trackHeight = jt; }; if (JThrowable.pending !== null) return;
        { const jt = JMath.max(1, thumb); if (JThrowable.pending !== null) return; this.size = jt; }; if (JThrowable.pending !== null) return;
        this.color = tint;
        this.low = minimum;
        this.high = maximum;
        this.spacing = interval;
        this.setValue(initial); if (JThrowable.pending !== null) return;
    }
    

    checkbox(side: i32, tint: i32, initial: bool): void {
        if (JThrowable.pending !== null) return;
        this.checkbox_f = true;
        this.color = tint;
        this.size = side;
        this.checked_f = initial;
    }
    

    setChecked(value: bool): void {
        if (JThrowable.pending !== null) return;
        this.checked_f = value;
    }
    

    setReadOnly(readOnly: bool): void {
        if (JThrowable.pending !== null) return;
        this.readOnly = readOnly;
    }
    

    checked(): bool {
        return this.checked_f;
    }
    

    setValue(next: f64): void {
        if (JThrowable.pending !== null) return;
        { const jt = JMath.min(this.high, JMath.max(this.low, next)); if (JThrowable.pending !== null) return; this.value_f = jt; }; if (JThrowable.pending !== null) return;
    }
    

    setMaximum(maximum: f64): void {
        if (JThrowable.pending !== null) return;
        { const jt = JMath.max(this.low, maximum); if (JThrowable.pending !== null) return; this.high = jt; }; if (JThrowable.pending !== null) return;
        this.setValue(this.value_f); if (JThrowable.pending !== null) return;
    }
    

    value(): f64 {
        return this.value_f;
    }
    

    contains(x: i32, y: i32): bool {
        if (JThrowable.pending !== null) return false;
        if (this.readOnly) {
            return false;
        }
        if (this.checkbox_f) {
            return x >= 0 && y >= 0 && x < this.size && y < this.size;
        }
        return !this.border && x >= -this.size / 2 && x <= this.width + this.size / 2 && JMath.abs(y) <= this.size;
    }
    

    input(x: i32, press: bool): void {
        if (JThrowable.pending !== null) return;
        if (this.readOnly) {
            return;
        }
        if (this.checkbox_f) {
            if (press) {
                this.checked_f = !this.checked_f;
            }
            return;
        }
        let offset: f64 = (<f64>(x)) * (this.high - this.low) / (<f64>(this.width)); if (JThrowable.pending !== null) return;
        if (this.spacing > 0.0) {
            let ticks: i64 = JMath.round(offset / this.spacing); if (JThrowable.pending !== null) return;
            let inverse: f64 = 1.0 / this.spacing; if (JThrowable.pending !== null) return;
            this.setValue(this.low + ((inverse == JMath.rint(inverse) ? (<f64>(ticks)) / inverse : (<f64>(ticks)) * this.spacing))); if (JThrowable.pending !== null) return;
        } else {
            this.setValue(this.low + offset); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    rectangle(x1: i32, y1: i32, x2: i32, y2: i32, tint: i32): void {
        if (JThrowable.pending !== null) return;
        this.border = true;
        this.drawBorder = true;
        this.left = x1;
        this.top = y1;
        this.right = x2;
        this.bottom = y2;
        this.color = tint;
    }
    

    beginFrame(): void {
        if (JThrowable.pending !== null) return;
        this.drawBorder = false;
    }
    

    paintMeter(graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let filled: i32 = (this.high > this.low ? (<i32>(JMath.round((<f64>(this.width)) * (this.value_f - this.low) / (this.high - this.low)))) : 0); if (JThrowable.pending !== null) return;
        let length: i32 = this.width * this.trackHeight;
        if (length != this.pixels!.length || filled != this.filledWidth || this.lineColor != this.color) {
            if (this.pixels!.length != length) {
                this.pixels = new StaticArray<i32>(length);
            }
            this.lineColor = this.color;
            this.filledWidth = filled;
            let paint: i32 = (<i32><u32>0xff000000) | this.color;
            for (let column: i32 = 0; column < this.width; column++) {
                JArrays.put(this.pixels, column, (column < filled ? paint : 0x609ba9b8)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            for (let offset: i32 = this.width; offset < length; offset += this.width) {
                JSystem.arraycopy(this.pixels, 0, this.pixels, offset, this.width); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        graphics!.drawRGB(this.pixels, 0, this.width, x, (this.topAligned ? y : y - this.trackHeight / 2), this.width, this.trackHeight, true); if (JThrowable.pending !== null) return;
    }
    

    edge(graphics: Graphics | null, x: i32, y: i32, width: i32, height: i32): void {
        if (JThrowable.pending !== null) return;
        let left: i32 = JMath.max(x, graphics!.getClipX()); if (JThrowable.pending !== null) return;
        let top: i32 = JMath.max(y, graphics!.getClipY()); if (JThrowable.pending !== null) return;
        let right: i32 = JMath.min(x + width, graphics!.getClipX() + graphics!.getClipWidth()); if (JThrowable.pending !== null) return;
        let bottom: i32 = JMath.min(y + height, graphics!.getClipY() + graphics!.getClipHeight()); if (JThrowable.pending !== null) return;
        if (left >= right || top >= bottom) {
            return;
        }
        let length: i32 = (right - left) * (bottom - top);
        if (length > this.pixels!.length || this.lineColor != this.color) {
            this.pixels = new StaticArray<i32>(length);
            this.lineColor = this.color;
            JArrays.fill(this.pixels, (<i32><u32>0xff000000) | this.color); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        graphics!.drawRGB(this.pixels, 0, right - left, left, top, right - left, bottom - top, true); if (JThrowable.pending !== null) return;
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.border) {
            if (this.drawBorder) {
                let width: i32 = this.right - this.left;
                let height: i32 = this.bottom - this.top;
                this.edge(graphics, x + this.left, y + this.top, width, this.thickness); if (JThrowable.pending !== null) return;
                this.edge(graphics, x + this.left, y + this.bottom - this.thickness, width, this.thickness); if (JThrowable.pending !== null) return;
                this.edge(graphics, x + this.left, y + this.top, this.thickness, height); if (JThrowable.pending !== null) return;
                this.edge(graphics, x + this.right - this.thickness, y + this.top, this.thickness, height); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (this.readOnly && !this.checkbox_f && (this.topAligned || this.trackHeight >= this.size)) {
            this.paintMeter(graphics, x, y); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let radius: i32 = this.size / 2; if (JThrowable.pending !== null) return;
        let width: i32 = (this.checkbox_f ? this.size : this.width + this.size);
        if (width <= 0 || this.size <= 0) {
            return;
        }
        if (this.pixels!.length != width * this.size) {
            this.pixels = new StaticArray<i32>(width * this.size);
        }
        let thumb: i32 = radius + ((this.high > this.low ? (<i32>(JMath.round((<f64>(this.width)) * (this.value_f - this.low) / (this.high - this.low)))) : 0)); if (JThrowable.pending !== null) return;
        let ink: i32 = (<i32><u32>0xff000000) | this.color;
        for (let row: i32 = 0; row < this.size; row++) {
            for (let column: i32 = 0; column < width; column++) {
                let pixel: i32 = 0;
                if (this.checkbox_f) {
                    let edge: bool = row < 2 || column < 2 || row >= this.size - 2 || column >= this.size - 2;
                    let tick: bool = JMath.abs(row + JMath.abs(column - this.size / 3) - this.size * 2 / 3) <= 1 && column >= this.size / 6 && column < this.size * 5 / 6; if (JThrowable.pending !== null) return;
                    pixel = (edge || (this.checked_f && !tick) ? ink : (<i32><u32>0xffffffff));
                } else {
                    let dx: i32 = column - thumb;
                    let dy: i32 = row - radius;
                    if (dx * dx + dy * dy <= radius * radius) {
                        pixel = ink;
                    } else if (column >= radius && column < width - radius && row >= radius - this.trackHeight / 2 && row < radius - this.trackHeight / 2 + this.trackHeight) { if (JThrowable.pending !== null) return;
                        pixel = (column < thumb ? ink : (<i32><u32>0xff9ba9b8));
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                JArrays.put(this.pixels, row * width + column, pixel); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        graphics!.drawRGB(this.pixels, 0, width, (this.checkbox_f ? x : x - radius), (this.checkbox_f ? y : y - radius), width, this.size, true); if (JThrowable.pending !== null) return;
    }
}

