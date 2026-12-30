// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import java.util.Arrays
// import java.util.Random
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image

// Software particles in scene coordinates. Active particles occupy the start of the array. 
@global export class GDParticleEmitter extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDParticleEmitter";
    }
    particles: StaticArray<Particle | null> | null = null;
    random: JRandom | null = null;
    count: i32 = 0;
    remaining: i32 = 0;
    credit: f64 = 0.0;
    flow: f64 = 0.0;
    autoDestroy: bool = false;
    radius: f64 = 0.0;
    angle: f64 = 0.0;
    arc: f64 = 0.0;
    force: f64 = 0.0;
    forceRange: f64 = 0.0;
    lifetime: f64 = 0.0;
    lifeRange: f64 = 0.0;
    gravityX: f64 = 0.0;
    gravityY: f64 = 0.0;
    start: StaticArray<i32> | null = null;
    end: StaticArray<i32> | null = null;
    additive: bool = false;
    line: bool = false;
    width: f64 = 0.0;
    height: f64 = 0.0;
    initialSize: f64 = 0.0;
    sizeChange: f64 = 0.0;
    texture: StaticArray<i32> | null = null;
    textureWidth: i32 = 0;
    textureHeight: i32 = 0;
    pixels: StaticArray<i32> | null = null;
    disk: bool = false;
    minSpin: f64 = 0.0;
    spinRange: f64 = 0.0;

    jfields_GDParticleEmitter(): void {
    
    this.random = new JRandom().jinit_JRandom_0();
    this.count = 0;
    
    this.credit = 0.0;
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.texture = StaticArray.fromArray<i32>([-1]);
    this.textureWidth = 1;
    this.textureHeight = 1;
    this.pixels = new StaticArray<i32>(0);
    this.disk = false;
    this.minSpin = 0.0;
    this.spinRange = 0.0;
    }
    

    jinit_GDParticleEmitter_22(capacity: i32, tank: i32, flow: f64, autoDestroy: bool, radius: f64, fromAngle: f64, toAngle: f64, minForce: f64, maxForce: f64, minLife: f64, maxLife: f64, gravityX: f64, gravityY: f64, start: StaticArray<i32> | null, end: StaticArray<i32> | null, additive: bool, line: bool, width: f64, height: f64, initialSize: f64, finalSize: f64, resource: string | null): GDParticleEmitter {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDParticleEmitter();
        { const jt = new StaticArray<Particle | null>(JMath.max(1, capacity)); if (JThrowable.pending !== null) return this; this.particles = jt; }; if (JThrowable.pending !== null) return this;
        this.flow = flow;
        this.autoDestroy = autoDestroy;
        this.radius = radius;
        this.angle = fromAngle;
        this.arc = toAngle - fromAngle;
        this.force = minForce;
        this.forceRange = maxForce - minForce;
        this.lifetime = minLife;
        this.lifeRange = maxLife - minLife;
        this.gravityX = gravityX;
        this.gravityY = gravityY;
        this.start = start;
        this.end = end;
        this.additive = additive;
        this.line = line;
        this.width = width;
        this.height = height;
        this.initialSize = initialSize * 0.01;
        this.sizeChange = (finalSize - initialSize) * 0.01;
        if (!line && !JString.isEmpty0(resource)) { if (JThrowable.pending !== null) return this;
            let image: Image | null = GDWorldImage.load(resource); if (JThrowable.pending !== null) return this;
            { const jt = image!.getWidth(); if (JThrowable.pending !== null) return this; this.textureWidth = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = image!.getHeight(); if (JThrowable.pending !== null) return this; this.textureHeight = jt; }; if (JThrowable.pending !== null) return this;
            this.texture = new StaticArray<i32>(this.textureWidth * this.textureHeight);
            image!.getRGB(this.texture, 0, this.textureWidth, 0, 0, this.textureWidth, this.textureHeight); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        this.remaining = tank;
        return this;
    }
    

    configureRendering(disk: bool, minSpin: f64, maxSpin: f64): void {
        if (JThrowable.pending !== null) return;
        this.disk = disk;
        { const jt = JMath.toRadians(minSpin); if (JThrowable.pending !== null) return; this.minSpin = jt; }; if (JThrowable.pending !== null) return;
        { const jt = JMath.toRadians(maxSpin - minSpin); if (JThrowable.pending !== null) return; this.spinRange = jt; }; if (JThrowable.pending !== null) return;
    }
    

    size(): i32 {
        return this.count;
    }
    

    emit(): void {
        if (JThrowable.pending !== null) return;
        if (JArrays.get(this.particles, this.count) == null) { if (JThrowable.pending !== null) return;
            JArrays.put(this.particles, this.count, new Particle().jinit_Particle_0()); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let particle: Particle | null = JArrays.get(this.particles, this.count++); if (JThrowable.pending !== null) return;
        let direction: f64 = JMath.toRadians(this.angle + this.arc * this.random!.nextDouble()); if (JThrowable.pending !== null) return;
        let speed: f64 = this.force + this.forceRange * this.random!.nextDouble(); if (JThrowable.pending !== null) return;
        let distance: f64 = this.radius * JMath.sqrt(this.random!.nextDouble()); if (JThrowable.pending !== null) return;
        let bearing: f64 = this.random!.nextDouble() * 2.0 * JMath.PI; if (JThrowable.pending !== null) return;
        { const jo = particle; const jt = distance * JMath.cos(bearing); if (JThrowable.pending !== null) return; jo!.x = jt; }; if (JThrowable.pending !== null) return;
        { const jo = particle; const jt = distance * JMath.sin(bearing); if (JThrowable.pending !== null) return; jo!.y = jt; }; if (JThrowable.pending !== null) return;
        { const jo = particle; const jt = speed * JMath.cos(direction); if (JThrowable.pending !== null) return; jo!.vx = jt; }; if (JThrowable.pending !== null) return;
        { const jo = particle; const jt = speed * JMath.sin(direction); if (JThrowable.pending !== null) return; jo!.vy = jt; }; if (JThrowable.pending !== null) return;
        particle!.age = 0;
        { const jo = particle; const jt = this.minSpin + this.spinRange * this.random!.nextDouble(); if (JThrowable.pending !== null) return; jo!.spin = jt; }; if (JThrowable.pending !== null) return;
        particle!.bearing = direction;
        { const jo = particle; const jt = JMath.max(0.001, this.lifetime + this.lifeRange * this.random!.nextDouble()); if (JThrowable.pending !== null) return; jo!.life = jt; }; if (JThrowable.pending !== null) return;
        if (this.remaining > 0) {
            this.remaining--;
        }
    }
    

    step(elapsed: i64): bool {
        if (JThrowable.pending !== null) return false;
        let seconds: f64 = (<f64>(elapsed)) * 0.001;
        for (let i: i32 = this.count - 1; i >= 0; i--) {
            let particle: Particle | null = JArrays.get(this.particles, i); if (JThrowable.pending !== null) return false;
            particle!.age += seconds;
            if (particle!.age >= particle!.life) {
                JArrays.put(this.particles, i, JArrays.get(this.particles, --this.count)); if (JThrowable.pending !== null) return false;
                JArrays.put(this.particles, this.count, particle); if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            particle!.x += (particle!.vx + this.gravityX * seconds * 0.5) * seconds;
            particle!.y += (particle!.vy + this.gravityY * seconds * 0.5) * seconds;
            particle!.vx += this.gravityX * seconds;
            particle!.vy += this.gravityY * seconds;
        } if (JThrowable.pending !== null) return false;
        this.credit += (this.flow < 0.0 ? this.particles!.length : this.flow * seconds);
        let requested: i32 = JMath.toInt(this.credit);
        this.credit -= (<f64>(requested));
        for (let i: i32 = 0; i < requested && this.remaining != 0 && this.count < this.particles!.length; i++) {
            this.emit(); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return this.autoDestroy && this.remaining == 0 && this.count == 0;
    }
    

    channel(index: i32, t: f64): i32 {
        if (JThrowable.pending !== null) return 0;
        return JMath.max(0, JMath.min(255, JMath.toInt(((<f64>(JArrays.get(this.start, index))) + (<f64>((JArrays.get(this.end, index) - JArrays.get(this.start, index)))) * t))));
    }
    

    blend(index: i32, alpha: i32, red: i32, green: i32, blue: i32): void {
        if (JThrowable.pending !== null) return;
        if (alpha == 0) {
            return;
        }
        let previous: i32 = JArrays.get(this.pixels, index); if (JThrowable.pending !== null) return;
        let weight: i32 = (this.additive ? 255 : 255 - alpha);
        let a: i32 = JMath.min(255, alpha + (previous >>> 24) * weight / 255); if (JThrowable.pending !== null) return;
        let r: i32 = JMath.min(255, (red * alpha + ((previous >>> 16) & 255) * weight) / 255); if (JThrowable.pending !== null) return;
        let g: i32 = JMath.min(255, (green * alpha + ((previous >>> 8) & 255) * weight) / 255); if (JThrowable.pending !== null) return;
        let b: i32 = JMath.min(255, (blue * alpha + (previous & 255) * weight) / 255); if (JThrowable.pending !== null) return;
        JArrays.put(this.pixels, index, (a << 24) | (r << 16) | (g << 8) | b); if (JThrowable.pending !== null) return;
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.count == 0) {
            return;
        }
        let left: i32 = JInteger.MAX_VALUE;
        let top: i32 = JInteger.MAX_VALUE;
        let right: i32 = JInteger.MIN_VALUE;
        let bottom: i32 = JInteger.MIN_VALUE;
        let pad: i32 = 2 + JMath.toInt(JMath.ceil((this.width + this.height) * JMath.max(this.initialSize, this.initialSize + this.sizeChange))); if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < this.count; i++) {
            let p: Particle | null = JArrays.get(this.particles, i); if (JThrowable.pending !== null) return;
            { const jt = JMath.min(left, (<i32>(p!.x)) - pad); if (JThrowable.pending !== null) return; left = jt; }; if (JThrowable.pending !== null) return;
            { const jt = JMath.max(right, (<i32>(p!.x)) + pad); if (JThrowable.pending !== null) return; right = jt; }; if (JThrowable.pending !== null) return;
            { const jt = JMath.min(top, (<i32>(p!.y)) - pad); if (JThrowable.pending !== null) return; top = jt; }; if (JThrowable.pending !== null) return;
            { const jt = JMath.max(bottom, (<i32>(p!.y)) + pad); if (JThrowable.pending !== null) return; bottom = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        { const jt = JMath.max(left, graphics!.getClipX() - x); if (JThrowable.pending !== null) return; left = jt; }; if (JThrowable.pending !== null) return;
        { const jt = JMath.max(top, graphics!.getClipY() - y); if (JThrowable.pending !== null) return; top = jt; }; if (JThrowable.pending !== null) return;
        { const jt = JMath.min(right, graphics!.getClipX() + graphics!.getClipWidth() - x); if (JThrowable.pending !== null) return; right = jt; }; if (JThrowable.pending !== null) return;
        { const jt = JMath.min(bottom, graphics!.getClipY() + graphics!.getClipHeight() - y); if (JThrowable.pending !== null) return; bottom = jt; }; if (JThrowable.pending !== null) return;
        let stride: i32 = right - left;
        let rows: i32 = bottom - top;
        if (stride <= 0 || rows <= 0) {
            return;
        }
        let length: i32 = stride * rows;
        if (this.pixels!.length < length) {
            this.pixels = new StaticArray<i32>(length + length / 4); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        JArrays.fill(this.pixels, 0, length, 0); if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < this.count; i++) {
            let p: Particle | null = JArrays.get(this.particles, i); if (JThrowable.pending !== null) return;
            let t: f64 = p!.age / p!.life; if (JThrowable.pending !== null) return;
            let alpha: i32 = this.channel(3, t); if (JThrowable.pending !== null) return;
            let red: i32 = this.channel(0, t); if (JThrowable.pending !== null) return;
            let green: i32 = this.channel(1, t); if (JThrowable.pending !== null) return;
            let blue: i32 = this.channel(2, t); if (JThrowable.pending !== null) return;
            let scale: f64 = this.initialSize + t * this.sizeChange;
            let w: i32 = JMath.max(1, (<i32>(JMath.round(this.width * scale)))); if (JThrowable.pending !== null) return;
            let h: i32 = JMath.max(1, (<i32>(JMath.round(this.height * scale)))); if (JThrowable.pending !== null) return;
            let cx: i32 = (<i32>(JMath.round(p!.x))) - left; if (JThrowable.pending !== null) return;
            let cy: i32 = (<i32>(JMath.round(p!.y))) - top; if (JThrowable.pending !== null) return;
            if (this.disk) {
                for (let dy: i32 = JMath.max(-w, -cy); (dy <= JMath.min(w, rows - 1 - cy)) && JThrowable.pending === null; dy++) {
                    let extent: i32 = JMath.toInt(JMath.sqrt((<f64>(w)) * (<f64>(w)) - dy * dy)); if (JThrowable.pending !== null) return;
                    for (let dx: i32 = JMath.max(-extent, -cx); (dx <= JMath.min(extent, stride - 1 - cx)) && JThrowable.pending === null; dx++) {
                        this.blend(((<f64>(cy)) + dy) * (<f64>(stride)) + (<f64>(cx)) + dx, alpha, red, green, blue); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } else if (this.line) {
                let direction: f64 = (p!.spin == 0 && (p!.vx != 0 || p!.vy != 0) ? JMath.atan2(p!.vy, p!.vx) : p!.bearing + p!.age * p!.spin); if (JThrowable.pending !== null) return;
                let cos: f64 = JMath.cos(direction); if (JThrowable.pending !== null) return;
                let sin: f64 = JMath.sin(direction); if (JThrowable.pending !== null) return;
                for (let j: i32 = -w / 2; (j < w - w / 2) && JThrowable.pending === null; j++) {
                    for (let k: i32 = -h / 2; (k < h - h / 2) && JThrowable.pending === null; k++) {
                        let px: i32 = cx + (<i32>(JMath.round(cos * (<f64>(j)) - sin * (<f64>(k))))); if (JThrowable.pending !== null) return;
                        let py: i32 = cy + (<i32>(JMath.round(sin * (<f64>(j)) + cos * (<f64>(k))))); if (JThrowable.pending !== null) return;
                        if (px >= 0 && py >= 0 && px < stride && py < rows) {
                            this.blend(py * stride + px, alpha, red, green, blue); if (JThrowable.pending !== null) return;
                        } if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } else if (p!.spin != 0) {
                let cos: f64 = JMath.cos(p!.age * p!.spin); if (JThrowable.pending !== null) return;
                let sin: f64 = JMath.sin(p!.age * p!.spin); if (JThrowable.pending !== null) return;
                let radius: i32 = JMath.toInt(JMath.ceil(JMath.hypot(w, h) / 2.0)); if (JThrowable.pending !== null) return;
                for (let py: i32 = JMath.max(0, cy - radius); (py < JMath.min(rows, cy + radius)) && JThrowable.pending === null; py++) {
                    for (let px: i32 = JMath.max(0, cx - radius); (px < JMath.min(stride, cx + radius)) && JThrowable.pending === null; px++) {
                        let dx: f64 = (<f64>(px - cx)) + 0.5;
                        let dy: f64 = (<f64>(py - cy)) + 0.5;
                        let sx: i32 = JMath.toInt(JMath.floor((0.5 + (dx * cos + dy * sin) / (<f64>(w))) * (<f64>(this.textureWidth)))); if (JThrowable.pending !== null) return;
                        let sy: i32 = JMath.toInt(JMath.floor((0.5 + (dy * cos - dx * sin) / (<f64>(h))) * (<f64>(this.textureHeight)))); if (JThrowable.pending !== null) return;
                        if (sx < 0 || sy < 0 || sx >= this.textureWidth || sy >= this.textureHeight) {
                            continue;
                        }
                        let sample: i32 = JArrays.get(this.texture, sy * this.textureWidth + sx); if (JThrowable.pending !== null) return;
                        this.blend(py * stride + px, alpha * (sample >>> 24) / 255, red * ((sample >>> 16) & 255) / 255, green * ((sample >>> 8) & 255) / 255, blue * (sample & 255) / 255); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } else {
                let ox: i32 = cx - w / 2; if (JThrowable.pending !== null) return;
                let oy: i32 = cy - h / 2; if (JThrowable.pending !== null) return;
                for (let py: i32 = JMath.max(0, oy); (py < JMath.min(rows, oy + h)) && JThrowable.pending === null; py++) {
                    let sy: i32 = jidiv(<i32>((py - oy) * this.textureHeight), <i32>(h)); if (JThrowable.pending !== null) return;
                    for (let px: i32 = JMath.max(0, ox); (px < JMath.min(stride, ox + w)) && JThrowable.pending === null; px++) {
                        let sample: i32 = JArrays.get(this.texture, sy * this.textureWidth + jidiv(<i32>((px - ox) * this.textureWidth), <i32>(w))); if (JThrowable.pending !== null) return;
                        this.blend(py * stride + px, alpha * (sample >>> 24) / 255, red * ((sample >>> 16) & 255) / 255, green * ((sample >>> 8) & 255) / 255, blue * (sample & 255) / 255); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < length; i++) {
            let pixel: i32 = JArrays.get(this.pixels, i); if (JThrowable.pending !== null) return;
            let alpha: i32 = pixel >>> 24;
            if (alpha > 0 && alpha < 255) {
                JArrays.put(this.pixels, i, (alpha << 24) | ((jidiv(<i32>(((pixel >>> 16) & 255) * 255), <i32>(alpha))) << 16) | ((jidiv(<i32>(((pixel >>> 8) & 255) * 255), <i32>(alpha))) << 8) | (jidiv(<i32>((pixel & 255) * 255), <i32>(alpha)))); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        graphics!.drawRGB(this.pixels, 0, stride, x + left, y + top, stride, rows, true); if (JThrowable.pending !== null) return;
    }
}

@global export class Particle extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.Particle";
    }
    x: f64 = 0.0;
    y: f64 = 0.0;
    vx: f64 = 0.0;
    vy: f64 = 0.0;
    age: f64 = 0.0;
    life: f64 = 0.0;
    spin: f64 = 0.0;
    bearing: f64 = 0.0;

    jfields_Particle(): void {
        this.x = 0.0;
        this.y = 0.0;
        this.vx = 0.0;
        this.vy = 0.0;
        this.age = 0.0;
        this.life = 0.0;
        this.spin = 0.0;
        this.bearing = 0.0;
    }

    jinit_Particle_0(): Particle {
        super.jinit_JObject_0();
        this.jfields_Particle();
        return this;
    }
}

