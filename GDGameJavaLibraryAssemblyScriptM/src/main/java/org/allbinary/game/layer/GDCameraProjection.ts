// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import javax.microedition.lcdui.Graphics
// import org.allbinary.animation.IndexedAnimation
// import org.allbinary.util.BasicArrayList

@global export class GDCameraProjection extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDCameraProjection";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDCameraProjection.jclinitDone) return;
        const jsaved = JThrowable.take(); GDCameraProjection.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDCameraProjection.jclinitDone = true;
        GDCameraProjection.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDCameraProjection | null = null;
    static get instance(): GDCameraProjection | null {
        GDCameraProjection.jclinit();
        return GDCameraProjection.jv_instance;
    }
    static set instance(value: GDCameraProjection | null) {
        GDCameraProjection.jclinit();
        GDCameraProjection.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDCameraProjection.jv_instance = new GDCameraProjection().jinit_GDCameraProjection_0();
    }

    jinit_GDCameraProjection_0(): GDCameraProjection {
        super.jinit_JObject_0();
        return this;
    }
    

    static getInstance(): GDCameraProjection | null {
        return GDCameraProjection.instance;
    }
    

    static install(projection: GDCameraProjection | null): void {
        if (JThrowable.pending !== null) return;
        GDCameraProjection.instance = projection;
    }
    

    prepareSprite(animation: IndexedAnimation | null): void {
    }
    

    beginOpacity(graphics: Graphics | null, fraction: f32): f32 {
        return (<f32>1.0);
    }
    

    endOpacity(graphics: Graphics | null, previous: f32): void {
    }
    

    textBackdrop(layer: GDGameLayer | null, resource: string | null): void {
    }
    

    labelButtons(buttons: BasicArrayList | null): void {
    }
    

    beginLighting(graphics: Graphics | null): Graphics | null {
        return graphics;
    }
    

    finishLighting(screen: Graphics | null, scene: Graphics | null): void {
    }
    

    publishFrame(scene: Graphics | null): void {
    }
    

    readFrame(graphics: Graphics | null, pixels: StaticArray<i32> | null, width: i32, height: i32): bool {
        return false;
    }
    

    clipViewport(graphics: Graphics | null, x: i32, y: i32, width: i32, height: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        graphics!.clipRect(x, y, width, height); if (JThrowable.pending !== null) return 0;
        return 0;
    }
    

    restoreViewport(graphics: Graphics | null, saved: i32, x: i32, y: i32, width: i32, height: i32): void {
        if (JThrowable.pending !== null) return;
        graphics!.setClip(x, y, width, height); if (JThrowable.pending !== null) return;
    }
    

    viewport(graphics: Graphics | null, x: i32, y: i32, scaleX: f32, scaleY: f32): bool {
        return false;
    }
    

    supportsSliderRotation(): bool {
        return false;
    }
    

    rotateSlider(graphics: Graphics | null, zoom: f64, angle: i32, centerX: i32, centerY: i32): void {
    }
    

    supportsWidthScale(): bool {
        return false;
    }
    

    scaleWidth(graphics: Graphics | null, widthScale: f32, originX: i32): Graphics | null {
        return graphics;
    }
    

    reflect(graphics: Graphics | null, zoom: f64, y: i32, height: i32): void {
        if (JThrowable.pending !== null) return;
        this.transform(graphics, zoom); if (JThrowable.pending !== null) return;
    }
    

    transform(graphics: Graphics | null, zoom: f64): void {
    }
}

