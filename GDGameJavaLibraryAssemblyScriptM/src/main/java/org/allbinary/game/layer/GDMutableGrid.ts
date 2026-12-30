// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import java.util.Arrays
// import javax.microedition.lcdui.Image

// One editable square-tile layer, with shared visual and platform state. 
@global export class GDMutableGrid extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDMutableGrid";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDMutableGrid.jclinitDone) return;
        const jsaved = JThrowable.take(); GDMutableGrid.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDMutableGrid.jclinitDone = true;
        GDMutableGrid.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDMutableGrid | null = null;
    static get EMPTY(): GDMutableGrid | null {
        GDMutableGrid.jclinit();
        return GDMutableGrid.jv_EMPTY;
    }
    static set EMPTY(value: GDMutableGrid | null) {
        GDMutableGrid.jclinit();
        GDMutableGrid.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDMutableGrid.jv_EMPTY = new GDMutableGrid().jinit_GDMutableGrid_0();
    }
    columns: i32 = 0;
    rows: i32 = 0;
    size: i32 = 0;
    stride: i32 = 0;
    ids: StaticArray<i32> | null = null;
    source: StaticArray<i32> | null = null;
    picture: StaticArray<i32> | null = null;
    solid: StaticArray<bool> | null = null;
    bounds: StaticArray<i32> | null = null;

    jfields_GDMutableGrid(): void {
    
    
    
    
    this.ids = new StaticArray<i32>(0);
    this.source = new StaticArray<i32>(0);
    this.picture = new StaticArray<i32>(0);
    this.solid = new StaticArray<bool>(0);
    this.bounds = new StaticArray<i32>(0);
    }
    

    jinit_GDMutableGrid_0(): GDMutableGrid {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDMutableGrid();
        return this;
    }
    

    jinit_GDMutableGrid_7(map: GDGameLayer | null, resource: string | null, columns: i32, rows: i32, size: i32, cells: string | null, collision: string | null): GDMutableGrid {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDMutableGrid();
        this.columns = columns;
        this.rows = rows;
        this.size = size;
        let image: Image | null = GDWorldImage.load(resource); if (JThrowable.pending !== null) return this;
        { const jt = image!.getWidth(); if (JThrowable.pending !== null) return this; this.stride = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = new StaticArray<i32>(this.stride * image!.getHeight()); if (JThrowable.pending !== null) return this; this.source = jt; }; if (JThrowable.pending !== null) return this;
        image!.getRGB(this.source, 0, this.stride, 0, 0, this.stride, image!.getHeight()); if (JThrowable.pending !== null) return this;
        { const jt = new StaticArray<bool>(jidiv(<i32>(this.stride), <i32>(size)) * (jidiv(<i32>(image!.getHeight()), <i32>(size)))); if (JThrowable.pending !== null) return this; this.solid = jt; }; if (JThrowable.pending !== null) return this;
        const jiterable_1 = JString.split1(collision, ","); if (JThrowable.pending !== null) return this;
        const jiterator_1 = jiterable_1!.iterator()!;
        while (jiterator_1.hasNext()) {
            let token: string | null = changetype<string | null>(jiterator_1.next());
            if (!JString.isEmpty0(jsnp(JString.trim0(token)))) { if (JThrowable.pending !== null) return this;
                JArrays.put(this.solid, JInteger.parseInt1(JString.trim0(token)), true); if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        this.picture = new StaticArray<i32>(columns * rows * size * size);
        let tokens: StaticArray<string | null> | null = JString.split1(cells, ","); if (JThrowable.pending !== null) return this;
        if (tokens!.length != columns * rows) {
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1("Bad grid length")); return this; }
        } if (JThrowable.pending !== null) return this;
        this.ids = new StaticArray<i32>(tokens!.length);
        for (let i: i32 = 0; i < this.ids!.length; i++) {
            JArrays.put(this.ids, i, JInteger.parseInt1(JArrays.get(tokens, i))); if (JThrowable.pending !== null) return this;
            this.copyCell(i); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        this.rebuild(map); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    copyCell(at: i32): void {
        if (JThrowable.pending !== null) return;
        let id: i32 = JArrays.get(this.ids, at); if (JThrowable.pending !== null) return;
        let across: i32 = jidiv(<i32>(this.stride), <i32>(this.size)); if (JThrowable.pending !== null) return;
        let from: i32 = (jidiv(<i32>(id), <i32>(across)) * this.stride + jirem(<i32>(id), <i32>(across))) * this.size; if (JThrowable.pending !== null) return;
        let width: i32 = this.columns * this.size;
        let to: i32 = (jidiv(<i32>(at), <i32>(this.columns)) * width + jirem(<i32>(at), <i32>(this.columns))) * this.size; if (JThrowable.pending !== null) return;
        for (let y: i32 = 0; y < this.size; y++) {
            if (id < 0) {
                JArrays.fill(this.picture, to + y * width, to + y * width + this.size, 0); if (JThrowable.pending !== null) return;
            } else {
                JSystem.arraycopy(this.source, from + y * this.stride, this.picture, to + y * width, this.size); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    rebuild(map: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        jnp(JArrays.get(map!.worldImage, 0)).setFrame(this.picture); if (JThrowable.pending !== null) return;
        let rectangles: StaticArray<i32> | null = new StaticArray<i32>(this.ids!.length * 4);
        let used: i32 = 0;
        for (let i: i32 = 0; i < this.ids!.length; i++) {
            let id: i32 = JArrays.get(this.ids, i); if (JThrowable.pending !== null) return;
            if (id < 0 || !JArrays.get(this.solid, id)) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            let x: i32 = jirem(<i32>(i), <i32>(this.columns)); if (JThrowable.pending !== null) return;
            let y: i32 = jidiv(<i32>(i), <i32>(this.columns)); if (JThrowable.pending !== null) return;
            let left: i32 = x * map!.gdObject!.width / this.columns; if (JThrowable.pending !== null) return;
            let top: i32 = y * map!.gdObject!.height / this.rows; if (JThrowable.pending !== null) return;
            JArrays.put(rectangles, used++, left); if (JThrowable.pending !== null) return;
            JArrays.put(rectangles, used++, top); if (JThrowable.pending !== null) return;
            JArrays.put(rectangles, used++, (x + 1) * map!.gdObject!.width / this.columns - left); if (JThrowable.pending !== null) return;
            JArrays.put(rectangles, used++, (y + 1) * map!.gdObject!.height / this.rows - top); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        { const jt = JArrays.copyOf(rectangles, used); if (JThrowable.pending !== null) return; this.bounds = jt; }; if (JThrowable.pending !== null) return;
        { const jo = map; const jt = JArrays.copyOf(this.bounds, this.bounds!.length); if (JThrowable.pending !== null) return; jo!.tileSurfaces = jt; }; if (JThrowable.pending !== null) return;
        for (let r: i32 = 0; r < used; r += 4) {
            { const ja = map!.tileSurfaces; const ji = r + 2; const jl = JArrays.at(ja, ji)[JArrays.ci]; const jt = JArrays.get(map!.tileSurfaces, r); if (JThrowable.pending !== null) return; JArrays.put(ja, ji, jl + jt); }; if (JThrowable.pending !== null) return;
            { const ja = map!.tileSurfaces; const ji = r + 3; const jl = JArrays.at(ja, ji)[JArrays.ci]; const jt = JArrays.get(map!.tileSurfaces, r + 1); if (JThrowable.pending !== null) return; JArrays.put(ja, ji, jl + jt); }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    at(map: GDGameLayer | null, cursor: GDGameLayer | null): i32 {
        if (JThrowable.pending !== null) return 0;
        let x: i32 = cursor!.gdObject!.CenterX() - map!.gdObject!.X(); if (JThrowable.pending !== null) return 0;
        let y: i32 = cursor!.gdObject!.CenterY() - map!.gdObject!.Y(); if (JThrowable.pending !== null) return 0;
        if (x < 0 || y < 0 || x >= map!.gdObject!.width || y >= map!.gdObject!.height) {
            return -1;
        }
        return (y * this.rows / map!.gdObject!.height) * this.columns + x * this.columns / map!.gdObject!.width;
    }
    

    id(cell: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return (cell < 0 || cell >= this.ids!.length ? -1 : JArrays.get(this.ids, cell));
    }
    

    set(map: GDGameLayer | null, cell: i32, value: i32): void {
        if (JThrowable.pending !== null) return;
        if (cell < 0 || cell >= this.ids!.length || value < -1 || value >= this.solid!.length || JArrays.get(this.ids, cell) == value) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        JArrays.put(this.ids, cell, value); if (JThrowable.pending !== null) return;
        this.copyCell(cell); if (JThrowable.pending !== null) return;
        this.rebuild(map); if (JThrowable.pending !== null) return;
    }
    

    snap(map: GDGameLayer | null, cursor: GDGameLayer | null, cell: i32): void {
        if (JThrowable.pending !== null) return;
        if (cell < 0) {
            return;
        }
        let x: i32 = map!.gdObject!.X() + (2 * (jirem(<i32>(cell), <i32>(this.columns))) + 1) * map!.gdObject!.width / (2 * this.columns); if (JThrowable.pending !== null) return;
        let y: i32 = map!.gdObject!.Y() + (2 * (jidiv(<i32>(cell), <i32>(this.columns))) + 1) * map!.gdObject!.height / (2 * this.rows); if (JThrowable.pending !== null) return;
        cursor!.setPosition(x - cursor!.gdObject!.width / 2, y - cursor!.gdObject!.height / 2, cursor!.getZP()); if (JThrowable.pending !== null) return;
        cursor!.updateGDObject(0); if (JThrowable.pending !== null) return;
    }
}

