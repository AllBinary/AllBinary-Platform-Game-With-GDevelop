// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import java.util.HashMap
// import java.util.Arrays
// import javax.microedition.lcdui.Image

// Projects the imported Tiled layers and per-cell animation sequences. 
@global export class GDTiledScene extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDTiledScene";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDTiledScene.jclinitDone) return;
        const jsaved = JThrowable.take(); GDTiledScene.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDTiledScene.jclinitDone = true;
        GDTiledScene.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDTiledScene | null = null;
    static get EMPTY(): GDTiledScene | null {
        GDTiledScene.jclinit();
        return GDTiledScene.jv_EMPTY;
    }
    static set EMPTY(value: GDTiledScene | null) {
        GDTiledScene.jclinit();
        GDTiledScene.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDTiledScene.jv_EMPTY = new GDTiledScene().jinit_GDTiledScene_0();
    }
    maps: JHashMap | null = null;
    atlas: StaticArray<i32> | null = null;
    frame: StaticArray<i32> | null = null;
    stride: i32 = 0;
    width: i32 = 0;
    height: i32 = 0;
    fps: f64 = 0.0;
    elapsed: f64 = 0.0;
    lastIndex: i32 = 0;
    lastMode: string | null = null;
    lastFile: string | null = null;
    lastFrame: i32 = 0;
    tick: i32 = 0;
    file: string | null = null;
    mode: string | null = null;
    index: i32 = 0;
    speed: f64 = 0.0;

    jfields_GDTiledScene(): void {
    this.maps = new JHashMap().jinit_JHashMap_0();
    this.atlas = new StaticArray<i32>(0);
    this.frame = new StaticArray<i32>(0);
    this.stride = 0;
    this.width = 0;
    this.height = 0;
    
    this.elapsed = 0.0;
    this.lastIndex = -1;
    this.lastMode = "";
    this.lastFile = "";
    this.lastFrame = -1;
    this.tick = 0;
    this.file = "";
    this.mode = "";
    
    
    }
    

    jinit_GDTiledScene_0(): GDTiledScene {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDTiledScene();
        return this;
    }
    

    jinit_GDTiledScene_5(file: string | null, mode: string | null, index: i32, fps: f64, speed: f64): GDTiledScene {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDTiledScene();
        this.file = file;
        this.mode = mode;
        this.index = index;
        this.fps = fps;
        this.speed = speed;
        return this;
    }
    

    add(file: string | null, texture: string | null, w: i32, h: i32, tileSize: i32, animated: bool, layers: StaticArray<string | null> | null): void {
        if (JThrowable.pending !== null) return;
        if (this.atlas!.length == 0) {
            let source: Image | null = GDWorldImage.load(texture); if (JThrowable.pending !== null) return;
            { const jt = source!.getWidth(); if (JThrowable.pending !== null) return; this.stride = jt; }; if (JThrowable.pending !== null) return;
            { const jt = new StaticArray<i32>(this.stride * source!.getHeight()); if (JThrowable.pending !== null) return; this.atlas = jt; }; if (JThrowable.pending !== null) return;
            source!.getRGB(this.atlas, 0, this.stride, 0, 0, this.stride, source!.getHeight()); if (JThrowable.pending !== null) return;
            this.width = w;
            this.height = h;
            this.frame = new StaticArray<i32>(w * h);
        } if (JThrowable.pending !== null) return;
        if (this.width != w || this.height != h) {
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Inconsistent map size ") + jstr(file))); return; }
        } if (JThrowable.pending !== null) return;
        this.maps!.put(file, new MapData().jinit_MapData_3(tileSize, animated, layers)); if (JThrowable.pending !== null) return;
    }
    

    update(image: GDWorldImage | null, milliseconds: i64): void {
        if (JThrowable.pending !== null) return;
        let map: MapData | null = changetype<MapData | null>(this.maps!.get(this.file)); if (JThrowable.pending !== null) return;
        if (map == null) {
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Unknown Tiled map ") + jstr(this.file))); return; }
        } if (JThrowable.pending !== null) return;
        if (map!.animated && this.speed > 0.0 && this.fps > 0.0) {
            this.elapsed += (<f64>(milliseconds)) * 0.001 * this.fps * this.speed;
            let frames: i32 = JMath.toInt(this.elapsed);
            this.tick += frames;
            this.elapsed -= (<f64>(frames));
        }
        if (this.tick == this.lastFrame && this.index == this.lastIndex && JString.equals1(this.mode, this.lastMode) && JString.equals1(this.file, this.lastFile)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        JArrays.fill(this.frame, 0); if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < map!.layers!.length; i++) {
            let layer: StaticArray<i32> | null = JArrays.get(map!.layers, i); if (JThrowable.pending !== null) return;
            if ((JString.equals1("index", this.mode) ? i != this.index : JString.equals1("visible", this.mode) && JArrays.get(layer, 0) == 0)) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            let size: i32 = map!.tileSize;
            let offset: i32 = 1;
            while (offset < layer!.length) {
                let x: i32 = JArrays.get(layer, offset++); if (JThrowable.pending !== null) return;
                let y: i32 = JArrays.get(layer, offset++); if (JThrowable.pending !== null) return;
                let flags: i32 = JArrays.get(layer, offset++); if (JThrowable.pending !== null) return;
                let count: i32 = JArrays.get(layer, offset++); if (JThrowable.pending !== null) return;
                let sample: i32 = offset + JMath.floorMod(this.tick, count) * 2; if (JThrowable.pending !== null) return;
                let u: i32 = JArrays.get(layer, sample); if (JThrowable.pending !== null) return;
                let v: i32 = JArrays.get(layer, sample + 1); if (JThrowable.pending !== null) return;
                offset += count * 2;
                for (let dy: i32 = 0; dy < size; dy++) {
                    if (y + dy < 0 || y + dy >= this.height) {
                        continue;
                    }
                    let iy: i32 = ((flags & 2) == 0 ? dy : size - 1 - dy);
                    for (let dx: i32 = 0; dx < size; dx++) {
                        if (x + dx < 0 || x + dx >= this.width) {
                            continue;
                        }
                        let ix: i32 = ((flags & 4) == 0 ? dx : size - 1 - dx);
                        let pixel: i32 = ((flags & 1) == 0 ? JArrays.get(this.atlas, (v + iy) * this.stride + u + ix) : JArrays.get(this.atlas, (v + ix) * this.stride + u + iy)); if (JThrowable.pending !== null) return;
                        if (pixel >>> 24 != 0) {
                            JArrays.put(this.frame, (y + dy) * this.width + x + dx, pixel); if (JThrowable.pending !== null) return;
                        } if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.lastFrame = this.tick;
        this.lastIndex = this.index;
        this.lastMode = this.mode;
        this.lastFile = this.file;
        image!.setFrame(this.frame); if (JThrowable.pending !== null) return;
    }
}

@global export class MapData extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.MapData";
    }
    layers: StaticArray<StaticArray<i32> | null> | null = null;
    animated: bool = false;
    tileSize: i32 = 0;

    jfields_MapData(): void {
        
        
        
    }
        

        jinit_MapData_3(tileSize: i32, animated: bool, layers: StaticArray<string | null> | null): MapData {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_MapData();
            this.tileSize = tileSize;
            this.animated = animated;
            this.layers = new StaticArray<StaticArray<i32> | null>(layers!.length);
            for (let i: i32 = 0; i < layers!.length; i++) {
                let tokens: StaticArray<string | null> | null = JString.split1(jsnp(JArrays.get(layers, i)), ","); if (JThrowable.pending !== null) return this;
                JArrays.put(this.layers, i, new StaticArray<i32>(tokens!.length)); if (JThrowable.pending !== null) return this;
                for (let k: i32 = 0; k < tokens!.length; k++) {
                    JArrays.put(JArrays.get(this.layers, i), k, JInteger.parseInt1(JArrays.get(tokens, k))); if (JThrowable.pending !== null) return this;
                } if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
            return this;
        }
}

