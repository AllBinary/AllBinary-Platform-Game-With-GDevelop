// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.Random

// Scene-local 2D simplex noise for procedural terrain expressions. 
@global export class GDNoise2D extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDNoise2D";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDNoise2D.jclinitDone) return;
        const jsaved = JThrowable.take(); GDNoise2D.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDNoise2D.jclinitDone = true;
        GDNoise2D.jclinit_SKEW(); if (JThrowable.pending !== null) return;
        GDNoise2D.jclinit_UNSKEW(); if (JThrowable.pending !== null) return;
        GDNoise2D.jclinit_X(); if (JThrowable.pending !== null) return;
        GDNoise2D.jclinit_Y(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_SKEW: f64 = 0.0;
    static get SKEW(): f64 {
        GDNoise2D.jclinit();
        return GDNoise2D.jv_SKEW;
    }
    static set SKEW(value: f64) {
        GDNoise2D.jclinit();
        GDNoise2D.jv_SKEW = value;
    }
    static jclinit_SKEW(): void {
        GDNoise2D.jv_SKEW = (JMath.sqrt(3) - 1.0) / 2.0;
    }
    @lazy static jv_UNSKEW: f64 = 0.0;
    static get UNSKEW(): f64 {
        GDNoise2D.jclinit();
        return GDNoise2D.jv_UNSKEW;
    }
    static set UNSKEW(value: f64) {
        GDNoise2D.jclinit();
        GDNoise2D.jv_UNSKEW = value;
    }
    static jclinit_UNSKEW(): void {
        GDNoise2D.jv_UNSKEW = (3.0 - JMath.sqrt(3)) / 6.0;
    }
    @lazy static jv_X: StaticArray<i32> | null = null;
    static get X(): StaticArray<i32> | null {
        GDNoise2D.jclinit();
        return GDNoise2D.jv_X;
    }
    static set X(value: StaticArray<i32> | null) {
        GDNoise2D.jclinit();
        GDNoise2D.jv_X = value;
    }
    static jclinit_X(): void {
        GDNoise2D.jv_X = StaticArray.fromArray<i32>([1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0]);
    }
    @lazy static jv_Y: StaticArray<i32> | null = null;
    static get Y(): StaticArray<i32> | null {
        GDNoise2D.jclinit();
        return GDNoise2D.jv_Y;
    }
    static set Y(value: StaticArray<i32> | null) {
        GDNoise2D.jclinit();
        GDNoise2D.jv_Y = value;
    }
    static jclinit_Y(): void {
        GDNoise2D.jv_Y = StaticArray.fromArray<i32>([1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1]);
    }
    permutation: StaticArray<i32> | null = null;
    seed_f: i32 = 0;

    jfields_GDNoise2D(): void {
    this.permutation = new StaticArray<i32>(256);
    this.seed_f = 0;
    }
    

    jinit_GDNoise2D_0(): GDNoise2D {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDNoise2D();
        this.setSeed(0); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    seed(): i32 {
        return this.seed_f;
    }
    

    setSeed(seed_: i32): void {
        if (JThrowable.pending !== null) return;
        this.seed_f = seed_;
        let random: JRandom | null = new JRandom().jinit_JRandom_1(seed_); if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < this.permutation!.length; i++) {
            let j: i32 = random!.nextInt1(i + 1); if (JThrowable.pending !== null) return;
            JArrays.put(this.permutation, i, JArrays.get(this.permutation, j)); if (JThrowable.pending !== null) return;
            JArrays.put(this.permutation, j, i); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    contribution(i: i32, j: i32, x: f64, y: f64): f64 {
        let weight: f64 = 0.5 - x * x - y * y;
        if (weight <= 0.0) {
            return 0.0;
        }
        let gradient: i32 = jirem(<i32>(JArrays.get(this.permutation, (i + JArrays.get(this.permutation, j & 255)) & 255)), <i32>(GDNoise2D.X!.length)); if (JThrowable.pending !== null) return 0.0;
        let square: f64 = weight * weight;
        return square * square * (x * JArrays.get(GDNoise2D.X, gradient) + y * JArrays.get(GDNoise2D.Y, gradient));
    }
    

    value(x: f64, y: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let skew: f64 = (x + y) * GDNoise2D.SKEW;
        let i: i32 = JMath.toInt(JMath.floor(x + skew)); if (JThrowable.pending !== null) return 0.0;
        let j: i32 = JMath.toInt(JMath.floor(y + skew)); if (JThrowable.pending !== null) return 0.0;
        let unskew: f64 = (<f64>((i + j))) * GDNoise2D.UNSKEW;
        let a: f64 = x - (<f64>(i)) + unskew;
        let b: f64 = y - (<f64>(j)) + unskew;
        let stepX: i32 = (a > b ? 1 : 0);
        let stepY: i32 = 1 - stepX;
        let far: f64 = 2.0 * GDNoise2D.UNSKEW - 1.0;
        let total: f64 = this.contribution(i, j, a, b) + this.contribution(i + stepX, j + stepY, a - (<f64>(stepX)) + GDNoise2D.UNSKEW, b - (<f64>(stepY)) + GDNoise2D.UNSKEW) + this.contribution(i + 1, j + 1, a + far, b + far); if (JThrowable.pending !== null) return 0.0;
        return JMath.max(-1.0, JMath.min(1.0, 70.0 * total));
    }
}

