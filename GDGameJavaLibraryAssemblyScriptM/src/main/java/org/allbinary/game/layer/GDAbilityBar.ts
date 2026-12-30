// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import java.util.ArrayList
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image

// Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
@global export class GDAbilityBar extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDAbilityBar";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDAbilityBar.jclinitDone) return;
        const jsaved = JThrowable.take(); GDAbilityBar.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDAbilityBar.jclinitDone = true;
        GDAbilityBar.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDAbilityBar | null = null;
    static get EMPTY(): GDAbilityBar | null {
        GDAbilityBar.jclinit();
        return GDAbilityBar.jv_EMPTY;
    }
    static set EMPTY(value: GDAbilityBar | null) {
        GDAbilityBar.jclinit();
        GDAbilityBar.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDAbilityBar.jv_EMPTY = new GDAbilityBar().jinit_GDAbilityBar_0();
    }
    slots: JArrayList | null = null;
    icons: JArrayList | null = null;
    startX: i32 = 0;
    startY: i32 = 0;
    stepX: i32 = 0;
    stepY: i32 = 0;
    size: i32 = 0;
    width: i32 = 0;
    height: i32 = 0;
    stride: i32 = 0;
    pixels: StaticArray<i32> | null = null;
    useKeys: bool = false;
    time: i64 = 0;

    jfields_GDAbilityBar(): void {
    this.slots = new JArrayList().jinit_JArrayList_0();
    this.icons = new JArrayList().jinit_JArrayList_0();
    
    
    
    
    
    
    
    
    this.pixels = new StaticArray<i32>(0);
    
    this.time = 0;
    }
    

    jinit_GDAbilityBar_0(): GDAbilityBar {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDAbilityBar();
        return this;
    }
    

    jinit_GDAbilityBar_10(atlas: string | null, names: string | null, width: i32, height: i32, x: i32, y: i32, size: i32, spacing: i32, vertical: bool, keys: bool): GDAbilityBar {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDAbilityBar();
        this.width = width;
        this.height = height;
        this.startX = x;
        this.startY = y;
        this.size = size;
        this.stepX = (vertical ? 0 : size + spacing);
        this.stepY = (vertical ? size + spacing : 0);
        this.useKeys = keys;
        const jiterable_1 = JString.split1(names, ","); if (JThrowable.pending !== null) return this;
        const jiterator_1 = jiterable_1!.iterator()!;
        while (jiterator_1.hasNext()) {
            let icon: string | null = changetype<string | null>(jiterator_1.next());
            this.icons!.add1(icon); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        let image: Image | null = GDWorldImage.load(atlas); if (JThrowable.pending !== null) return this;
        { const jt = image!.getWidth(); if (JThrowable.pending !== null) return this; this.stride = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = new StaticArray<i32>(this.stride * image!.getHeight()); if (JThrowable.pending !== null) return this; this.pixels = jt; }; if (JThrowable.pending !== null) return this;
        image!.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, image!.getHeight()); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    slot(id: string | null): Slot | null {
        if (JThrowable.pending !== null) return null;
        const jiterable_2 = this.slots;
        const jiterator_2 = jiterable_2!.iterator()!;
        while (jiterator_2.hasNext()) {
            let slot: Slot | null = changetype<Slot | null>(jiterator_2.next());
            if (JString.equals1(slot!.id, id)) { if (JThrowable.pending !== null) return null;
                return slot;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Unknown ability ") + jstr(id))); return null; }
        return null;
    }
    

    add(id: string | null, name: string | null, icon: string | null, key: string | null, seconds: f64, maximum: i32): void {
        if (JThrowable.pending !== null) return;
        if (this == GDAbilityBar.EMPTY) {
            { JThrowable.raise(new JIllegalStateException().jinit_JIllegalStateException_1("Uninitialized ability bar")); return; }
        } if (JThrowable.pending !== null) return;
        let found: bool = false;
        const jiterable_3 = this.slots;
        const jiterator_3 = jiterable_3!.iterator()!;
        while (jiterator_3.hasNext()) {
            let existing: Slot | null = changetype<Slot | null>(jiterator_3.next());
            if (JString.equals1(existing!.id, id)) { if (JThrowable.pending !== null) return;
                found = true;
                break;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let slot: Slot | null = (found ? this.slot(id) : new Slot().jinit_Slot_0()); if (JThrowable.pending !== null) return;
        slot!.id = id;
        slot!.name = name;
        slot!.key = key;
        { const jo = slot; const jt = this.icons!.indexOf1(icon); if (JThrowable.pending !== null) return; jo!.icon = jt; }; if (JThrowable.pending !== null) return;
        if (slot!.icon < 0) {
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Missing ability icon ") + jstr(icon))); return; }
        } if (JThrowable.pending !== null) return;
        { const jo = slot; const jt = JMath.max((<i64>0), JMath.round(seconds * 1000.0)); if (JThrowable.pending !== null) return; jo!.interval = jt; }; if (JThrowable.pending !== null) return;
        { const jo = slot; const jt = JMath.max(0, maximum); if (JThrowable.pending !== null) return; jo!.maximum = jt; }; if (JThrowable.pending !== null) return;
        slot!.reset(); if (JThrowable.pending !== null) return;
        if (!found) {
            this.slots!.add1(slot); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        const jiterable_4 = this.slots;
        const jiterator_4 = jiterable_4!.iterator()!;
        while (jiterator_4.hasNext()) {
            let item: Slot | null = changetype<Slot | null>(jiterator_4.next());
            item!.reset(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    lock(id: string | null, locked: bool): void {
        if (JThrowable.pending !== null) return;
        { const jo = this.slot(id); if (JThrowable.pending !== null) return; jnp(jo).locked = locked; }; if (JThrowable.pending !== null) return;
    }
    

    highlight(id: string | null, active: bool): void {
        if (JThrowable.pending !== null) return;
        { const jo = this.slot(id); if (JThrowable.pending !== null) return; jnp(jo).highlighted = active; }; if (JThrowable.pending !== null) return;
    }
    

    triggered(id: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return jnp(this.slot(id)).triggered;
    }
    

    locked(id: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return jnp(this.slot(id)).locked;
    }
    

    charges(id: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(this.slot(id)).charges;
    }
    

    count(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.slots!.size();
    }
    

    key(index: i32): string | null {
        if (JThrowable.pending !== null) return null;
        return jnp(this.slots!.get(index)).key;
    }
    

    keys(): bool {
        return this.useKeys;
    }
    

    remaining(id: string | null): i64 {
        if (JThrowable.pending !== null) return 0;
        return JMath.max(0, jnp(this.slot(id)).deadline - this.time);
    }
    

    begin(now: i64): void {
        if (JThrowable.pending !== null) return;
        this.time = now;
        const jiterable_5 = this.slots;
        const jiterator_5 = jiterable_5!.iterator()!;
        while (jiterator_5.hasNext()) {
            let item: Slot | null = changetype<Slot | null>(jiterator_5.next());
            item!.advance(now); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    input(index: i32, held: bool, pressed: bool): void {
        if (JThrowable.pending !== null) return;
        let slot: Slot | null = changetype<Slot | null>(this.slots!.get(index)); if (JThrowable.pending !== null) return;
        if (pressed || (held && !slot!.held)) {
            slot!.trigger(this.time); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        slot!.held = held;
    }
    

    at(x: i32, y: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        for (let index: i32 = 0; (index < this.slots!.size()) && JThrowable.pending === null; index++) {
            let dx: i32 = x - this.startX - index * this.stepX;
            let dy: i32 = y - this.startY - index * this.stepY;
            if (dx >= 0 && dx < this.size && dy >= 0 && dy < this.size) {
                return index;
            }
        } if (JThrowable.pending !== null) return 0;
        return -1;
    }
    

    click(x1: i32, y1: i32, x2: i32, y2: i32): void {
        if (JThrowable.pending !== null) return;
        let index: i32 = this.at(x1, y1); if (JThrowable.pending !== null) return;
        if (index >= 0 && index == this.at(x2, y2)) { if (JThrowable.pending !== null) return;
            jnp(this.slots!.get(index)).trigger(this.time); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    draw(graphics: Graphics | null, index: i32, x: i32, y: i32, rows: i32): void {
        if (JThrowable.pending !== null) return;
        let start: i32 = this.size - rows;
        if (rows > 0) {
            let offset: i32 = (this.height + index / 4 * this.size + start) * this.stride + index % 4 * this.size; if (JThrowable.pending !== null) return;
            graphics!.drawRGB(this.pixels, offset, this.stride, x, y + start, this.size, rows, true); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    label(graphics: Graphics | null, value: string | null, kind: i32, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let first: i32 = this.height + this.size * ((this.icons!.size() + 6) / 4); if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < JString.length0(value)) && JThrowable.pending === null; i++) {
            let glyph: i32 = JString.indexOf1("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", JCharacter.toUpperCase(JString.charAt1(value, i))); if (JThrowable.pending !== null) return;
            if (glyph < 0) {
                continue;
            }
            let offset: i32 = (first + (kind + glyph / 10) * 30) * this.stride + glyph % 10 * 28; if (JThrowable.pending !== null) return;
            graphics!.drawRGB(this.pixels, offset, this.stride, x + i * 16, y, 28, 30, true); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        graphics!.drawRGB(this.pixels, 0, this.stride, x, y, this.width, this.height, true); if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; (index < this.slots!.size()) && JThrowable.pending === null; index++) {
            let slot: Slot | null = changetype<Slot | null>(this.slots!.get(index)); if (JThrowable.pending !== null) return;
            let left: i32 = x + this.startX + index * this.stepX;
            let top: i32 = y + this.startY + index * this.stepY;
            this.draw(graphics, slot!.icon, left, top, this.size); if (JThrowable.pending !== null) return;
            if (slot!.highlighted) {
                this.draw(graphics, this.icons!.size() + 1, left, top, this.size); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (slot!.locked) {
                this.draw(graphics, this.icons!.size(), left, top, this.size); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            let remaining: i64 = JMath.max(0, slot!.deadline - this.time); if (JThrowable.pending !== null) return;
            if (remaining > (<i64>0) && slot!.interval > 0) {
                this.draw(graphics, this.icons!.size() + 2, left, top, (<i32>(JMath.min(this.size, remaining * (<i64>(this.size)) / slot!.interval)))); if (JThrowable.pending !== null) return;
                this.label(graphics, JLong.toString1((remaining + (<i64>999)) / (<i64>1000)), 5, left + this.size / 2 - 14, top + this.size / 2 - 12); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (this.useKeys) {
                this.label(graphics, slot!.key, 0, left, top - 3); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (slot!.maximum > 0) {
                this.label(graphics, JInteger.toString1(slot!.charges), 4, left + this.size - 29, top + this.size - 31); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

@global export class Slot extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.Slot";
    }
    id: string | null = null;
    name: string | null = null;
    key: string | null = null;
    icon: i32 = 0;
    interval: i64 = 0;
    deadline: i64 = 0;
    maximum: i32 = 0;
    charges: i32 = 0;
    locked: bool = false;
    highlighted: bool = false;
    triggered: bool = false;
    held: bool = false;

    jfields_Slot(): void {
        this.id = "";
        this.name = "";
        this.key = "";
        this.icon = 0;
        this.interval = 0;
        this.deadline = 0;
        this.maximum = 0;
        this.charges = 0;
        this.locked = false;
        this.highlighted = false;
        this.triggered = false;
        this.held = false;
    }

    jinit_Slot_0(): Slot {
        super.jinit_JObject_0();
        this.jfields_Slot();
        return this;
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.deadline = (<i64>0);
            this.charges = this.maximum;
        }
        

        advance(now: i64): void {
            if (JThrowable.pending !== null) return;
            this.triggered = false;
            if (this.deadline == (<i64>0) || this.deadline > now) {
                return;
            }
            if (this.maximum > 0 && this.charges < this.maximum) {
                this.charges++;
            }
            this.deadline = (this.charges < this.maximum ? now + this.interval : 0);
        }
        

        trigger(now: i64): void {
            if (JThrowable.pending !== null) return;
            if (this.locked || this.triggered || ((this.maximum == 0 ? this.deadline > now : this.charges == 0))) {
                return;
            }
            if (this.maximum > 0) {
                this.charges--;
            }
            if (this.interval > (<i64>0) && this.deadline == (<i64>0)) {
                this.deadline = now + this.interval;
            }
            this.triggered = true;
        }
}

