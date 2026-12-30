// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import java.util.Arrays
// import javax.microedition.lcdui.Graphics

// Inverse-square samples in scene space. Render and collision share the same threshold contour. 
@global export class GDMarchingField extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDMarchingField";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDMarchingField.jclinitDone) return;
        const jsaved = JThrowable.take(); GDMarchingField.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDMarchingField.jclinitDone = true;
        GDMarchingField.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDMarchingField | null = null;
    static get EMPTY(): GDMarchingField | null {
        GDMarchingField.jclinit();
        return GDMarchingField.jv_EMPTY;
    }
    static set EMPTY(value: GDMarchingField | null) {
        GDMarchingField.jclinit();
        GDMarchingField.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDMarchingField.jv_EMPTY = new GDMarchingField().jinit_GDMarchingField_4(0, 0, 1, 1);
    }
    cellWidth_f: f64 = 0.0;
    cellHeight_f: f64 = 0.0;
    threshold_f: f64 = 0.0;
    outside: bool = false;
    interpolated: bool = false;
    territoryBorder: f64 = 0.0;
    values: StaticArray<StaticArray<f64> | null> | null = null;
    width_f: i32 = 0;
    height_f: i32 = 0;
    runs: StaticArray<i32> | null = null;
    bounds: StaticArray<i32> | null = null;
    dirty: bool = false;
    hitboxesDirty: bool = false;
    pixels: StaticArray<i32> | null = null;
    fill: i32 = 0;
    firstRow: i32 = 0;
    lastRow: i32 = 0;
    floodQueue: StaticArray<i32> | null = null;

    jfields_GDMarchingField(): void {
    
    
    this.threshold_f = 1.0;
    this.outside = false;
    this.interpolated = false;
    this.territoryBorder = 19.0;
    
    
    
    this.runs = new StaticArray<i32>(0);
    this.bounds = new StaticArray<i32>(0);
    this.dirty = false;
    this.hitboxesDirty = false;
    this.pixels = new StaticArray<i32>(0);
    this.fill = 0;
    this.firstRow = 0;
    this.lastRow = 0;
    this.floodQueue = new StaticArray<i32>(0);
    }
    

    setFill(red: i32, green: i32, blue: i32, alpha: i32): void {
        if (JThrowable.pending !== null) return;
        this.fill = (alpha << 24) | (red << 16) | (green << 8) | blue;
        this.pixels = new StaticArray<i32>(this.width_f * this.height_f);
        this.dirty = true;
    }
    

    fillOpacity(): i32 {
        return this.fill >>> 24;
    }
    

    setFillColor(color: i32): void {
        if (JThrowable.pending !== null) return;
        let next: i32 = (this.fill & (<i32><u32>0xff000000)) | (color & 0xffffff);
        if (this.fill != next && this != GDMarchingField.EMPTY) {
            this.fill = next;
            this.dirty = true;
        }
    }
    

    setFillOpacity(opacity: i32): void {
        if (JThrowable.pending !== null) return;
        let next: i32 = (this.fill & 0xffffff) | (JMath.max(0, JMath.min(255, opacity)) << 24); if (JThrowable.pending !== null) return;
        if (this.fill != next && this != GDMarchingField.EMPTY) {
            this.fill = next;
            this.dirty = true;
        }
    }
    

    threshold(): f64 {
        return this.threshold_f;
    }
    

    cellWidth(): f64 {
        return this.cellWidth_f;
    }
    

    cellHeight(): f64 {
        return this.cellHeight_f;
    }
    

    fillOutside(): bool {
        return this.outside;
    }
    

    setInterpolated(value: bool): void {
        if (JThrowable.pending !== null) return;
        this.interpolated = value;
    }
    

    setThreshold(threshold: f64): void {
        if (JThrowable.pending !== null) return;
        if (this != GDMarchingField.EMPTY && this.threshold_f != threshold) {
            this.threshold_f = threshold;
            this.dirty = true;
            this.hitboxesDirty = true;
        }
    }
    

    setFillOutside(value: bool): void {
        if (JThrowable.pending !== null) return;
        if (this != GDMarchingField.EMPTY && this.outside != value) {
            this.outside = value;
            this.dirty = true;
        }
    }
    

    setCellSize(width: f64, height: f64): void {
        if (JThrowable.pending !== null) return;
        if (this == GDMarchingField.EMPTY || width < 1.0 || height < 1.0 || JDouble.isNaN(width) || JDouble.isNaN(height)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (width != this.cellWidth_f || height != this.cellHeight_f) {
            this.cellWidth_f = width;
            this.cellHeight_f = height;
            if (this.interpolated) {
                this.clear(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.dirty = true;
            this.hitboxesDirty = true;
        } if (JThrowable.pending !== null) return;
    }
    

    valueAt(x: f64, y: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let column: i32 = JMath.toInt(JMath.floor(x / this.cellWidth_f)); if (JThrowable.pending !== null) return 0.0;
        let row: i32 = JMath.toInt(JMath.floor(y / this.cellHeight_f)); if (JThrowable.pending !== null) return 0.0;
        if (row < 0 || column < 0 || row >= this.values!.length || column >= JArrays.lenp(JArrays.get(this.values, 0))) { if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if (!this.interpolated) {
            return JArrays.get(JArrays.get(this.values, row), column);
        } if (JThrowable.pending !== null) return 0.0;
        if (row + 1 >= this.rows() || column + 1 >= this.columns()) { if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        let gridX: f64 = x / this.cellWidth_f; if (JThrowable.pending !== null) return 0.0;
        let gridY: f64 = y / this.cellHeight_f; if (JThrowable.pending !== null) return 0.0;
        let weighted: f64 = 0.0;
        let total: f64 = 0.0;
        for (let v: i32 = row; v <= row + 1; v++) {
            for (let u: i32 = column; u <= column + 1; u++) {
                let distance: f64 = JMath.hypot((<f64>(u)) - gridX, (<f64>(v)) - gridY); if (JThrowable.pending !== null) return 0.0;
                if (distance == 0.0) {
                    return JArrays.get(JArrays.get(this.values, v), u);
                } if (JThrowable.pending !== null) return 0.0;
                { const jt = JArrays.get(JArrays.get(this.values, v), u) / distance; if (JThrowable.pending !== null) return 0.0; weighted += jt; }; if (JThrowable.pending !== null) return 0.0;
                { const jt = 1.0 / distance; if (JThrowable.pending !== null) return 0.0; total += jt; }; if (JThrowable.pending !== null) return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return weighted / total;
    }
    

    contains(x: f64, y: f64): bool {
        if (JThrowable.pending !== null) return false;
        if (this.interpolated && this.outside) {
            return this.valueAt(x, y) < this.threshold_f;
        } if (JThrowable.pending !== null) return false;
        return this.valueAt(x, y) > this.threshold_f;
    }
    

    initializeTerritory(border: f64): void {
        if (JThrowable.pending !== null) return;
        if (this == GDMarchingField.EMPTY) {
            return;
        }
        this.territoryBorder = border;
        this.clear(); if (JThrowable.pending !== null) return;
        this.stroke_7(0, 0, this.width_f, 0, border, 1.5, false); if (JThrowable.pending !== null) return;
        this.stroke_7(this.width_f, 0, this.width_f, this.height_f, border, 1.5, false); if (JThrowable.pending !== null) return;
        this.stroke_7(this.width_f, this.height_f, 0, this.height_f, border, 1.5, false); if (JThrowable.pending !== null) return;
        this.stroke_7(0, this.height_f, 0, 0, border, 1.5, false); if (JThrowable.pending !== null) return;
        this.draw(); if (JThrowable.pending !== null) return;
        this.updateHitboxes(); if (JThrowable.pending !== null) return;
    }
    

    completion(): i32 {
        if (JThrowable.pending !== null) return 0;
        let start: f64 = this.territoryBorder * 1.5;
        let strideX: f64 = ((<f64>(this.width_f)) - 2.0 * start) / 9.0; if (JThrowable.pending !== null) return 0;
        let strideY: f64 = ((<f64>(this.height_f)) - 2.0 * start) / 9.0; if (JThrowable.pending !== null) return 0;
        let count: i32 = 0;
        for (let y: i32 = 0; y < 10; y++) {
            for (let x: i32 = 0; x < 10; x++) {
                if (this.valueAt(start + (<f64>(x)) * strideX, start + (<f64>(y)) * strideY) > 1.0) { if (JThrowable.pending !== null) return 0;
                    count++;
                } if (JThrowable.pending !== null) return 0;
            } if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        return count;
    }
    

    visit(x: i32, y: i32, threshold: f64, fillValue: f64, erase: bool, count: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        if (x < 0 || x >= this.columns() || y < 0 || y >= this.rows()) { if (JThrowable.pending !== null) return 0;
            return count;
        } if (JThrowable.pending !== null) return 0;
        let old: f64 = JArrays.get(JArrays.get(this.values, y), x); if (JThrowable.pending !== null) return 0;
        if (old == fillValue || ((erase ? old <= threshold : old >= threshold))) {
            return count;
        }
        JArrays.put(JArrays.get(this.values, y), x, fillValue); if (JThrowable.pending !== null) return 0;
        JArrays.put(this.floodQueue, count, y * this.columns() + x); if (JThrowable.pending !== null) return 0;
        return count + 1;
    }
    

    flood(originX: f64, originY: f64, limit: f64, thickness: f64, cappingRatio: f64, erase: bool): void {
        if (JThrowable.pending !== null) return;
        if (this == GDMarchingField.EMPTY) {
            return;
        }
        let columns: i32 = this.columns(); if (JThrowable.pending !== null) return;
        let rows: i32 = this.rows(); if (JThrowable.pending !== null) return;
        if (this.floodQueue!.length < rows * columns) {
            this.floodQueue = new StaticArray<i32>(rows * columns);
        }
        let radius: f64 = thickness / this.cellWidth_f; if (JThrowable.pending !== null) return;
        let fillValue: f64 = (erase ? 0 : JMath.max(limit, radius * radius * 1024.0 * 1024.0)); if (JThrowable.pending !== null) return;
        let count: i32 = this.visit((<i32>(JMath.round(originX / this.cellWidth_f))), (<i32>(JMath.round(originY / this.cellHeight_f))), limit, fillValue, erase, 0); if (JThrowable.pending !== null) return;
        if (count == 0) {
            return;
        }
        for (let i: i32 = 0; i < count; i++) {
            let x: i32 = jirem(<i32>(JArrays.get(this.floodQueue, i)), <i32>(columns)); if (JThrowable.pending !== null) return;
            let y: i32 = jidiv(<i32>(JArrays.get(this.floodQueue, i)), <i32>(columns)); if (JThrowable.pending !== null) return;
            { const jt = this.visit(x - 1, y, limit, fillValue, erase, count); if (JThrowable.pending !== null) return; count = jt; }; if (JThrowable.pending !== null) return;
            { const jt = this.visit(x + 1, y, limit, fillValue, erase, count); if (JThrowable.pending !== null) return; count = jt; }; if (JThrowable.pending !== null) return;
            { const jt = this.visit(x, y - 1, limit, fillValue, erase, count); if (JThrowable.pending !== null) return; count = jt; }; if (JThrowable.pending !== null) return;
            { const jt = this.visit(x, y + 1, limit, fillValue, erase, count); if (JThrowable.pending !== null) return; count = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (cappingRatio > 0.0 && thickness > 0.0) {
            for (let i: i32 = 0; i < count; i++) {
                let x: i32 = jirem(<i32>(JArrays.get(this.floodQueue, i)), <i32>(columns)); if (JThrowable.pending !== null) return;
                let y: i32 = jidiv(<i32>(JArrays.get(this.floodQueue, i)), <i32>(columns)); if (JThrowable.pending !== null) return;
                if ((x > 0 && JArrays.get(JArrays.get(this.values, y), x - 1) != fillValue) || (x + 1 < columns && JArrays.get(JArrays.get(this.values, y), x + 1) != fillValue) || (y > 0 && JArrays.get(JArrays.get(this.values, y - 1), x) != fillValue) || (y + 1 < rows && JArrays.get(JArrays.get(this.values, y + 1), x) != fillValue)) { if (JThrowable.pending !== null) return;
                    this.stroke_7((<f64>(x)) * this.cellWidth_f, (<f64>(y)) * this.cellHeight_f, (<f64>(x)) * this.cellWidth_f, (<f64>(y)) * this.cellHeight_f, thickness, cappingRatio, erase); if (JThrowable.pending !== null) return;
                    JArrays.put(JArrays.get(this.values, y), x, fillValue); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    

    width(): i32 {
        return this.width_f;
    }
    

    height(): i32 {
        return this.height_f;
    }
    

    columns(): i32 {
        return JArrays.lenp(JArrays.get(this.values, 0));
    }
    

    rows(): i32 {
        return this.values!.length;
    }
    

    setGridValue(column: i32, row: i32, value: f64): void {
        if (JThrowable.pending !== null) return;
        if (this == GDMarchingField.EMPTY || column < 0 || row < 0 || column >= this.columns() || row >= this.rows()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (JArrays.get(JArrays.get(this.values, row), column) != value) { if (JThrowable.pending !== null) return;
            JArrays.put(JArrays.get(this.values, row), column, value); if (JThrowable.pending !== null) return;
            this.dirty = true;
            this.hitboxesDirty = true;
        } if (JThrowable.pending !== null) return;
    }
    

    transform(coefficient: f64, offset: f64): void {
        if (JThrowable.pending !== null) return;
        if (this == GDMarchingField.EMPTY) {
            return;
        }
        const jiterable_1 = this.values;
        for (let jindex_1: i32 = 0; jindex_1 < jiterable_1!.length; jindex_1++) {
            let row: StaticArray<f64> | null = jiterable_1![jindex_1];
            for (let x: i32 = 0; x < row!.length; x++) {
                JArrays.put(row, x, (coefficient == 0.0 ? offset : coefficient * JArrays.get(row, x) + offset)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    

    clamp(minimum: f64, maximum: f64): void {
        if (JThrowable.pending !== null) return;
        if (this == GDMarchingField.EMPTY) {
            return;
        }
        const jiterable_2 = this.values;
        for (let jindex_2: i32 = 0; jindex_2 < jiterable_2!.length; jindex_2++) {
            let row: StaticArray<f64> | null = jiterable_2![jindex_2];
            for (let x: i32 = 0; x < row!.length; x++) {
                JArrays.put(row, x, JMath.max(minimum, JMath.min(maximum, JArrays.get(row, x)))); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    

    static combine(old: f64, value: f64, operation: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        switch (operation) {
            case "Addition":
                return old + value;
            case "Subtraction":
                return old - value;
            case "Multiplication":
                return old * value;
            case "Minimum":
                return JMath.min(old, value);
            default:
                return JMath.max(old, value);
        } if (JThrowable.pending !== null) return 0.0;
        return 0.0;
    }
    

    hill(centerX: f64, centerY: f64, height: f64, radius: f64, opacity: f64, cappingRatio: f64, operation: string | null): void {
        if (JThrowable.pending !== null) return;
        if (this == GDMarchingField.EMPTY || radius <= 0.0) {
            return;
        }
        let peak: f64 = JMath.max(1, height); if (JThrowable.pending !== null) return;
        let scale: f64 = JMath.log(peak) * this.cellWidth_f * this.cellWidth_f / (radius * radius); if (JThrowable.pending !== null) return;
        let reach: f64 = radius * cappingRatio;
        let firstX: i32 = JMath.max(0, JMath.toInt(JMath.floor((centerX - reach) / this.cellWidth_f))); if (JThrowable.pending !== null) return;
        let lastX: i32 = JMath.min(this.columns() - 1, JMath.toInt(JMath.ceil((centerX + reach) / this.cellWidth_f))); if (JThrowable.pending !== null) return;
        let firstY: i32 = JMath.max(0, JMath.toInt(JMath.floor((centerY - reach) / this.cellHeight_f))); if (JThrowable.pending !== null) return;
        let lastY: i32 = JMath.min(this.rows() - 1, JMath.toInt(JMath.ceil((centerY + reach) / this.cellHeight_f))); if (JThrowable.pending !== null) return;
        for (let y: i32 = firstY; y <= lastY; y++) {
            let dy: f64 = (<f64>(y)) - centerY / this.cellHeight_f; if (JThrowable.pending !== null) return;
            for (let x: i32 = firstX; x <= lastX; x++) {
                let dx: f64 = (<f64>(x)) - centerX / this.cellWidth_f; if (JThrowable.pending !== null) return;
                let distanceSquared: f64 = JMath.max(1.0 / (<f64>((1024 * 1024))), dx * dx + dy * dy); if (JThrowable.pending !== null) return;
                let strength: f64 = opacity * peak * JMath.exp(-distanceSquared * scale); if (JThrowable.pending !== null) return;
                this.setGridValue(x, y, GDMarchingField.combine(JArrays.get(JArrays.get(this.values, y), x), strength, operation)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    normal(pointX: f64, pointY: f64, component: i32): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (pointX < 0.0 || pointY < 0.0 || pointX > (<f64>(this.width_f)) || pointY > (<f64>(this.height_f))) {
            return 0.0;
        }
        if (this.rows() < 3 || this.columns() < 3) { if (JThrowable.pending !== null) return 0.0;
            return (<f64>((component == 2 ? 1 : 0)));
        } if (JThrowable.pending !== null) return 0.0;
        let gridX: f64 = JMath.max(1, JMath.min(this.columns() - 2, pointX / this.cellWidth_f)); if (JThrowable.pending !== null) return 0.0;
        let gridY: f64 = JMath.max(1, JMath.min(this.rows() - 2, pointY / this.cellHeight_f)); if (JThrowable.pending !== null) return 0.0;
        let column: i32 = JMath.toInt(gridX);
        let row: i32 = JMath.toInt(gridY);
        let nx: f64 = 0.0;
        let ny: f64 = 0.0;
        let nz: f64 = 0.0;
        for (let y: i32 = row; ((<f64>(y)) <= JMath.ceil(gridY)) && JThrowable.pending === null; y++) {
            for (let x: i32 = column; ((<f64>(x)) <= JMath.ceil(gridX)) && JThrowable.pending === null; x++) {
                let z: f64 = JArrays.get(JArrays.get(this.values, y), x); if (JThrowable.pending !== null) return 0.0;
                let left: f64 = JArrays.get(JArrays.get(this.values, y), x - 1) - z; if (JThrowable.pending !== null) return 0.0;
                let right: f64 = JArrays.get(JArrays.get(this.values, y), x + 1) - z; if (JThrowable.pending !== null) return 0.0;
                let top: f64 = JArrays.get(JArrays.get(this.values, y - 1), x) - z; if (JThrowable.pending !== null) return 0.0;
                let bottom: f64 = JArrays.get(JArrays.get(this.values, y + 1), x) - z; if (JThrowable.pending !== null) return 0.0;
                let l: f64 = 1.0 / JMath.hypot(1, left); if (JThrowable.pending !== null) return 0.0;
                let r: f64 = 1.0 / JMath.hypot(1, right); if (JThrowable.pending !== null) return 0.0;
                let t: f64 = 1.0 / JMath.hypot(1, top); if (JThrowable.pending !== null) return 0.0;
                let b: f64 = 1.0 / JMath.hypot(1, bottom); if (JThrowable.pending !== null) return 0.0;
                let distance: f64 = JMath.hypot(gridX - (<f64>(x)), gridY - (<f64>(y))); if (JThrowable.pending !== null) return 0.0;
                let weight: f64 = (distance == 0.0 ? 1 : 1.0 / distance); if (JThrowable.pending !== null) return 0.0;
                nx += (left * l - right * r) * (t + b) * weight;
                ny += (top * t - bottom * b) * (l + r) * weight;
                nz += (l + r) * (t + b) * weight;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        let length: f64 = JMath.sqrt(nx * nx + ny * ny + nz * nz); if (JThrowable.pending !== null) return 0.0;
        if (length == 0.0) {
            return (<f64>((component == 2 ? 1 : 0)));
        }
        return ((component == 0 ? nx : (component == 1 ? ny : nz))) / length;
    }
    

    merge(source: GDMarchingField | null, operation: string | null): void {
        if (JThrowable.pending !== null) return;
        if (this == GDMarchingField.EMPTY || source == GDMarchingField.EMPTY) {
            return;
        }
        let rows: i32 = JMath.min(this.values!.length, source!.values!.length); if (JThrowable.pending !== null) return;
        let columns: i32 = JMath.min(JArrays.lenp(JArrays.get(this.values, 0)), JArrays.lenp(JArrays.get(source!.values, 0))); if (JThrowable.pending !== null) return;
        for (let row: i32 = 0; row < rows; row++) {
            let output: StaticArray<f64> | null = JArrays.get(this.values, row); if (JThrowable.pending !== null) return;
            let input: StaticArray<f64> | null = JArrays.get(source!.values, row); if (JThrowable.pending !== null) return;
            for (let column: i32 = 0; column < columns; column++) {
                let old: f64 = JArrays.get(output, column); if (JThrowable.pending !== null) return;
                let value: f64 = JArrays.get(input, column); if (JThrowable.pending !== null) return;
                JArrays.put(output, column, GDMarchingField.combine(old, value, operation)); if (JThrowable.pending !== null) return;
                if (JArrays.get(output, column) != old) { if (JThrowable.pending !== null) return;
                    this.dirty = true;
                    this.hitboxesDirty = true;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    clear(): void {
        if (JThrowable.pending !== null) return;
        let columns: i32 = 1 + JMath.toInt(JMath.ceil((<f64>(this.width_f)) / this.cellWidth_f)); if (JThrowable.pending !== null) return;
        let rows: i32 = 1 + JMath.toInt(JMath.ceil((<f64>(this.height_f)) / this.cellHeight_f)); if (JThrowable.pending !== null) return;
        if (this.values!.length != rows || JArrays.lenp(JArrays.get(this.values, 0)) != columns) { if (JThrowable.pending !== null) return;
            this.values = JArrays.new2<f64>(rows, columns);
        } else { if (JThrowable.pending !== null) return;
            const jiterable_3 = this.values;
            for (let jindex_3: i32 = 0; jindex_3 < jiterable_3!.length; jindex_3++) {
                let row: StaticArray<f64> | null = jiterable_3![jindex_3];
                JArrays.fill(row, 0.0); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    

    jinit_GDMarchingField_4(width: i32, height: i32, cellWidth: i32, cellHeight: i32): GDMarchingField {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDMarchingField();
        this.width_f = width;
        this.height_f = height;
        { const jt = JMath.max(1, cellWidth); if (JThrowable.pending !== null) return this; this.cellWidth_f = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = JMath.max(1, cellHeight); if (JThrowable.pending !== null) return this; this.cellHeight_f = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = JArrays.new2<f64>(1 + JMath.toInt(JMath.ceil((<f64>(height)) / this.cellHeight_f)), 1 + JMath.toInt(JMath.ceil((<f64>(width)) / this.cellWidth_f))); if (JThrowable.pending !== null) return this; this.values = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
    

    stroke_7(startX: f64, startY: f64, endX: f64, endY: f64, radius: f64, cap: f64, erase: bool): void {
        if (JThrowable.pending !== null) return;
        this.stroke_8(startX, startY, endX, endY, radius, cap, erase, false); if (JThrowable.pending !== null) return;
    }
    

    stroke_8(startX: f64, startY: f64, endX: f64, endY: f64, radius: f64, cap: f64, erase: bool, additive: bool): void {
        if (JThrowable.pending !== null) return;
        if (radius <= 0.0 || this == GDMarchingField.EMPTY) {
            return;
        }
        let dx: f64 = endX - startX;
        let dy: f64 = endY - startY;
        let length2: f64 = dx * dx + dy * dy;
        let r2: f64 = radius * radius;
        let reach: f64 = (cap <= 0.0 ? JDouble.POSITIVE_INFINITY : cap * radius);
        let firstX: i32 = JMath.max(0, JMath.toInt(JMath.ceil((JMath.min(startX, endX) - reach) / this.cellWidth_f))); if (JThrowable.pending !== null) return;
        let lastX: i32 = JMath.min(JArrays.lenp(JArrays.get(this.values, 0)) - 1, JMath.toInt(JMath.floor((JMath.max(startX, endX) + reach) / this.cellWidth_f))); if (JThrowable.pending !== null) return;
        let firstY: i32 = JMath.max(0, JMath.toInt(JMath.ceil((JMath.min(startY, endY) - reach) / this.cellHeight_f))); if (JThrowable.pending !== null) return;
        let lastY: i32 = JMath.min(this.values!.length - 1, JMath.toInt(JMath.floor((JMath.max(startY, endY) + reach) / this.cellHeight_f))); if (JThrowable.pending !== null) return;
        for (let row: i32 = firstY; row <= lastY; row++) {
            let y: f64 = (<f64>(row)) * this.cellHeight_f - startY;
            for (let col: i32 = firstX; col <= lastX; col++) {
                let x: f64 = (<f64>(col)) * this.cellWidth_f - startX;
                let t: f64 = (length2 == 0.0 ? 0 : JMath.max(0, JMath.min(1, (x * dx + y * dy) / length2))); if (JThrowable.pending !== null) return;
                let a: f64 = x - t * dx;
                let b: f64 = y - t * dy;
                let d2: f64 = a * a + b * b;
                if (cap > 0.0 && d2 > cap * cap * r2) {
                    continue;
                }
                let old: f64 = JArrays.get(JArrays.get(this.values, row), col); if (JThrowable.pending !== null) return;
                let strength: f64 = r2 / JMath.max(d2, 0.000001); if (JThrowable.pending !== null) return;
                let value: f64 = (erase ? JMath.min(old, d2 / r2) : (additive ? old + strength : JMath.max(old, strength))); if (JThrowable.pending !== null) return;
                if (old != value) {
                    JArrays.put(JArrays.get(this.values, row), col, value); if (JThrowable.pending !== null) return;
                    this.dirty = true;
                    this.hitboxesDirty = true;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    spans(vertical: bool): StaticArray<i32> | null {
        if (JThrowable.pending !== null) return null;
        let across: i32 = (vertical ? this.height_f : this.width_f);
        let along: i32 = (vertical ? this.width_f : this.height_f);
        let step: f64 = (vertical ? this.cellHeight_f : this.cellWidth_f);
        let stride: f64 = (vertical ? this.cellWidth_f : this.cellHeight_f);
        let axis: i32 = (vertical ? 1 : 0);
        let cells: i32 = ((vertical ? this.values!.length : JArrays.lenp(JArrays.get(this.values, 0)))) - 1; if (JThrowable.pending !== null) return null;
        let strips: i32 = ((vertical ? JArrays.lenp(JArrays.get(this.values, 0)) : this.values!.length)) - 1; if (JThrowable.pending !== null) return null;
        let inverse: bool = !vertical && this.outside;
        let result: StaticArray<i32> | null = new StaticArray<i32>(128);
        let size: i32 = 0;
        for (let offset: i32 = 0; offset < along; offset += 2) {
            let index: i32 = JMath.toInt(((<f64>(offset)) / stride)); if (JThrowable.pending !== null) return null;
            if (index >= strips) {
                break;
            }
            let fraction: f64 = JMath.min(1, ((<f64>(offset)) % stride + 0.5) / stride); if (JThrowable.pending !== null) return null;
            let start: i32 = -1;
            let previous: f64 = 0.0;
            let wasInside: bool = false;
            for (let i: i32 = 0; i <= cells; i++) {
                let lo: f64 = (vertical ? JArrays.get(JArrays.get(this.values, i), index) : JArrays.get(JArrays.get(this.values, index), i)); if (JThrowable.pending !== null) return null;
                let hi: f64 = (vertical ? JArrays.get(JArrays.get(this.values, i), index + 1) : JArrays.get(JArrays.get(this.values, index + 1), i)); if (JThrowable.pending !== null) return null;
                let value: f64 = lo + (hi - lo) * fraction;
                let inside: bool = inverse != (value >= this.threshold_f);
                if (inside != wasInside || (inside && i == cells)) {
                    let edge: i32 = 0;
                    if (inside && wasInside) {
                        edge = across;
                    } else if (i == 0) {
                        edge = 0;
                    } else {
                        { const jt = JMath.min(across, (<i32>(JMath.round(((<f64>(i - 1)) + (this.threshold_f - previous) / (value - previous)) * step)))); if (JThrowable.pending !== null) return null; edge = jt; }; if (JThrowable.pending !== null) return null;
                    } if (JThrowable.pending !== null) return null;
                    if (inside && !wasInside) {
                        start = edge;
                    }
                    wasInside = inside;
                    if (!inside || i == cells) {
                        if (size + 4 > result!.length) {
                            { const jt = JArrays.copyOf(result, result!.length * 2); if (JThrowable.pending !== null) return null; result = jt; }; if (JThrowable.pending !== null) return null;
                        } if (JThrowable.pending !== null) return null;
                        let end: i32 = (inside ? across : edge);
                        let thickness: i32 = JMath.min(2, along - offset); if (JThrowable.pending !== null) return null;
                        if (end == start) {
                            previous = value;
                            continue;
                        }
                        if (size >= 4 && JArrays.get(result, size - 4 + axis) == start && JArrays.get(result, size - 2 + axis) == end - start && JArrays.get(result, size - 3 - axis) + JArrays.get(result, size - 1 - axis) == offset) { if (JThrowable.pending !== null) return null;
                            JArrays.at(result, size - 1 - axis)[JArrays.ci] += thickness; if (JThrowable.pending !== null) return null;
                            previous = value;
                            continue;
                        } if (JThrowable.pending !== null) return null;
                        JArrays.put(result, size++, (vertical ? offset : start)); if (JThrowable.pending !== null) return null;
                        JArrays.put(result, size++, (vertical ? start : offset)); if (JThrowable.pending !== null) return null;
                        JArrays.put(result, size++, (vertical ? thickness : end - start)); if (JThrowable.pending !== null) return null;
                        JArrays.put(result, size++, (vertical ? end - start : thickness)); if (JThrowable.pending !== null) return null;
                    } if (JThrowable.pending !== null) return null;
                } if (JThrowable.pending !== null) return null;
                previous = value;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return JArrays.copyOf(result, size);
    }
    

    draw(): void {
        if (JThrowable.pending !== null) return;
        if (this.dirty) {
            { const jt = this.spans(false); if (JThrowable.pending !== null) return; this.runs = jt; }; if (JThrowable.pending !== null) return;
            if (this.pixels!.length > 0) {
                JArrays.fill(this.pixels, 0); if (JThrowable.pending !== null) return;
                this.firstRow = this.height_f;
                this.lastRow = 0;
                for (let i: i32 = 0; i < this.runs!.length; i += 4) {
                    let top: i32 = JArrays.get(this.runs, i + 1); if (JThrowable.pending !== null) return;
                    let bottom: i32 = top + JArrays.get(this.runs, i + 3); if (JThrowable.pending !== null) return;
                    { const jt = JMath.min(this.firstRow, top); if (JThrowable.pending !== null) return; this.firstRow = jt; }; if (JThrowable.pending !== null) return;
                    { const jt = JMath.max(this.lastRow, bottom); if (JThrowable.pending !== null) return; this.lastRow = jt; }; if (JThrowable.pending !== null) return;
                    for (let y: i32 = top; y < bottom; y++) {
                        let start: i32 = this.width_f * y + JArrays.get(this.runs, i); if (JThrowable.pending !== null) return;
                        JArrays.fill(this.pixels, start, start + JArrays.get(this.runs, i + 2), this.fill); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.dirty = false;
        } if (JThrowable.pending !== null) return;
    }
    

    updateHitboxes(): void {
        if (JThrowable.pending !== null) return;
        if (this.hitboxesDirty) {
            { const jt = this.spans(true); if (JThrowable.pending !== null) return; this.bounds = jt; }; if (JThrowable.pending !== null) return;
            this.hitboxesDirty = false;
        } if (JThrowable.pending !== null) return;
    }
    

    hitboxes(): StaticArray<i32> | null {
        return this.bounds;
    }
    

    paintFill(graphics: Graphics | null): void {
        if (JThrowable.pending !== null) return;
        if (this.lastRow > this.firstRow) {
            graphics!.drawRGB(this.pixels, this.firstRow * this.width_f, this.width_f, 0, this.firstRow, this.width_f, this.lastRow - this.firstRow, true); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paint(graphics: Graphics | null, image: GDWorldImage | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let spans: StaticArray<i32> | null = this.runs;
        for (let i: i32 = 0; i < spans!.length; i += 4) {
            image!.region(graphics, x, y, JArrays.get(spans, i), JArrays.get(spans, i + 1), JArrays.get(spans, i + 2), JArrays.get(spans, i + 3)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

