// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import java.util.HashMap
// import javax.microedition.lcdui.Image

// A single optional animation binding per live layer. 
@global export class GDSkeletalSprite extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDSkeletalSprite";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDSkeletalSprite.jclinitDone) return;
        const jsaved = JThrowable.take(); GDSkeletalSprite.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDSkeletalSprite.jclinitDone = true;
        GDSkeletalSprite.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
        GDSkeletalSprite.jclinit_FACTORIES(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDSkeletalSprite | null = null;
    static get EMPTY(): GDSkeletalSprite | null {
        GDSkeletalSprite.jclinit();
        return GDSkeletalSprite.jv_EMPTY;
    }
    static set EMPTY(value: GDSkeletalSprite | null) {
        GDSkeletalSprite.jclinit();
        GDSkeletalSprite.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDSkeletalSprite.jv_EMPTY = new GDSkeletalSprite().jinit_GDSkeletalSprite_0();
    }
    @lazy static jv_FACTORIES: JHashMap | null = null;
    static get FACTORIES(): JHashMap | null {
        GDSkeletalSprite.jclinit();
        return GDSkeletalSprite.jv_FACTORIES;
    }
    static set FACTORIES(value: JHashMap | null) {
        GDSkeletalSprite.jclinit();
        GDSkeletalSprite.jv_FACTORIES = value;
    }
    static jclinit_FACTORIES(): void {
        GDSkeletalSprite.jv_FACTORIES = new JHashMap().jinit_JHashMap_0();
    }
    fractionalMillis: f64 = 0.0;
    horizontalAnchor: f32 = 0.0;
    verticalAnchor: f32 = 0.0;

    jfields_GDSkeletalSprite(): void {
    this.fractionalMillis = 0.0;
    this.horizontalAnchor = 0.0;
    this.verticalAnchor = 0.0;
    }

    jinit_GDSkeletalSprite_0(): GDSkeletalSprite {
        super.jinit_JObject_0();
        this.jfields_GDSkeletalSprite();
        return this;
    }
    

    offsetX(width: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return JMath.roundf((<f32>(width)) * this.horizontalAnchor);
    }
    

    offsetY(height: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return JMath.roundf((<f32>(height)) * this.verticalAnchor);
    }
    

    scaledMillis(elapsed: i64, speed: f32): i64 {
        if (JThrowable.pending !== null) return 0;
        if (elapsed <= (<i64>0) || speed == (<f32>0.0)) {
            return (<i64>0);
        }
        let scaled: f64 = this.fractionalMillis + elapsed * JMath.abs((<f64>(speed))); if (JThrowable.pending !== null) return 0;
        let whole: i64 = JMath.toLong(scaled);
        this.fractionalMillis = scaled - (<f64>(whole));
        return whole;
    }
    

    static register(key: string | null, factory: Factory | null): void {
        if (JThrowable.pending !== null) return;
        GDSkeletalSprite.FACTORIES!.put(key, factory); if (JThrowable.pending !== null) return;
    }
    

    static update(layer: GDGameLayer | null, key: string | null, millis: i64): void {
        if (JThrowable.pending !== null) return;
        if (layer!.skeleton == GDSkeletalSprite.EMPTY) {
            let factory: Factory | null = changetype<Factory | null>(GDSkeletalSprite.FACTORIES!.get(key)); if (JThrowable.pending !== null) return;
            if (factory == null) {
                { JThrowable.raise(new JIllegalStateException().jinit_JIllegalStateException_1(jstr("Missing skeletal sprite factory ") + jstr(key))); return; }
            } if (JThrowable.pending !== null) return;
            let width: i32 = layer!.gdObject!.width;
            let height: i32 = layer!.gdObject!.height;
            if (width <= 0 || height <= 0) {
                return;
            }
            { const jo = layer; const jt = factory!.create(width, height); if (JThrowable.pending !== null) return; jo!.skeleton = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let clip: string | null = layer!.gdObject!.getAnimationFromIndex(layer!.gdObject!.animation); if (JThrowable.pending !== null) return;
        layer!.skeleton!.setMixDuration(layer!.gdObject!.animationMixingDuration); if (JThrowable.pending !== null) return;
        let pixels: StaticArray<i32> | null = layer!.skeleton!.advance(clip, (layer!.animationPaused ? 0 : layer!.skeleton!.scaledMillis(millis, layer!.gdObject!.timeScale))); if (JThrowable.pending !== null) return;
        if (pixels!.length != 0) {
            if (layer!.worldImage!.length == 0) {
                let first: Image | null = Image.createRGBImage(pixels, layer!.gdObject!.width, layer!.gdObject!.height, true); if (JThrowable.pending !== null) return;
                { const jo = layer; const jt = StaticArray.fromArray<GDWorldImage | null>([new GDWorldImage().jinit_GDWorldImage_1_Image(first)]); if (JThrowable.pending !== null) return; jo!.worldImage = jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            jnp(JArrays.get(layer!.worldImage, 0)).setFrame(pixels); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    setMixDuration(seconds: f32): void {
    }
    

    advance(clip: string | null, millis: i64): StaticArray<i32> | null {
        return changetype<StaticArray<i32> | null>(new StaticArray<i32>(0));
    }
}

@global export class Factory extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.Factory";
    }

    jinit_Factory_0(): Factory {
        super.jinit_JObject_0();
        return this;
    }
        

        create(width: i32, height: i32): GDSkeletalSprite | null {
            return GDSkeletalSprite.EMPTY;
        }
}

@global export class Texture extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.Texture";
    }
    width: i32 = 0;
    height: i32 = 0;
    pixels: StaticArray<i32> | null = null;

    jfields_Texture(): void {
        
        
        
    }
        

        jinit_Texture_1(asset: string | null): Texture {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Texture();
            let source: Image | null = GDWorldImage.load(asset); if (JThrowable.pending !== null) return this;
            { const jt = source!.getWidth(); if (JThrowable.pending !== null) return this; this.width = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = source!.getHeight(); if (JThrowable.pending !== null) return this; this.height = jt; }; if (JThrowable.pending !== null) return this;
            this.pixels = new StaticArray<i32>(this.width * this.height);
            source!.getRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height); if (JThrowable.pending !== null) return this;
            return this;
        }
}

