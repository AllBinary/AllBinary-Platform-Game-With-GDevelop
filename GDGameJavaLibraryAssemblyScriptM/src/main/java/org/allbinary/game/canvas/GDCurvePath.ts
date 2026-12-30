// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import java.util.HashMap
// import java.util.WeakHashMap
// import org.allbinary.game.layer.GDGameLayer

// Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
@global export class GDCurvePath extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDCurvePath";
    }
    paths: JHashMap | null = null;
    motions: JWeakHashMap | null = null;

    jfields_GDCurvePath(): void {
    this.paths = new JHashMap().jinit_JHashMap_0();
    this.motions = new JWeakHashMap().jinit_JWeakHashMap_0();
    }

    jinit_GDCurvePath_0(): GDCurvePath {
        super.jinit_JObject_0();
        this.jfields_GDCurvePath();
        return this;
    }
    

    create(name: string | null, svg: string | null): void {
        if (JThrowable.pending !== null) return;
        let track: Track | null = new Track().jinit_Track_0(); if (JThrowable.pending !== null) return;
        track!.parse(svg); if (JThrowable.pending !== null) return;
        this.paths!.put(name, track); if (JThrowable.pending !== null) return;
    }
    

    endpoint(name: string | null, horizontal: bool): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (!this.paths!.containsKey(name)) { if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        let track: Track | null = changetype<Track | null>(this.paths!.get(name)); if (JThrowable.pending !== null) return 0.0;
        return (horizontal ? track!.x : track!.y);
    }
    

    scale(name: string | null, x: f64, y: f64): void {
        if (JThrowable.pending !== null) return;
        let result: Track | null = new Track().jinit_Track_0(); if (JThrowable.pending !== null) return;
        const jiterable_1 = jnp(this.paths!.get(name)).points; if (JThrowable.pending !== null) return;
        const jiterator_1 = jiterable_1!.iterator()!;
        while (jiterator_1.hasNext()) {
            let point: StaticArray<f64> | null = changetype<StaticArray<f64> | null>(jiterator_1.next());
            result!.add(x * JArrays.get(point, 0), y * JArrays.get(point, 1)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.paths!.put(name, result); if (JThrowable.pending !== null) return;
    }
    

    assign(owner: GDGameLayer | null, name: string | null, repeat: bool): void {
        if (JThrowable.pending !== null) return;
        this.motions!.put(owner, new Motion().jinit_Motion_3(this.paths!.get(name), owner, repeat)); if (JThrowable.pending !== null) return;
    }
    

    position(owner: GDGameLayer | null, offset: f64): void {
        if (JThrowable.pending !== null) return;
        if (this.motions!.containsKey(owner)) { if (JThrowable.pending !== null) return;
            { const jo = this.motions!.get(owner); if (JThrowable.pending !== null) return; jnp(jo).offset = offset; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    accelerate(owner: GDGameLayer | null, target: f64, amount: f64): void {
        if (JThrowable.pending !== null) return;
        if (!this.motions!.containsKey(owner)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let motion: Motion | null = changetype<Motion | null>(this.motions!.get(owner)); if (JThrowable.pending !== null) return;
        motion!.target = target;
        { const jo = motion; const jt = JMath.abs(amount); if (JThrowable.pending !== null) return; jo!.acceleration = jt; }; if (JThrowable.pending !== null) return;
    }
    

    speed(owner: GDGameLayer | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return (this.motions!.containsKey(owner) ? jnp(this.motions!.get(owner)).speed : 0);
    }
    

    angle(owner: GDGameLayer | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return (this.motions!.containsKey(owner) ? jnp(this.motions!.get(owner)).angle : 0);
    }
    

    step(layer: GDGameLayer | null, delta: i64): void {
        if (JThrowable.pending !== null) return;
        if (!this.motions!.containsKey(layer)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let motion: Motion | null = changetype<Motion | null>(this.motions!.get(layer)); if (JThrowable.pending !== null) return;
        let change: f64 = motion!.acceleration * delta / 1000.0; if (JThrowable.pending !== null) return;
        { const jo = motion; const jl = jo!.speed; const jt = JMath.max(-change, JMath.min(change, motion!.target - motion!.speed)); if (JThrowable.pending !== null) return; jo!.speed = jl + jt; }; if (JThrowable.pending !== null) return;
        let track: Track | null = motion!.track;
        motion!.offset += motion!.speed * delta / 1000.0; if (JThrowable.pending !== null) return;
        if (motion!.repeat) {
            { const jo = motion; const jl = jo!.offset; const jt = JMath.floor(motion!.offset / track!.length) * (<f64>(track!.length)); if (JThrowable.pending !== null) return; jo!.offset = jl - jt; }; if (JThrowable.pending !== null) return;
        } else {
            { const jo = motion; const jt = JMath.max(0, JMath.min(track!.length, motion!.offset)); if (JThrowable.pending !== null) return; jo!.offset = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let high: i32 = track!.points!.size() - 1; if (JThrowable.pending !== null) return;
        let low: i32 = 0;
        while (high - low > 1) {
            let middle: i32 = (high + low) / 2; if (JThrowable.pending !== null) return;
            if (JArrays.get(track!.points!.get(middle), 2) < motion!.offset) { if (JThrowable.pending !== null) return;
                low = middle;
            } else { if (JThrowable.pending !== null) return;
                high = middle;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let a: StaticArray<f64> | null = track!.points!.get(low); if (JThrowable.pending !== null) return;
        let b: StaticArray<f64> | null = track!.points!.get(high); if (JThrowable.pending !== null) return;
        let t: f64 = (motion!.offset - JArrays.get(a, 2)) / JMath.max(0.000001, JArrays.get(b, 2) - JArrays.get(a, 2)); if (JThrowable.pending !== null) return;
        { const jo = motion; const jt = JMath.toDegrees(JMath.atan2(JArrays.get(b, 1) - JArrays.get(a, 1), JArrays.get(b, 0) - JArrays.get(a, 0))) + (<f64>(((motion!.speed < 0 ? 180 : 0)))); if (JThrowable.pending !== null) return; jo!.angle = jt; }; if (JThrowable.pending !== null) return;
        if (motion!.angle < 0) {
            motion!.angle += 360;
        }
        layer!.gdObject!.setX_1_int((<i32>(JMath.round(motion!.x + JArrays.get(a, 0) + (JArrays.get(b, 0) - JArrays.get(a, 0)) * t)))); if (JThrowable.pending !== null) return;
        layer!.gdObject!.setY_1_int((<i32>(JMath.round(motion!.y + JArrays.get(a, 1) + (JArrays.get(b, 1) - JArrays.get(a, 1)) * t)))); if (JThrowable.pending !== null) return;
        layer!.updatePosition(); if (JThrowable.pending !== null) return;
    }
}

@global export class Track extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Track";
    }
    points: JArrayList | null = null;
    length: f64 = 0.0;
    x: f64 = 0.0;
    y: f64 = 0.0;
    cx: f64 = 0.0;
    cy: f64 = 0.0;

    jfields_Track(): void {
        this.points = new JArrayList().jinit_JArrayList_0();
        this.length = 0.0;
        
        
        this.cx = 0.0;
        this.cy = 0.0;
    }

    jinit_Track_0(): Track {
        super.jinit_JObject_0();
        this.jfields_Track();
        return this;
    }
        

        add(x: f64, y: f64): void {
            if (JThrowable.pending !== null) return;
            if (!this.points!.isEmpty()) { if (JThrowable.pending !== null) return;
                { const jl = this.length; const jt = JMath.hypot(x - this.x, y - this.y); if (JThrowable.pending !== null) return; this.length = JMath.toInt(jl + jt); }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.x = x;
            this.y = y;
            this.points!.add1(StaticArray.fromArray<f64>([x, y, (<f64>(this.length))])); if (JThrowable.pending !== null) return;
        }
        

        cubic(a: f64, b: f64, c: f64, d: f64, e: f64, f: f64): void {
            if (JThrowable.pending !== null) return;
            let startX: f64 = this.x;
            let startY: f64 = this.y;
            for (let i: i32 = 1; i <= 48; i++) {
                let t: f64 = (<f64>(i)) / 48.0; if (JThrowable.pending !== null) return;
                let u: f64 = 1.0 - t;
                this.add(u * u * u * startX + 3.0 * u * u * t * a + 3.0 * u * t * t * c + t * t * t * e, u * u * u * startY + 3.0 * u * u * t * b + 3.0 * u * t * t * d + t * t * t * f); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.cx = c;
            this.cy = d;
        }
        

        parse(svg: string | null): void {
            if (JThrowable.pending !== null) return;
            let index: i32 = 0;
            let mode: u16 = (<u16>0x4D);
            let values: StaticArray<f64> | null = new StaticArray<f64>(6);
            let count: i32 = 0;
            while ((index < JString.length0(svg)) && JThrowable.pending === null) {
                let first: u16 = JString.charAt1(svg, index); if (JThrowable.pending !== null) return;
                if (JCharacter.isWhitespace(first) || first == (<u16>0x2C)) { if (JThrowable.pending !== null) return;
                    index++;
                    continue;
                } if (JThrowable.pending !== null) return;
                if (JCharacter.isLetter(first)) { if (JThrowable.pending !== null) return;
                    mode = first;
                    index++;
                    if (mode == (<u16>0x7A) || mode == (<u16>0x5A)) {
                        this.add(JArrays.get(this.points!.get(0), 0), JArrays.get(this.points!.get(0), 1)); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    continue;
                } if (JThrowable.pending !== null) return;
                let start: i32 = index;
                if (first == (<u16>0x2D) || first == (<u16>0x2B)) {
                    index++;
                }
                while ((index < JString.length0(svg) && JCharacter.isDigit(JString.charAt1(svg, index))) && JThrowable.pending === null) {
                    index++;
                } if (JThrowable.pending !== null) return;
                if (index < JString.length0(svg) && JString.charAt1(svg, index) == (<u16>0x2E)) { if (JThrowable.pending !== null) return;
                    index++;
                    while ((index < JString.length0(svg) && JCharacter.isDigit(JString.charAt1(svg, index))) && JThrowable.pending === null) {
                        index++;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                let base: f64 = (JCharacter.isLowerCase(mode) ? ((count % 2 == 0 ? this.x : this.y)) : 0); if (JThrowable.pending !== null) return;
                JArrays.put(values, count++, base + JDouble.parseDouble(JString.substring2(svg, start, index))); if (JThrowable.pending !== null) return;
                { const jsel = JCharacter.toUpperCase(mode); if (JThrowable.pending !== null) return; switch (jsel) {
                    case (<u16>0x4D):
                    case (<u16>0x4C):
                        if (count == 2) {
                            this.add(JArrays.get(values, 0), JArrays.get(values, 1)); if (JThrowable.pending !== null) return;
                            count = 0;
                        } if (JThrowable.pending !== null) return;
                        break;
                    case (<u16>0x43):
                        if (count == 6) {
                            this.cubic(JArrays.get(values, 0), JArrays.get(values, 1), JArrays.get(values, 2), JArrays.get(values, 3), JArrays.get(values, 4), JArrays.get(values, 5)); if (JThrowable.pending !== null) return;
                            count = 0;
                        } if (JThrowable.pending !== null) return;
                        break;
                    case (<u16>0x53):
                        if (count == 4) {
                            this.cubic(2.0 * this.x - this.cx, 2.0 * this.y - this.cy, JArrays.get(values, 0), JArrays.get(values, 1), JArrays.get(values, 2), JArrays.get(values, 3)); if (JThrowable.pending !== null) return;
                            count = 0;
                        } if (JThrowable.pending !== null) return;
                        break;
                    default:
                        { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Unsupported SVG command ") + jstr(mode))); return; }
                } } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (count != 0 || this.length == 0) {
                { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1("Incomplete SVG path")); return; }
            } if (JThrowable.pending !== null) return;
        }
}

@global export class Motion extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Motion";
    }
    track: Track | null = null;
    x: f64 = 0.0;
    y: f64 = 0.0;
    repeat: bool = false;
    speed: f64 = 0.0;
    target: f64 = 0.0;
    acceleration: f64 = 0.0;
    offset: f64 = 0.0;
    angle: f64 = 0.0;

    jfields_Motion(): void {
        
        
        
        
        this.speed = 0.0;
        this.target = 0.0;
        this.acceleration = 0.0;
        this.offset = 0.0;
        this.angle = 0.0;
    }
        

        jinit_Motion_3(track: Track | null, layer: GDGameLayer | null, repeat: bool): Motion {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Motion();
            this.track = track;
            { const jt = layer!.getXP() - JArrays.get(track!.points!.get(0), 0); if (JThrowable.pending !== null) return this; this.x = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = layer!.getYP() - JArrays.get(track!.points!.get(0), 1); if (JThrowable.pending !== null) return this; this.y = jt; }; if (JThrowable.pending !== null) return this;
            this.repeat = repeat;
            return this;
        }
}

