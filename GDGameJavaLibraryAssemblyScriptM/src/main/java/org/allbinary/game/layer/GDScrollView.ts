// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image

// A vertical ScrollableText surface with a fixed track and a draggable thumb. 
@global export class GDScrollView extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDScrollView";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDScrollView.jclinitDone) return;
        const jsaved = JThrowable.take(); GDScrollView.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDScrollView.jclinitDone = true;
        GDScrollView.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDScrollView | null = null;
    static get EMPTY(): GDScrollView | null {
        GDScrollView.jclinit();
        return GDScrollView.jv_EMPTY;
    }
    static set EMPTY(value: GDScrollView | null) {
        GDScrollView.jclinit();
        GDScrollView.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDScrollView.jv_EMPTY = new GDScrollView().jinit_GDScrollView_0();
    }
    width: i32 = 0;
    height: i32 = 0;
    track: i32 = 0;
    thumb: i32 = 0;
    stride: i32 = 0;
    limit: i32 = 0;
    pixels: StaticArray<i32> | null = null;
    view: StaticArray<i32> | null = null;
    pointer: i32 = 0;
    start: i32 = 0;
    initial: i32 = 0;
    thumbDrag: bool = false;
    page: bool = false;
    offset: i32 = 0;

    jfields_GDScrollView(): void {
    
    
    
    
    
    
    this.pixels = new StaticArray<i32>(0);
    this.view = new StaticArray<i32>(0);
    this.pointer = -1;
    this.start = 0;
    this.initial = 0;
    this.thumbDrag = false;
    this.page = false;
    this.offset = 0;
    }
    

    jinit_GDScrollView_0(): GDScrollView {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDScrollView();
        return this;
    }
    

    jinit_GDScrollView_5(asset: string | null, width: i32, height: i32, track: i32, thumb: i32): GDScrollView {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDScrollView();
        let atlas: Image | null = GDWorldImage.load(asset); if (JThrowable.pending !== null) return this;
        this.width = width;
        this.height = height;
        this.track = track;
        this.thumb = thumb;
        { const jt = atlas!.getWidth(); if (JThrowable.pending !== null) return this; this.stride = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = atlas!.getHeight() - height; if (JThrowable.pending !== null) return this; this.limit = jt; }; if (JThrowable.pending !== null) return this;
        if (this.limit < 0 || this.stride < width + track || thumb > height) {
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(asset)); return this; }
        } if (JThrowable.pending !== null) return this;
        { const jt = new StaticArray<i32>(this.stride * atlas!.getHeight()); if (JThrowable.pending !== null) return this; this.pixels = jt; }; if (JThrowable.pending !== null) return this;
        this.view = new StaticArray<i32>(width * height);
        atlas!.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, atlas!.getHeight()); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    position(): i32 {
        return this.offset;
    }
    

    range(): i32 {
        return this.limit;
    }
    

    thumbY(position: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return (this.limit == 0 ? 0 : JMath.roundf((<f32>(position)) * (<f32>((this.height - this.thumb))) / (<f32>(this.limit))));
    }
    

    drag(id: i32, x: i32, y: i32, currentY: i32, released: bool): void {
        if (JThrowable.pending !== null) return;
        if (this.limit == 0 || x < 0 || y < 0 || x >= this.width || y >= this.height) {
            return;
        }
        if (this.pointer == -1) {
            this.pointer = id;
            this.initial = this.offset;
            this.start = y;
            this.thumbDrag = this.track > 0 && x >= this.width - this.track;
            let top: i32 = this.thumbY(this.offset); if (JThrowable.pending !== null) return;
            this.page = this.thumbDrag && (y < top || y >= top + this.thumb);
        } if (JThrowable.pending !== null) return;
        if (this.pointer != id) {
            return;
        }
        if (this.page) {
            if (released) {
                { const jt = (currentY < this.thumbY(this.initial) ? 0 : this.limit); if (JThrowable.pending !== null) return; this.offset = jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } else {
            let delta: i32 = currentY - this.start;
            let change: i32 = (this.thumbDrag ? JMath.roundf((<f32>(delta)) * (<f32>(this.limit)) / JMath.max(1, this.height - this.thumb)) : -delta); if (JThrowable.pending !== null) return;
            { const jt = JMath.max(0, JMath.min(this.limit, this.initial + change)); if (JThrowable.pending !== null) return; this.offset = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (released) {
            this.pointer = -1;
        }
    }
    

    end(): void {
        if (JThrowable.pending !== null) return;
        this.pointer = -1;
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let position: i32 = this.offset;
        let top: i32 = this.thumbY(position); if (JThrowable.pending !== null) return;
        let textWidth: i32 = this.width - this.track;
        for (let row: i32 = 0; row < this.height; row++) {
            let dest: i32 = row * this.width;
            JSystem.arraycopy(this.pixels, (position + row) * this.stride, this.view, dest, textWidth); if (JThrowable.pending !== null) return;
            if (this.track == 0) {
                continue;
            }
            JSystem.arraycopy(this.pixels, row * this.stride + textWidth, this.view, dest + textWidth, this.track); if (JThrowable.pending !== null) return;
            if (row >= top && row < top + this.thumb) {
                let start: i32 = (row - top) * this.stride + this.width;
                for (let col: i32 = 0; col < this.track; col++) {
                    let color: i32 = JArrays.get(this.pixels, start + col); if (JThrowable.pending !== null) return;
                    if ((color >>> 24) > 127) {
                        JArrays.put(this.view, dest + textWidth + col, color); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        graphics!.drawRGB(this.view, 0, this.width, x, y, this.width, this.height, true); if (JThrowable.pending !== null) return;
    }
}

