// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.IdentityHashMap
// import java.util.WeakHashMap
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject
// import org.allbinary.util.BasicArrayList

// Integrates one flock per object collection. All steering uses the same pre-step positions. 
@global export class GDFlock extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDFlock";
    }
    flock: JWeakHashMap | null = null;
    stepped: IdentityHashMap | null = null;
    birds: StaticArray<Bird | null> | null = null;

    jfields_GDFlock(): void {
    this.flock = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.stepped = new IdentityHashMap().jinit_IdentityHashMap_0();
    this.birds = new StaticArray<Bird | null>(0);
    }

    jinit_GDFlock_0(): GDFlock {
        super.jinit_JObject_0();
        this.jfields_GDFlock();
        return this;
    }
    

    bird(layer: GDGameLayer | null): Bird | null {
        if (JThrowable.pending !== null) return null;
        if (!this.flock!.containsKey(layer)) { if (JThrowable.pending !== null) return null;
            let bird: Bird | null = new Bird().jinit_Bird_0(); if (JThrowable.pending !== null) return null;
            { const jo = bird; const jt = layer!.getXP(); if (JThrowable.pending !== null) return null; jo!.x = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = bird; const jt = layer!.getYP(); if (JThrowable.pending !== null) return null; jo!.y = jt; }; if (JThrowable.pending !== null) return null;
            this.flock!.put(layer, bird); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.flock!.get(layer);
    }
    

    set(layer: GDGameLayer | null, key: string | null, value: f64): void {
        if (JThrowable.pending !== null) return;
        let bird: Bird | null = this.bird(layer); if (JThrowable.pending !== null) return;
        { const jo = bird; const jl = jo!.changed; const jt = GDFlock.settingMask(key); if (JThrowable.pending !== null) return; jo!.changed = jl | jt; }; if (JThrowable.pending !== null) return;
        GDFlock.apply(bird, key, value); if (JThrowable.pending !== null) return;
    }
    

    static settingMask(key: string | null): i32 {
        switch (key) {
            case "MaxSpeed":
                return 1;
            case "MaxAcceleration":
                return 2;
            case "AlignmentWeight":
                return 4;
            case "SeparationWeight":
                return 8;
            case "CohesionWeight":
                return 16;
            case "AlignmentRadius":
                return 32;
            case "SeparationRadius":
                return 64;
            case "CohesionRadius":
                return 128;
            default:
                return 0;
        }
        return 0;
    }
    

    needsConfiguration(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return !jnp(this.bird(layer)).configured;
    }
    

    initial(layer: GDGameLayer | null, key: string | null, value: f64): void {
        if (JThrowable.pending !== null) return;
        let bird: Bird | null = this.bird(layer); if (JThrowable.pending !== null) return;
        if ((bird!.changed & GDFlock.settingMask(key)) == 0) { if (JThrowable.pending !== null) return;
            GDFlock.apply(bird, key, value); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    static apply(bird: Bird | null, key: string | null, value: f64): void {
        if (JThrowable.pending !== null) return;
        switch (key) {
            case "MaxSpeed":
                { const jo = bird; const jt = JMath.max(0, value); if (JThrowable.pending !== null) return; jo!.speed = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "MaxAcceleration":
                { const jo = bird; const jt = JMath.max(0, value); if (JThrowable.pending !== null) return; jo!.acceleration = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "AlignmentWeight":
                bird!.alignment = value;
                break;
            case "SeparationWeight":
                bird!.separation = value;
                break;
            case "CohesionWeight":
                bird!.cohesion = value;
                break;
            case "AlignmentRadius":
                { const jo = bird; const jt = JMath.max(0, value); if (JThrowable.pending !== null) return; jo!.alignmentRadius = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "SeparationRadius":
                { const jo = bird; const jt = JMath.max(0, value); if (JThrowable.pending !== null) return; jo!.separationRadius = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "CohesionRadius":
                { const jo = bird; const jt = JMath.max(0, value); if (JThrowable.pending !== null) return; jo!.cohesionRadius = jt; }; if (JThrowable.pending !== null) return;
                break;
        } if (JThrowable.pending !== null) return;
    }
    

    seek_3(layer: GDGameLayer | null, target: GDGameLayer | null, weight: f64): void {
        if (JThrowable.pending !== null) return;
        this.seek_4(layer, target!.gdObject!.CenterX(), target!.gdObject!.CenterY(), weight); if (JThrowable.pending !== null) return;
    }
    

    seek_4(layer: GDGameLayer | null, x: f64, y: f64, weight: f64): void {
        if (JThrowable.pending !== null) return;
        jnp(this.bird(layer)).point(x - (<f64>((<f64>(layer!.gdObject!.CenterX())))), y - (<f64>((<f64>(layer!.gdObject!.CenterY())))), weight); if (JThrowable.pending !== null) return;
    }
    

    avoid(layer: GDGameLayer | null, x: f64, y: f64, radius: f64, weight: f64): void {
        if (JThrowable.pending !== null) return;
        let bird: Bird | null = this.bird(layer); if (JThrowable.pending !== null) return;
        let speed: f64 = JMath.hypot(bird!.vx, bird!.vy); if (JThrowable.pending !== null) return;
        if (speed == 0.0 || radius <= 0.0) {
            return;
        }
        let dx: f64 = x - (<f64>((<f64>(layer!.gdObject!.CenterX())))); if (JThrowable.pending !== null) return;
        let dy: f64 = y - (<f64>((<f64>(layer!.gdObject!.CenterY())))); if (JThrowable.pending !== null) return;
        let distance: f64 = (bird!.vy * dx - bird!.vx * dy) / speed; if (JThrowable.pending !== null) return;
        if (distance > 0.0 && distance < radius) {
            bird!.point(-dy, dx, weight); if (JThrowable.pending !== null) return;
        } else if (distance < 0.0 && distance > -radius) {
            bird!.point(dy, -dx, weight); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    step(layers: BasicArrayList | null, frame: i64, elapsed: i64, rotate: bool): void {
        if (JThrowable.pending !== null) return;
        if (this.stepped!.containsKey(layers) && this.stepped!.get(layers) == (<f64>(frame))) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.stepped!.put(layers, jbox(frame)); if (JThrowable.pending !== null) return;
        let size: i32 = layers!.size(); if (JThrowable.pending !== null) return;
        if (this.birds!.length < size) {
            this.birds = new StaticArray<Bird | null>(size);
        }
        for (let i: i32 = 0; i < size; i++) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.get(i)); if (JThrowable.pending !== null) return;
            let bird: Bird | null = this.bird(layer); if (JThrowable.pending !== null) return;
            if (layer!.getXP() != JMath.round(bird!.x)) { if (JThrowable.pending !== null) return;
                { const jo = bird; const jt = layer!.getXP(); if (JThrowable.pending !== null) return; jo!.x = jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (layer!.getYP() != JMath.round(bird!.y)) { if (JThrowable.pending !== null) return;
                { const jo = bird; const jt = layer!.getYP(); if (JThrowable.pending !== null) return; jo!.y = jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            bird!.rotate = rotate;
            bird!.configured = true;
            JArrays.put(this.birds, i, bird); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < size; i++) {
            jnp(JArrays.get(this.birds, i)).steer(this.birds, size); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let seconds: f64 = JMath.max(0, elapsed) * 0.001; if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < size; i++) {
            jnp(JArrays.get(this.birds, i)).move(changetype<GDGameLayer | null>(layers!.get(i)), seconds); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    remove(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        this.flock!.remove1(layer); if (JThrowable.pending !== null) return;
    }
    

    clear(): void {
        if (JThrowable.pending !== null) return;
        this.flock!.clear(); if (JThrowable.pending !== null) return;
        this.stepped!.clear(); if (JThrowable.pending !== null) return;
        this.birds = new StaticArray<Bird | null>(0);
    }
}

@global export class Bird extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Bird";
    }
    x: f64 = 0.0;
    y: f64 = 0.0;
    vx: f64 = 0.0;
    vy: f64 = 0.0;
    ax: f64 = 0.0;
    ay: f64 = 0.0;
    requestX: f64 = 0.0;
    requestY: f64 = 0.0;
    speed: f64 = 0.0;
    acceleration: f64 = 0.0;
    cohesion: f64 = 0.0;
    separation: f64 = 0.0;
    alignment: f64 = 0.0;
    cohesionRadius: f64 = 0.0;
    separationRadius: f64 = 0.0;
    alignmentRadius: f64 = 0.0;
    rotate: bool = false;
    configured: bool = false;
    changed: i32 = 0;

    jfields_Bird(): void {
        this.x = 0.0;
        this.y = 0.0;
        this.vx = 0.0;
        this.vy = 0.0;
        this.ax = 0.0;
        this.ay = 0.0;
        this.requestX = 0.0;
        this.requestY = 0.0;
        this.speed = 360.0;
        this.acceleration = 360.0;
        this.cohesion = 1.0;
        this.separation = 10.0;
        this.alignment = 1.0;
        this.cohesionRadius = 64.0;
        this.separationRadius = 32.0;
        this.alignmentRadius = 48.0;
        this.rotate = true;
        this.configured = false;
        this.changed = 0;
    }

    jinit_Bird_0(): Bird {
        super.jinit_JObject_0();
        this.jfields_Bird();
        return this;
    }
        

        point(dx: f64, dy: f64, weight: f64): void {
            if (JThrowable.pending !== null) return;
            let length: f64 = JMath.hypot(dx, dy); if (JThrowable.pending !== null) return;
            if (length > 0.0) {
                { const jl = this.requestX; const jt = weight * dx / length; if (JThrowable.pending !== null) return; this.requestX = jl + jt; }; if (JThrowable.pending !== null) return;
                { const jl = this.requestY; const jt = weight * dy / length; if (JThrowable.pending !== null) return; this.requestY = jl + jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
        

        steer(neighbors: StaticArray<Bird | null> | null, size: i32): void {
            if (JThrowable.pending !== null) return;
            let separateX: f64 = 0.0;
            let separateY: f64 = 0.0;
            let alignX: f64 = 0.0;
            let alignY: f64 = 0.0;
            let gatherX: f64 = 0.0;
            let gatherY: f64 = 0.0;
            let close: f64 = this.separationRadius * this.separationRadius;
            let parallel: f64 = this.alignmentRadius * this.alignmentRadius;
            let gather: f64 = this.cohesionRadius * this.cohesionRadius;
            for (let i: i32 = 0; i < size; i++) {
                let other: Bird | null = JArrays.get(neighbors, i); if (JThrowable.pending !== null) return;
                if (other == this) {
                    continue;
                }
                let dx: f64 = other!.x - this.x;
                let dy: f64 = other!.y - this.y;
                let distance: f64 = dx * dx + dy * dy;
                if (distance < close && distance > 0.0) {
                    { const jt = dx / distance; if (JThrowable.pending !== null) return; separateX -= jt; }; if (JThrowable.pending !== null) return;
                    { const jt = dy / distance; if (JThrowable.pending !== null) return; separateY -= jt; }; if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                if (distance < parallel) {
                    alignX += other!.vx;
                    alignY += other!.vy;
                }
                if (distance < gather) {
                    gatherX += dx;
                    gatherY += dy;
                }
            } if (JThrowable.pending !== null) return;
            this.point(separateX, separateY, this.separation); if (JThrowable.pending !== null) return;
            this.point(alignX, alignY, this.alignment); if (JThrowable.pending !== null) return;
            this.point(gatherX, gatherY, this.cohesion); if (JThrowable.pending !== null) return;
            let desired: f64 = JMath.hypot(this.requestX, this.requestY); if (JThrowable.pending !== null) return;
            let factor: f64 = (desired > 0.0 ? this.speed / desired : 0); if (JThrowable.pending !== null) return;
            this.ax = this.requestX * factor - this.vx;
            this.ay = this.requestY * factor - this.vy;
            let length: f64 = JMath.hypot(this.ax, this.ay); if (JThrowable.pending !== null) return;
            if (length > this.acceleration) {
                { const jl = this.ax; const jt = this.acceleration / length; if (JThrowable.pending !== null) return; this.ax = jl * jt; }; if (JThrowable.pending !== null) return;
                { const jl = this.ay; const jt = this.acceleration / length; if (JThrowable.pending !== null) return; this.ay = jl * jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.requestX = 0.0;
            this.requestY = 0.0;
        }
        

        move(layer: GDGameLayer | null, seconds: f64): void {
            if (JThrowable.pending !== null) return;
            let oldX: f64 = this.vx;
            let oldY: f64 = this.vy;
            this.vx += this.ax * seconds;
            this.vy += this.ay * seconds;
            let length: f64 = JMath.hypot(this.vx, this.vy); if (JThrowable.pending !== null) return;
            if (length > this.speed) {
                { const jl = this.vx; const jt = this.speed / length; if (JThrowable.pending !== null) return; this.vx = jl * jt; }; if (JThrowable.pending !== null) return;
                { const jl = this.vy; const jt = this.speed / length; if (JThrowable.pending !== null) return; this.vy = jl * jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.x += (oldX + this.vx) * seconds * 0.5;
            this.y += (oldY + this.vy) * seconds * 0.5;
            let anyType: GDObject | null = layer!.gdObject;
            anyType!.setX_1_int((<i32>(JMath.round(this.x)))); if (JThrowable.pending !== null) return;
            anyType!.setY_1_int((<i32>(JMath.round(this.y)))); if (JThrowable.pending !== null) return;
            if (this.rotate && length > 0.0) {
                let heading: i16 = (<i16>(JMath.floorMod((<i32>(JMath.round(JMath.toDegrees(JMath.atan2(this.vy, this.vx))))), 360))); if (JThrowable.pending !== null) return;
                if (layer!.worldImage!.length > 0) {
                    anyType!.setAngle_1(heading); if (JThrowable.pending !== null) return;
                } else {
                    anyType!.setAngle_2(heading, layer); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            layer!.updatePosition(); if (JThrowable.pending !== null) return;
        }
}

