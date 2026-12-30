// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import java.util.ArrayList
// import java.util.Arrays
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image
// import org.allbinary.util.BasicArrayList

// Additive colored lights with a polar depth buffer for polygon shadows. 
@global export class GDLightMap extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDLightMap";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDLightMap.jclinitDone) return;
        const jsaved = JThrowable.take(); GDLightMap.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDLightMap.jclinitDone = true;
        GDLightMap.jclinit_NONE(); if (JThrowable.pending !== null) return;
        GDLightMap.jclinit_ANGLE(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_NONE: GDLightMap | null = null;
    static get NONE(): GDLightMap | null {
        GDLightMap.jclinit();
        return GDLightMap.jv_NONE;
    }
    static set NONE(value: GDLightMap | null) {
        GDLightMap.jclinit();
        GDLightMap.jv_NONE = value;
    }
    static jclinit_NONE(): void {
        GDLightMap.jv_NONE = new GDLightMap().jinit_GDLightMap_0();
    }
    static readonly RAYS: i32 = 1024;
    @lazy static jv_ANGLE: f64 = 0.0;
    static get ANGLE(): f64 {
        GDLightMap.jclinit();
        return GDLightMap.jv_ANGLE;
    }
    static set ANGLE(value: f64) {
        GDLightMap.jclinit();
        GDLightMap.jv_ANGLE = value;
    }
    static jclinit_ANGLE(): void {
        GDLightMap.jv_ANGLE = 2.0 * JMath.PI / (<f64>(GDLightMap.RAYS));
    }
    lights: JArrayList | null = null;
    obstacles: JArrayList | null = null;
    pixels: StaticArray<i32> | null = null;
    colors: StaticArray<i32> | null = null;
    width: i32 = 0;
    height: i32 = 0;
    ambient: i32 = 0;
    ready: bool = false;

    jfields_GDLightMap(): void {
    this.lights = new JArrayList().jinit_JArrayList_0();
    this.obstacles = new JArrayList().jinit_JArrayList_0();
    this.pixels = new StaticArray<i32>(0);
    this.colors = new StaticArray<i32>(0);
    
    
    this.ambient = 0;
    this.ready = false;
    }

    jinit_GDLightMap_0(): GDLightMap {
        super.jinit_JObject_0();
        this.jfields_GDLightMap();
        return this;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.ready = false;
        this.lights!.clear(); if (JThrowable.pending !== null) return;
        this.obstacles!.clear(); if (JThrowable.pending !== null) return;
        this.width = 0;
    }
    

    initialized(): bool {
        return this.width > 0;
    }
    

    begin(width: i32, height: i32, red: i32, green: i32, blue: i32): void {
        if (JThrowable.pending !== null) return;
        this.width = width;
        this.height = height;
        this.ambient = (red << 16) | (green << 8) | blue;
        this.pixels = new StaticArray<i32>(width * height);
        this.colors = new StaticArray<i32>(width * height);
    }
    

    addLight(layers: BasicArrayList | null, radius: i32, red: i32, green: i32, blue: i32, texture: string | null): void {
        if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < layers!.size()) && JThrowable.pending === null; i++) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.get(i)); if (JThrowable.pending !== null) return;
            if (this.lights!.isEmpty()) { if (JThrowable.pending !== null) return;
                layer!.lightMap = this;
            } if (JThrowable.pending !== null) return;
            this.lights!.add1(new Light().jinit_Light_6(layer, radius, red, green, blue, texture)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    addObstacle(layers: BasicArrayList | null, width: f64, height: f64, points: StaticArray<f64> | null): void {
        if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < layers!.size()) && JThrowable.pending === null; i++) {
            this.obstacles!.add1(new Obstacle().jinit_Obstacle_4(changetype<GDGameLayer | null>(layers!.get(i)), width, height, points)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    finish(): void {
        if (JThrowable.pending !== null) return;
        this.ready = true;
    }
    

    paint(graphics: Graphics | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.ready || this.width == 0 || !jnp<GDCameraProjection | null>(GDCameraProjection.getInstance()).readFrame(graphics, this.pixels, this.width, this.height)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        JArrays.fill(this.colors, this.ambient); if (JThrowable.pending !== null) return;
        const jiterable_1 = this.obstacles;
        const jiterator_1 = jiterable_1!.iterator()!;
        while (jiterator_1.hasNext()) {
            let obstacle: Obstacle | null = changetype<Obstacle | null>(jiterator_1.next());
            obstacle!.update(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        const jiterable_2 = this.lights;
        const jiterator_2 = jiterable_2!.iterator()!;
        while (jiterator_2.hasNext()) {
            let light: Light | null = changetype<Light | null>(jiterator_2.next());
            if (!light!.layer!.isVisible() || !light!.layer!.sceneLayerVisible) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            let radius: i32 = light!.radius;
            JArrays.fill(light!.reach, radius * radius); if (JThrowable.pending !== null) return;
            const jiterable_3 = this.obstacles;
            const jiterator_3 = jiterable_3!.iterator()!;
            while (jiterator_3.hasNext()) {
                let obstacle: Obstacle | null = changetype<Obstacle | null>(jiterator_3.next());
                if (obstacle!.layer!.isVisible() && obstacle!.layer!.sceneLayerVisible) { if (JThrowable.pending !== null) return;
                    light!.shadow(obstacle!.world); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            let cx: i32 = light!.layer!.getXP(); if (JThrowable.pending !== null) return;
            let cy: i32 = light!.layer!.getYP(); if (JThrowable.pending !== null) return;
            let angle: i32 = (light!.textured ? light!.layer!.gdObject!.Angle_0() : 0); if (JThrowable.pending !== null) return;
            let cos: f64 = JMath.cos(JMath.toRadians(angle)); if (JThrowable.pending !== null) return;
            let sin: f64 = JMath.sin(JMath.toRadians(angle)); if (JThrowable.pending !== null) return;
            let right: i32 = JMath.min(cx + radius, this.width); if (JThrowable.pending !== null) return;
            let bottom: i32 = JMath.min(cy + radius, this.height); if (JThrowable.pending !== null) return;
            let left: i32 = JMath.max(0, cx - radius); if (JThrowable.pending !== null) return;
            for (let y: i32 = JMath.max(0, cy - radius); (y < bottom) && JThrowable.pending === null; y++) {
                let dy: i32 = y - cy;
                let index: i32 = y * this.width + left;
                let sample: i32 = (dy + radius) * radius * 2 + left - cx + radius;
                for (let x: i32 = left; x < right; x++, index++, sample++) {
                    let dx: i32 = x - cx;
                    let rgb: i32 = 0;
                    if (angle == 0) {
                        rgb = JArrays.get(light!.tint, sample); if (JThrowable.pending !== null) return;
                    } else {
                        let u: i32 = radius + (<i32>(JMath.round((<f64>(dx)) * cos + (<f64>(dy)) * sin))); if (JThrowable.pending !== null) return;
                        let v: i32 = radius + (<i32>(JMath.round((<f64>(dy)) * cos - (<f64>(dx)) * sin))); if (JThrowable.pending !== null) return;
                        if (u < 0 || v < 0 || u >= radius * 2 || v >= radius * 2) {
                            continue;
                        }
                        rgb = JArrays.get(light!.tint, v * radius * 2 + u); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    if (rgb == 0 || dx * dx + dy * dy > JArrays.get(light!.reach, JArrays.get(light!.ray, sample))) { if (JThrowable.pending !== null) return;
                        continue;
                    } if (JThrowable.pending !== null) return;
                    let old: i32 = JArrays.get(this.colors, index); if (JThrowable.pending !== null) return;
                    JArrays.put(this.colors, index, (JMath.min(255, (old >> 16) + (rgb >> 16)) << 16) | (JMath.min(255, ((old >> 8) & 255) + ((rgb >> 8) & 255)) << 8) | JMath.min(255, (old & 255) + (rgb & 255))); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < this.pixels!.length; index++) {
            let pixel: i32 = JArrays.get(this.pixels, index); if (JThrowable.pending !== null) return;
            let color: i32 = JArrays.get(this.colors, index); if (JThrowable.pending !== null) return;
            JArrays.put(this.pixels, index, (<i32><u32>0xff000000) | (((pixel >> 16 & 255) * (color >> 16) / 255) << 16) | (((pixel >> 8 & 255) * (color >> 8 & 255) / 255) << 8) | (pixel & 255) * (color & 255) / 255); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        graphics!.drawRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height, false); if (JThrowable.pending !== null) return;
    }
}

@global export class Light extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.Light";
    }
    layer: GDGameLayer | null = null;
    textured: bool = false;
    radius: i32 = 0;
    tint: StaticArray<i32> | null = null;
    ray: StaticArray<i16> | null = null;
    reach: StaticArray<f64> | null = null;
    dx: StaticArray<f64> | null = null;
    dy: StaticArray<f64> | null = null;

    jfields_Light(): void {
        
        
        
        
        
        this.reach = new StaticArray<f64>(GDLightMap.RAYS);
        this.dx = new StaticArray<f64>(GDLightMap.RAYS);
        this.dy = new StaticArray<f64>(GDLightMap.RAYS);
    }
        

        jinit_Light_6(layer: GDGameLayer | null, radius: i32, red: i32, green: i32, blue: i32, texture: string | null): Light {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Light();
            this.layer = layer;
            { const jt = !JString.isEmpty0(texture); if (JThrowable.pending !== null) return this; this.textured = jt; }; if (JThrowable.pending !== null) return this;
            this.radius = radius;
            let side: i32 = radius * 2;
            this.tint = new StaticArray<i32>(side * side);
            this.ray = new StaticArray<i16>(side * side);
            let width: i32 = 1;
            let height: i32 = 1;
            let source: StaticArray<i32> | null = StaticArray.fromArray<i32>([-1]);
            if (!JString.isEmpty0(texture)) { if (JThrowable.pending !== null) return this;
                let image: Image | null = GDWorldImage.load(texture); if (JThrowable.pending !== null) return this;
                { const jt = image!.getWidth(); if (JThrowable.pending !== null) return this; width = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = image!.getHeight(); if (JThrowable.pending !== null) return this; height = jt; }; if (JThrowable.pending !== null) return this;
                source = new StaticArray<i32>(width * height);
                image!.getRGB(source, 0, width, 0, 0, width, height); if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
            for (let i: i32 = 0; i < GDLightMap.RAYS; i++) {
                JArrays.put(this.dx, i, JMath.cos((<f64>(i)) * GDLightMap.ANGLE)); if (JThrowable.pending !== null) return this;
                JArrays.put(this.dy, i, JMath.sin((<f64>(i)) * GDLightMap.ANGLE)); if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
            for (let y: i32 = 0; y < side; y++) {
                for (let x: i32 = 0; x < side; x++) {
                    let index: i32 = y * side + x;
                    let distance: f64 = JMath.hypot(x - radius, y - radius); if (JThrowable.pending !== null) return this;
                    if (distance >= (<f64>(radius))) {
                        continue;
                    }
                    let angle: f64 = JMath.atan2(y - radius, x - radius); if (JThrowable.pending !== null) return this;
                    JArrays.put(this.ray, index, (<i16>(((<i32>(JMath.round(angle / GDLightMap.ANGLE))) & (GDLightMap.RAYS - 1))))); if (JThrowable.pending !== null) return this;
                    let pixel: i32 = JArrays.get(source, (jidiv(<i32>(y * height), <i32>(side))) * width + jidiv(<i32>(x * width), <i32>(side))); if (JThrowable.pending !== null) return this;
                    let strength: f64 = (1.0 - distance / (<f64>(radius))) * (<f64>((pixel >>> 24))) * (<f64>((pixel & 255))) / 65025.0; if (JThrowable.pending !== null) return this;
                    JArrays.put(this.tint, index, (JMath.toInt(((<f64>(red)) * strength)) << 16) | (JMath.toInt(((<f64>(green)) * strength)) << 8) | JMath.toInt(((<f64>(blue)) * strength))); if (JThrowable.pending !== null) return this;
                } if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
            return this;
        }
        

        shadow(points: StaticArray<f64> | null): void {
            if (JThrowable.pending !== null) return;
            let x: i32 = this.layer!.getXP(); if (JThrowable.pending !== null) return;
            let y: i32 = this.layer!.getYP(); if (JThrowable.pending !== null) return;
            for (let i: i32 = 0; i < points!.length; i += 2) {
                let j: i32 = jirem(<i32>((i + 2)), <i32>(points!.length)); if (JThrowable.pending !== null) return;
                let ax: f64 = JArrays.get(points, i) - (<f64>(x)); if (JThrowable.pending !== null) return;
                let ay: f64 = JArrays.get(points, i + 1) - (<f64>(y)); if (JThrowable.pending !== null) return;
                let ex: f64 = JArrays.get(points, j) - JArrays.get(points, i); if (JThrowable.pending !== null) return;
                let ey: f64 = JArrays.get(points, j + 1) - JArrays.get(points, i + 1); if (JThrowable.pending !== null) return;
                let cross: f64 = ax * ey - ay * ex;
                for (let rayIndex: i32 = 0; rayIndex < GDLightMap.RAYS; rayIndex++) {
                    let determinant: f64 = JArrays.get(this.dx, rayIndex) * ey - JArrays.get(this.dy, rayIndex) * ex; if (JThrowable.pending !== null) return;
                    if (JMath.abs(determinant) < 0.000001) { if (JThrowable.pending !== null) return;
                        continue;
                    } if (JThrowable.pending !== null) return;
                    let distance: f64 = cross / determinant; if (JThrowable.pending !== null) return;
                    if (distance < 0.0 || distance * distance >= JArrays.get(this.reach, rayIndex)) { if (JThrowable.pending !== null) return;
                        continue;
                    } if (JThrowable.pending !== null) return;
                    let position: f64 = (ax * JArrays.get(this.dy, rayIndex) - ay * JArrays.get(this.dx, rayIndex)) / determinant; if (JThrowable.pending !== null) return;
                    if (position >= 0.0 && position <= 1.0) {
                        JArrays.put(this.reach, rayIndex, distance * distance); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
}

@global export class Obstacle extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.Obstacle";
    }
    layer: GDGameLayer | null = null;
    vertices: StaticArray<f64> | null = null;
    world: StaticArray<f64> | null = null;
    width: f64 = 0.0;
    height: f64 = 0.0;

    jfields_Obstacle(): void {
        
        
        
        
        
    }
        

        jinit_Obstacle_4(layer: GDGameLayer | null, width: f64, height: f64, vertices: StaticArray<f64> | null): Obstacle {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Obstacle();
            this.layer = layer;
            this.width = width;
            this.height = height;
            this.vertices = vertices;
            this.world = new StaticArray<f64>(vertices!.length);
            return this;
        }
        

        update(): void {
            if (JThrowable.pending !== null) return;
            let angle: f64 = JMath.toRadians(this.layer!.gdObject!.Angle_0()); if (JThrowable.pending !== null) return;
            let cos: f64 = JMath.cos(angle); if (JThrowable.pending !== null) return;
            let sin: f64 = JMath.sin(angle); if (JThrowable.pending !== null) return;
            let w: i32 = this.layer!.gdObject!.width;
            let h: i32 = this.layer!.gdObject!.height;
            for (let i: i32 = 0; i < this.vertices!.length; i += 2) {
                let x: f64 = (JArrays.get(this.vertices, i) / (<f64>(this.width)) - 0.5) * w; if (JThrowable.pending !== null) return;
                let y: f64 = (JArrays.get(this.vertices, i + 1) / (<f64>(this.height)) - 0.5) * h; if (JThrowable.pending !== null) return;
                JArrays.put(this.world, i, this.layer!.getXP() + (<f64>(w)) * 0.5 + cos * x - sin * y); if (JThrowable.pending !== null) return;
                JArrays.put(this.world, i + 1, this.layer!.getYP() + (<f64>(h)) * 0.5 + sin * x + cos * y); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
}

