// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image

// Grid and map buttons use the authored tile order, including snake layouts. 
@global export class GDLevelSelector extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDLevelSelector";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDLevelSelector.jclinitDone) return;
        const jsaved = JThrowable.take(); GDLevelSelector.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDLevelSelector.jclinitDone = true;
        GDLevelSelector.jclinit_NONE(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_NONE: GDLevelSelector | null = null;
    static get NONE(): GDLevelSelector | null {
        GDLevelSelector.jclinit();
        return GDLevelSelector.jv_NONE;
    }
    static set NONE(value: GDLevelSelector | null) {
        GDLevelSelector.jclinit();
        GDLevelSelector.jv_NONE = value;
    }
    static jclinit_NONE(): void {
        GDLevelSelector.jv_NONE = new GDLevelSelector().jinit_GDLevelSelector_0();
    }
    positions: StaticArray<i32> | null = null;
    total: i32 = 0;
    slots: i32 = 0;
    atlas: StaticArray<Image | null> | null = null;
    showStars: bool = false;
    stars: StaticArray<Object | null> | null = null;
    unlocked: i32 = 0;
    chosen: i32 = 0;
    page: i32 = 0;

    jfields_GDLevelSelector(): void {
    
    
    
    
    
    this.stars = new StaticArray<Object | null>(0);
    
    this.chosen = 0;
    this.page = 0;
    }
    

    jinit_GDLevelSelector_0(): GDLevelSelector {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDLevelSelector();
        this.positions = new StaticArray<i32>(0);
        this.total = 0;
        this.slots = 0;
        this.atlas = new StaticArray<Image | null>(0);
        this.showStars = false;
        return this;
    }
    

    jinit_GDLevelSelector_5(resource: string | null, count: i32, available: i32, showStars: bool, positions: StaticArray<i32> | null): GDLevelSelector {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDLevelSelector();
        this.positions = positions;
        this.total = count;
        this.unlocked = available;
        this.slots = positions!.length / 2 - 3; if (JThrowable.pending !== null) return this;
        this.showStars = showStars;
        { const jt = StaticArray.fromArray<Image | null>([GDWorldImage.load(resource)]); if (JThrowable.pending !== null) return this; this.atlas = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
    

    setStars(values: StaticArray<Object | null> | null): void {
        if (JThrowable.pending !== null) return;
        this.stars = values;
    }
    

    goToLevel(level: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.slots > 0) {
            { const jt = JMath.max(0, JMath.min(level, this.total) - 1) / this.slots; if (JThrowable.pending !== null) return; this.page = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    click(x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < this.slots + 2; i++) {
            let dx: i32 = x - JArrays.get(this.positions, i * 2); if (JThrowable.pending !== null) return;
            let dy: i32 = y - JArrays.get(this.positions, i * 2 + 1); if (JThrowable.pending !== null) return;
            let size: i32 = (i < this.slots ? 96 : 64);
            if (dx < 0 || dy < 0 || dx >= size || dy >= size) {
                continue;
            }
            if (i == this.slots) {
                { const jt = JMath.max(0, this.page - 1); if (JThrowable.pending !== null) return; this.page = jt; }; if (JThrowable.pending !== null) return;
            } else if (i > this.slots) {
                if ((this.page + 1) * this.slots < this.total) {
                    this.page++;
                }
            } else {
                let level: i32 = this.page * this.slots + i + 1;
                if (level <= this.unlocked && level <= this.total) {
                    this.chosen = level;
                }
            } if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
    }
    

    region(graphics: Graphics | null, index: i32, width: i32, height: i32, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        graphics!.drawRegion(JArrays.get(this.atlas, 0), index % 10 * 96, index / 10 * 96, width, height, 0, x, y, Graphics.TOP | Graphics.LEFT); if (JThrowable.pending !== null) return;
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < this.slots; i++) {
            let level: i32 = this.page * this.slots + i + 1;
            if (level > this.total) {
                break;
            }
            let left: i32 = x + JArrays.get(this.positions, 2 * i); if (JThrowable.pending !== null) return;
            let top: i32 = y + JArrays.get(this.positions, 2 * i + 1); if (JThrowable.pending !== null) return;
            this.region(graphics, (level <= this.unlocked ? level : 0), 96, 96, left, top); if (JThrowable.pending !== null) return;
            if (this.showStars) {
                let score: i32 = (level <= this.stars!.length && (JArrays.get(this.stars, level - 1) instanceof JNumber) ? jnp((changetype<JNumber | null>(JArrays.get(this.stars, level - 1)))).intValue() : 0); if (JThrowable.pending !== null) return;
                this.region(graphics, this.total + 1 + JMath.max(0, JMath.min(3, score)), 91, 35, left + 2, top + 98); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.total > this.slots) {
            this.region(graphics, this.total + 7 + this.page, 96, 40, x + JArrays.get(this.positions, this.positions!.length - 2), y + JArrays.get(this.positions, this.positions!.length - 1)); if (JThrowable.pending !== null) return;
            for (let i: i32 = 0; i < 2; i++) {
                let offset: i32 = 2 * (this.slots + i);
                this.region(graphics, this.total + 5 + i, 64, 64, x + JArrays.get(this.positions, offset), y + JArrays.get(this.positions, offset + 1)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

