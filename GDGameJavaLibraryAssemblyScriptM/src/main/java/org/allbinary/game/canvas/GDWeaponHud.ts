// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import javax.microedition.lcdui.Graphics
// import org.allbinary.game.layer.GDGameLayer

// Local weapon HUD. The firing behavior remains the source of ammunition counts. 
@global export class GDWeaponHud extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDWeaponHud";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDWeaponHud.jclinitDone) return;
        const jsaved = JThrowable.take(); GDWeaponHud.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDWeaponHud.jclinitDone = true;
        GDWeaponHud.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDWeaponHud | null = null;
    static get EMPTY(): GDWeaponHud | null {
        GDWeaponHud.jclinit();
        return GDWeaponHud.jv_EMPTY;
    }
    static set EMPTY(value: GDWeaponHud | null) {
        GDWeaponHud.jclinit();
        GDWeaponHud.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDWeaponHud.jv_EMPTY = new GDWeaponHud().jinit_GDWeaponHud_3(0, 0, false);
    }
    static readonly PANEL: i32 = 0x142231;
    static readonly TEXT: i32 = 0xf3f6ff;
    static readonly ACTIVE: i32 = 0x52dcff;
    static readonly LOW: i32 = 0xff9455;
    static readonly DISABLED: i32 = 0x405063;
    static readonly FLASH_MILLIS: i32 = 120;
    slots: JArrayList | null = null;
    hotkeys: bool = false;
    width: i32 = 0;
    height: i32 = 0;
    bounds: StaticArray<i32> | null = null;
    selected_f: i32 = 0;
    changedFrame: i64 = 0;
    lastInput: i64 = 0;
    flashUntil: i64 = 0;
    flashColor: i32 = 0;
    remaining: f64 = 0.0;
    duration: f64 = 0.0;

    jfields_GDWeaponHud(): void {
    this.slots = new JArrayList().jinit_JArrayList_0();
    
    
    
    this.bounds = new StaticArray<i32>(2);
    this.selected_f = 0;
    this.changedFrame = (<i64>(-1));
    this.lastInput = (<i64>(-1));
    this.flashUntil = 0;
    this.flashColor = 0;
    this.remaining = 0.0;
    this.duration = 0.0;
    }
    

    jinit_GDWeaponHud_3(width: i32, height: i32, hotkeys: bool): GDWeaponHud {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDWeaponHud();
        this.width = width;
        this.height = height;
        this.hotkeys = hotkeys;
        return this;
    }
    

    setSlot(index: i32, name: string | null, magazine: i32, capacity: i32, reserve: i32, locked: bool): void {
        if (JThrowable.pending !== null) return;
        if (index < 1 || index > 64) {
            return;
        }
        while ((this.slots!.size() < index) && JThrowable.pending === null) {
            this.slots!.add1(new Slot().jinit_Slot_0()); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let slot: Slot | null = changetype<Slot | null>(this.slots!.get(index - 1)); if (JThrowable.pending !== null) return;
        slot!.name = name;
        slot!.locked = locked;
        GDWeaponHud.ammo_4(slot, magazine, capacity, reserve); if (JThrowable.pending !== null) return;
        if (this.selected_f == 0 && !locked) {
            this.selected_f = index;
        }
        { const jt = new StaticArray<i32>(2 + this.slots!.size() * 4); if (JThrowable.pending !== null) return; this.bounds = jt; }; if (JThrowable.pending !== null) return;
        let step: i32 = jidiv(<i32>(this.width), <i32>(this.slots!.size())); if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < this.slots!.size()) && JThrowable.pending === null; i++) {
            let at: i32 = 2 + 4 * i;
            JArrays.put(this.bounds, at, step * i); if (JThrowable.pending !== null) return;
            JArrays.put(this.bounds, at + 1, this.height * 2 / 3); if (JThrowable.pending !== null) return;
            JArrays.put(this.bounds, at + 2, step - 2); if (JThrowable.pending !== null) return;
            JArrays.put(this.bounds, at + 3, this.height / 3); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    static ammo_4(slot: Slot | null, magazine: i32, capacity: i32, reserve: i32): void {
        if (JThrowable.pending !== null) return;
        { const jo = slot; const jt = JMath.max(1, capacity); if (JThrowable.pending !== null) return; jo!.capacity = jt; }; if (JThrowable.pending !== null) return;
        { const jo = slot; const jt = JMath.min(slot!.capacity, magazine); if (JThrowable.pending !== null) return; jo!.magazine = jt; }; if (JThrowable.pending !== null) return;
        slot!.reserve = reserve;
    }
    

    select(index: i32, frame: i64): void {
        if (JThrowable.pending !== null) return;
        if (index < 1 || index > this.slots!.size() || this.selected_f == index || changetype<Slot>(this.slots!.get(index - 1)).locked) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.selected_f = index;
        this.changedFrame = frame;
    }
    

    selected(): i32 {
        return this.selected_f;
    }
    

    changed(state: GDInstructionState | null, layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        let frame: i64 = state!.frameIndex(); if (JThrowable.pending !== null) return false;
        if (this.lastInput != frame && state!.layerVisible(layer!.gdObject!.gdLayerName)) { if (JThrowable.pending !== null) return false;
            this.lastInput = frame;
            let hit: i32 = state!.titleHit(layer, this.bounds); if (JThrowable.pending !== null) return false;
            if (hit >= 0) {
                this.select(hit + 1, frame); if (JThrowable.pending !== null) return false;
            } else if (this.hotkeys) {
                if (state!.justPressed("q") && !this.slots!.isEmpty()) { if (JThrowable.pending !== null) return false;
                    this.select(jirem(<i32>(this.selected_f), <i32>(this.slots!.size())) + 1, frame); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                for (let i: i32 = 1; (i <= this.slots!.size()) && JThrowable.pending === null; i++) {
                    if (state!.justPressed(jstr("Num") + jstr(i))) { if (JThrowable.pending !== null) return false;
                        this.select(i, frame); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return this.changedFrame == frame;
    }
    

    ammo_3(magazine: i32, capacity: i32, reserve: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.selected_f > 0) {
            GDWeaponHud.ammo_4(this.slots!.get(this.selected_f - 1), magazine, capacity, reserve); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    reload(remaining: f64, duration: f64): void {
        if (JThrowable.pending !== null) return;
        { const jt = JMath.max(0, remaining); if (JThrowable.pending !== null) return; this.remaining = jt; }; if (JThrowable.pending !== null) return;
        { const jt = JMath.max(0, duration); if (JThrowable.pending !== null) return; this.duration = jt; }; if (JThrowable.pending !== null) return;
    }
    

    flash(now: i64, empty: bool): void {
        if (JThrowable.pending !== null) return;
        this.flashUntil = now + (<i64>(GDWeaponHud.FLASH_MILLIS));
        this.flashColor = (empty ? GDWeaponHud.LOW : GDWeaponHud.TEXT);
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32, now: i64): void {
        if (JThrowable.pending !== null) return;
        if (this.selected_f == 0) {
            return;
        }
        let slot: Slot | null = changetype<Slot | null>(this.slots!.get(this.selected_f - 1)); if (JThrowable.pending !== null) return;
        let color: i32 = graphics!.getColor(); if (JThrowable.pending !== null) return;
        let accent: i32 = (now < this.flashUntil ? this.flashColor : (slot!.magazine >= 0 && slot!.magazine * 4 <= slot!.capacity ? GDWeaponHud.LOW : GDWeaponHud.ACTIVE));
        GDSettingsDialog.box(graphics, x, y, this.width, this.height, GDWeaponHud.PANEL); if (JThrowable.pending !== null) return;
        let label: string | null = (slot!.magazine < 0 ? "Unlimited" : jstr(jstr(slot!.magazine) + jstr(" / ")) + jstr(((slot!.reserve < 0 ? "Unlimited" : jstr(slot!.reserve)))));
        GDSettingsDialog.text(graphics, slot!.name, x + 8, y + this.height / 6, GDWeaponHud.TEXT); if (JThrowable.pending !== null) return;
        GDSettingsDialog.text(graphics, label, x + 8, y + this.height * 2 / 5, accent); if (JThrowable.pending !== null) return;
        let fill: f64 = (this.remaining > 0.0 && this.duration > 0.0 ? JMath.max(0, 1.0 - this.remaining / this.duration) : (slot!.magazine < 0 ? 1 : (<f64>(slot!.magazine)) / (<f64>(slot!.capacity)))); if (JThrowable.pending !== null) return;
        graphics!.setColor((<i32><u32>0xff000000) | accent); if (JThrowable.pending !== null) return;
        graphics!.fillRect(x + 8, y + this.height * 11 / 20, JMath.toInt(((<f64>((this.width - 16))) * fill)), 4); if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < this.slots!.size()) && JThrowable.pending === null; i++) {
            let at: i32 = 2 + 4 * i;
            let left: i32 = x + JArrays.get(this.bounds, at); if (JThrowable.pending !== null) return;
            let top: i32 = y + JArrays.get(this.bounds, at + 1); if (JThrowable.pending !== null) return;
            let w: i32 = JArrays.get(this.bounds, at + 2); if (JThrowable.pending !== null) return;
            let h: i32 = JArrays.get(this.bounds, at + 3); if (JThrowable.pending !== null) return;
            GDSettingsDialog.box(graphics, left, top, w, h, (this.selected_f == i + 1 ? accent : GDWeaponHud.DISABLED)); if (JThrowable.pending !== null) return;
            GDSettingsDialog.text(graphics, (changetype<Slot>(this.slots!.get(i)).locked ? "-" : JInteger.toString1(i + 1)), left + w / 2 - 4, top + h / 2, (this.selected_f == i + 1 ? GDWeaponHud.PANEL : GDWeaponHud.TEXT)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        graphics!.setColor(color); if (JThrowable.pending !== null) return;
    }
}

export class Slot extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Slot";
    }
    name: string | null = null;
    magazine: i32 = 0;
    capacity: i32 = 0;
    reserve: i32 = 0;
    locked: bool = false;

    jfields_Slot(): void {
        this.name = "";
        this.magazine = 0;
        this.capacity = 0;
        this.reserve = 0;
        this.locked = false;
    }

    jinit_Slot_0(): Slot {
        super.jinit_JObject_0();
        this.jfields_Slot();
        return this;
    }
}

