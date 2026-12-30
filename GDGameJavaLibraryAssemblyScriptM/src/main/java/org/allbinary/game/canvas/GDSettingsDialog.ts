// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import java.util.HashMap
// import javax.microedition.lcdui.Font
// import javax.microedition.lcdui.Graphics
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// import org.json.me.JSONObject

// Original dialog bounds and labels, shared settings by storage name. 
@global export class GDSettingsDialog extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDSettingsDialog";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDSettingsDialog.jclinitDone) return;
        const jsaved = JThrowable.take(); GDSettingsDialog.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDSettingsDialog.jclinitDone = true;
        GDSettingsDialog.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDSettingsDialog | null = null;
    static get EMPTY(): GDSettingsDialog | null {
        GDSettingsDialog.jclinit();
        return GDSettingsDialog.jv_EMPTY;
    }
    static set EMPTY(value: GDSettingsDialog | null) {
        GDSettingsDialog.jclinit();
        GDSettingsDialog.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDSettingsDialog.jv_EMPTY = new GDSettingsDialog().jinit_GDSettingsDialog_9(false, false, false, false, "", "", "", new StaticArray<i32>(0), new StaticArray<string | null>(0));
    }
    static readonly SLIDER: i32 = 0;
    static readonly TOGGLE: i32 = 1;
    static readonly CHOICE: i32 = 2;
    pause: bool = false;
    freeze: bool = false;
    save: bool = false;
    closeOnEscape: bool = false;
    title: string | null = null;
    storage: string | null = null;
    resetLabel: string | null = null;
    bounds: StaticArray<i32> | null = null;
    buttons: StaticArray<string | null> | null = null;
    rows: JArrayList | null = null;
    categories: JArrayList | null = null;
    page_f: i32 = 0;
    selection: i32 = 0;
    first: i32 = 0;
    previousScale: f64 = 0.0;
    lastInput: i64 = 0;
    changed_f: i64 = 0;
    moved_f: i64 = 0;
    closed: i64 = 0;
    clicked_f: string | null = null;

    jfields_GDSettingsDialog(): void {
    
    
    
    
    
    
    
    
    
    this.rows = new JArrayList().jinit_JArrayList_0();
    this.categories = new JArrayList().jinit_JArrayList_0();
    this.page_f = 0;
    this.selection = 0;
    this.first = 0;
    this.previousScale = 1.0;
    this.lastInput = (<i64>(-1));
    this.changed_f = (<i64>(-1));
    this.moved_f = (<i64>(-1));
    this.closed = (<i64>(-1));
    this.clicked_f = "";
    }
    

    jinit_GDSettingsDialog_9(pause: bool, freeze: bool, save: bool, closeOnEscape: bool, title: string | null, storage: string | null, resetLabel: string | null, bounds: StaticArray<i32> | null, buttons: StaticArray<string | null> | null): GDSettingsDialog {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDSettingsDialog();
        this.pause = pause;
        this.freeze = freeze;
        this.save = save;
        this.closeOnEscape = closeOnEscape;
        this.title = title;
        this.storage = storage;
        this.resetLabel = resetLabel;
        this.bounds = bounds;
        this.buttons = buttons;
        return this;
    }
    

    add(state: GDInstructionState | null, item: Item | null, caption: string | null, category: string | null): void {
        if (JThrowable.pending !== null) return;
        const jiterable_1 = this.rows;
        const jiterator_1 = jiterable_1!.iterator()!;
        while (jiterator_1.hasNext()) {
            let row: Row | null = changetype<Row | null>(jiterator_1.next());
            if (JString.equals1(row!.item!.id, item!.id)) { if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let shared: Item | null = state!.dialogs!.register(state, this, item); if (JThrowable.pending !== null) return;
        this.rows!.add1(new Row().jinit_Row_3(shared, caption, category)); if (JThrowable.pending !== null) return;
        if (!this.categories!.contains(category)) { if (JThrowable.pending !== null) return;
            this.categories!.add1(category); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    slider(state: GDInstructionState | null, id: string | null, label: string | null, low: f64, high: f64, initial: f64, step: f64, suffix: string | null, group: string | null): void {
        if (JThrowable.pending !== null) return;
        this.add(state, new Item().jinit_Item_8(GDSettingsDialog.SLIDER, id, low, high, step, initial, new StaticArray<string | null>(0), suffix), label, group); if (JThrowable.pending !== null) return;
    }
    

    toggle(state: GDInstructionState | null, id: string | null, label: string | null, on: bool, group: string | null): void {
        if (JThrowable.pending !== null) return;
        this.add(state, new Item().jinit_Item_8(GDSettingsDialog.TOGGLE, id, 0, 1, 1, (on ? 1 : 0), new StaticArray<string | null>(0), ""), label, group); if (JThrowable.pending !== null) return;
    }
    

    choice(state: GDInstructionState | null, id: string | null, label: string | null, values: string | null, initial: i32, group: string | null): void {
        if (JThrowable.pending !== null) return;
        let options: StaticArray<string | null> | null = JString.split1(values, ","); if (JThrowable.pending !== null) return;
        this.add(state, new Item().jinit_Item_8(GDSettingsDialog.CHOICE, id, 0, options!.length - 1, 1, initial, options, ""), label, group); if (JThrowable.pending !== null) return;
    }
    

    describe(id: string | null, text: string | null): void {
        if (JThrowable.pending !== null) return;
        const jiterable_2 = this.rows;
        const jiterator_2 = jiterable_2!.iterator()!;
        while (jiterator_2.hasNext()) {
            let row: Row | null = changetype<Row | null>(jiterator_2.next());
            if (JString.equals1(row!.item!.id, id)) { if (JThrowable.pending !== null) return;
                row!.description = text;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    reset(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        this.rows!.clear(); if (JThrowable.pending !== null) return;
        this.categories!.clear(); if (JThrowable.pending !== null) return;
        this.lastInput = (<i64>(-1));
        this.closed = (<i64>(-1));
        this.moved_f = (<i64>(-1));
        this.changed_f = (<i64>(-1));
        this.clicked_f = "";
        layer!.setVisible(false); if (JThrowable.pending !== null) return;
    }
    

    open(state: GDInstructionState | null, layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (!layer!.isVisible() && this.freeze) { if (JThrowable.pending !== null) return;
            this.previousScale = state!.timeScale;
            state!.timeScale = 0.0;
        } if (JThrowable.pending !== null) return;
        if (!this.pause) {
            state!.dialogs!.active = this.storage;
        }
        this.page_f = 0;
        this.selection = 0;
        this.first = 0;
        { const jt = state!.frameIndex(); if (JThrowable.pending !== null) return; this.lastInput = jt; }; if (JThrowable.pending !== null) return;
        this.closed = (<i64>(-1));
        this.clicked_f = "";
        layer!.setVisible(true); if (JThrowable.pending !== null) return;
    }
    

    close(state: GDInstructionState | null, layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (this.freeze) {
            state!.timeScale = this.previousScale;
        }
        { const jt = state!.frameIndex(); if (JThrowable.pending !== null) return; this.closed = jt; }; if (JThrowable.pending !== null) return;
        layer!.setVisible(false); if (JThrowable.pending !== null) return;
    }
    

    page(): i32 {
        return this.page_f;
    }
    

    rowCount(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.rows!.size();
    }
    

    wasClosed(frame: i64): bool {
        return this.closed == frame;
    }
    

    moved(frame: i64): bool {
        return this.moved_f == frame;
    }
    

    changed(frame: i64): bool {
        return this.changed_f == frame;
    }
    

    clicked(name: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return !JString.isEmpty0(name) && JString.equalsIgnoreCase1(this.clicked_f, name);
    }
    

    count(): i32 {
        if (JThrowable.pending !== null) return 0;
        if (this.pause) {
            return this.buttons!.length;
        }
        if (this.categories!.isEmpty()) { if (JThrowable.pending !== null) return 0;
            return 0;
        } if (JThrowable.pending !== null) return 0;
        let count: i32 = 0;
        let category: string | null = changetype<string | null>(this.categories!.get(this.page_f)); if (JThrowable.pending !== null) return 0;
        const jiterable_3 = this.rows;
        const jiterator_3 = jiterable_3!.iterator()!;
        while (jiterator_3.hasNext()) {
            let row: Row | null = changetype<Row | null>(jiterator_3.next());
            if (JString.equals1(row!.category, category)) { if (JThrowable.pending !== null) return 0;
                count++;
            } if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        return count;
    }
    

    row(index: i32): Row | null {
        if (JThrowable.pending !== null) return null;
        let category: string | null = changetype<string | null>(this.categories!.get(this.page_f)); if (JThrowable.pending !== null) return null;
        let current: i32 = 0;
        const jiterable_4 = this.rows;
        const jiterator_4 = jiterable_4!.iterator()!;
        while (jiterator_4.hasNext()) {
            let row: Row | null = changetype<Row | null>(jiterator_4.next());
            if (JString.equals1(row!.category, category) && current++ == index) { if (JThrowable.pending !== null) return null;
                return row;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        { JThrowable.raise(new JIndexOutOfBoundsException().jinit_JIndexOutOfBoundsException_1(jstr("Settings row ") + jstr(index))); return null; }
        return null;
    }
    

    capacity(): i32 {
        if (JThrowable.pending !== null) return 0;
        if (this.pause) {
            return this.buttons!.length;
        }
        return JMath.max(1, jidiv(<i32>((JArrays.get(this.bounds, 22) + JArrays.get(this.bounds, 2))), <i32>((JArrays.get(this.bounds, 6) + JArrays.get(this.bounds, 2)))));
    }
    

    top(index: i32): i32 {
        return JArrays.get(this.bounds, 4) + (index - this.first) * (JArrays.get(this.bounds, 6) + JArrays.get(this.bounds, 2));
    }
    

    static contains(bounds: StaticArray<i32> | null, offset: i32, x: i32, y: i32): bool {
        return x >= JArrays.get(bounds, offset) && y >= JArrays.get(bounds, offset + 1) && x < +(JArrays.get(bounds, offset)) + (JArrays.get(bounds, offset + 2)) && y < +(JArrays.get(bounds, offset + 1)) + (JArrays.get(bounds, offset + 3));
    }
    

    adjust(state: GDInstructionState | null, item: Item | null, desired: f64): void {
        if (JThrowable.pending !== null) return;
        let previous: f64 = item!.value;
        item!.assign(desired); if (JThrowable.pending !== null) return;
        if (previous != item!.value) {
            { const jt = state!.frameIndex(); if (JThrowable.pending !== null) return; this.changed_f = jt; }; if (JThrowable.pending !== null) return;
            state!.dialogs!.write(state, this, item); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    select(state: GDInstructionState | null, index: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.selection != index) {
            { const jt = state!.frameIndex(); if (JThrowable.pending !== null) return; this.moved_f = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.selection = index;
        { const jt = JMath.max(0, JMath.min(this.first, index)); if (JThrowable.pending !== null) return; this.first = jt; }; if (JThrowable.pending !== null) return;
        if (index >= this.first + this.capacity()) { if (JThrowable.pending !== null) return;
            { const jt = index - this.capacity() + 1; if (JThrowable.pending !== null) return; this.first = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    input(state: GDInstructionState | null, layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        let frame: i64 = state!.frameIndex(); if (JThrowable.pending !== null) return;
        if (this.lastInput == frame) {
            return;
        }
        this.lastInput = frame;
        this.clicked_f = "";
        if (!layer!.isVisible()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let px: i32 = state!.dialogCoordinate(layer, true); if (JThrowable.pending !== null) return;
        let py: i32 = state!.dialogCoordinate(layer, false); if (JThrowable.pending !== null) return;
        if ((this.closeOnEscape && state!.justPressed("Escape")) || (!this.pause && GDSettingsDialog.contains(this.bounds, 11, px, py))) { if (JThrowable.pending !== null) return;
            this.close(state, layer); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (!this.pause) {
            if (GDSettingsDialog.contains(this.bounds, 15, px, py)) { if (JThrowable.pending !== null) return;
                const jiterable_5 = this.rows;
                const jiterator_5 = jiterable_5!.iterator()!;
                while (jiterator_5.hasNext()) {
                    let row: Row | null = changetype<Row | null>(jiterator_5.next());
                    this.adjust(state, row!.item, row!.item!.initial); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            if (this.categories!.size() > 1 && py >= JArrays.get(this.bounds, 8) && py < +(JArrays.get(this.bounds, 8)) + (JArrays.get(this.bounds, 10)) && px >= JArrays.get(this.bounds, 7)) { if (JThrowable.pending !== null) return;
                let requested: i32 = jidiv(<i32>((px - JArrays.get(this.bounds, 7))), <i32>((JArrays.get(this.bounds, 9) + JArrays.get(this.bounds, 2)))); if (JThrowable.pending !== null) return;
                if (requested < this.categories!.size() && requested != this.page_f) { if (JThrowable.pending !== null) return;
                    this.page_f = requested;
                    this.first = 0;
                    this.selection = 0;
                    this.moved_f = frame;
                } if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let count: i32 = this.count(); if (JThrowable.pending !== null) return;
        if (count == 0) {
            return;
        }
        if (state!.justPressed("Up") || state!.justPressed("w")) { if (JThrowable.pending !== null) return;
            this.select(state, jirem(<i32>((this.selection + count - 1)), <i32>(count))); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (state!.justPressed("Down") || state!.justPressed("s")) { if (JThrowable.pending !== null) return;
            this.select(state, jirem(<i32>((this.selection + 1)), <i32>(count))); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let left: i32 = JArrays.get(this.bounds, 3); if (JThrowable.pending !== null) return;
        let width: i32 = JArrays.get(this.bounds, 5); if (JThrowable.pending !== null) return;
        let hit: bool = false;
        if (px >= left && px < left + width) {
            for (let i: i32 = this.first; (i < JMath.min(count, this.first + this.capacity())) && JThrowable.pending === null; i++) {
                if (py >= this.top(i) && py < this.top(i) + (JArrays.get(this.bounds, 6))) { if (JThrowable.pending !== null) return;
                    this.select(state, i); if (JThrowable.pending !== null) return;
                    hit = true;
                    break;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let confirm: bool = state!.justPressed("Return") || state!.justPressed("Space"); if (JThrowable.pending !== null) return;
        if (this.pause) {
            if (hit || confirm) {
                { const jt = JArrays.get(this.buttons, this.selection); if (JThrowable.pending !== null) return; this.clicked_f = jt; }; if (JThrowable.pending !== null) return;
                this.close(state, layer); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let previous: bool = state!.justPressed("Left") || state!.justPressed("a"); if (JThrowable.pending !== null) return;
        let next: bool = state!.justPressed("Right") || state!.justPressed("d"); if (JThrowable.pending !== null) return;
        if (!hit && !previous && !next && !confirm) {
            return;
        }
        let item: Item | null = jnp(this.row(this.selection)).item; if (JThrowable.pending !== null) return;
        if (item!.kind == GDSettingsDialog.TOGGLE) {
            this.adjust(state, item, (item!.value >= 0.5 ? 0 : 1)); if (JThrowable.pending !== null) return;
        } else if (item!.kind == GDSettingsDialog.CHOICE) {
            let step: i32 = (previous || hit && px < left + width * 3 / 5 ? -1 : 1); if (JThrowable.pending !== null) return;
            let size: i32 = item!.choices!.length;
            if (size > 0) {
                this.adjust(state, item, jirem(<i32>(((<i32>(item!.value)) + size + step)), <i32>(size))); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } else if (hit) {
            let sliderLeft: i32 = left + width / 2; if (JThrowable.pending !== null) return;
            let fraction: f64 = (<f64>((px - sliderLeft))) / (<f64>(JMath.max(1, width / 2 - 100))); if (JThrowable.pending !== null) return;
            this.adjust(state, item, item!.low + (item!.high - item!.low) * JMath.max(0, JMath.min(1, fraction))); if (JThrowable.pending !== null) return;
        } else if (!confirm) {
            this.adjust(state, item, item!.value + ((previous ? -item!.step : item!.step))); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    static box(g: Graphics | null, left: i32, top: i32, w: i32, h: i32, color: i32): void {
        if (JThrowable.pending !== null) return;
        if (w <= 0 || h <= 0) {
            return;
        }
        g!.setColor((<i32><u32>0xff000000) | color); if (JThrowable.pending !== null) return;
        if (w < 12 || h < 12) {
            g!.fillRect(left, top, w, h); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        g!.fillRect(left, top + 4, w, h - 8); if (JThrowable.pending !== null) return;
        g!.fillRect(left + 1, top + 2, w - 2, 2); if (JThrowable.pending !== null) return;
        g!.fillRect(left + 1, top + h - 4, w - 2, 2); if (JThrowable.pending !== null) return;
        g!.fillRect(left + 2, top + 1, w - 4, 1); if (JThrowable.pending !== null) return;
        g!.fillRect(left + 2, top + h - 2, w - 4, 1); if (JThrowable.pending !== null) return;
        g!.fillRect(left + 4, top, w - 8, 1); if (JThrowable.pending !== null) return;
        g!.fillRect(left + 4, top + h - 1, w - 8, 1); if (JThrowable.pending !== null) return;
    }
    

    static text(g: Graphics | null, label: string | null, left: i32, middle: i32, color: i32): void {
        if (JThrowable.pending !== null) return;
        g!.setColor((<i32><u32>0xff000000) | color); if (JThrowable.pending !== null) return;
        g!.drawString(label, left, middle - jnp<Font | null>(g!.getFont()).getHeight() / 2, Graphics.TOP | Graphics.LEFT); if (JThrowable.pending !== null) return;
    }
    

    static center(g: Graphics | null, label: string | null, x: i32, middle: i32): void {
        if (JThrowable.pending !== null) return;
        GDSettingsDialog.text(g, label, x - jnp<Font | null>(g!.getFont()).stringWidth(label) / 2, middle, 0xffffff); if (JThrowable.pending !== null) return;
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let original: Font | null = graphics!.getFont(); if (JThrowable.pending !== null) return;
        let color: i32 = graphics!.getColor(); if (JThrowable.pending !== null) return;
        let width: i32 = JArrays.get(this.bounds, 0); if (JThrowable.pending !== null) return;
        let height: i32 = JArrays.get(this.bounds, 1); if (JThrowable.pending !== null) return;
        let accent: i32 = (this.pause ? 0x9959ba : 0x316eaf);
        { do {
            GDSettingsDialog.box(graphics, x + 16, y + 16, width - 32, height - 32, 0x172640); if (JThrowable.pending !== null) break;
            graphics!.setFont(Font.getFont_3(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30)); if (JThrowable.pending !== null) break;
            GDSettingsDialog.center(graphics, this.title, x + width / 2, y + 58); if (JThrowable.pending !== null) break;
            graphics!.setFont(Font.getFont_3(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22)); if (JThrowable.pending !== null) break;
            if (!this.pause) {
                GDSettingsDialog.box(graphics, x + JArrays.get(this.bounds, 11), y + JArrays.get(this.bounds, 12), JArrays.get(this.bounds, 13), JArrays.get(this.bounds, 14), 0x953a64); if (JThrowable.pending !== null) break;
                GDSettingsDialog.center(graphics, "X", x + JArrays.get(this.bounds, 11) + JArrays.get(this.bounds, 13) / 2, y + JArrays.get(this.bounds, 12) + JArrays.get(this.bounds, 14) / 2); if (JThrowable.pending !== null) break;
                if (this.categories!.size() > 1) { if (JThrowable.pending !== null) break;
                    for (let i: i32 = 0; (i < this.categories!.size()) && JThrowable.pending === null; i++) {
                        let left: i32 = x + JArrays.get(this.bounds, 7) + i * (JArrays.get(this.bounds, 9) + JArrays.get(this.bounds, 2)); if (JThrowable.pending !== null) break;
                        GDSettingsDialog.box(graphics, left, y + JArrays.get(this.bounds, 8), JArrays.get(this.bounds, 9), JArrays.get(this.bounds, 10), (i == this.page_f ? accent : 0x324763)); if (JThrowable.pending !== null) break;
                        GDSettingsDialog.center(graphics, changetype<string | null>(this.categories!.get(i)), left + JArrays.get(this.bounds, 9) / 2, y + JArrays.get(this.bounds, 8) + JArrays.get(this.bounds, 10) / 2); if (JThrowable.pending !== null) break;
                    } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                GDSettingsDialog.box(graphics, x + JArrays.get(this.bounds, 15), y + JArrays.get(this.bounds, 16), JArrays.get(this.bounds, 17), JArrays.get(this.bounds, 18), 0x804666); if (JThrowable.pending !== null) break;
                GDSettingsDialog.center(graphics, this.resetLabel, x + JArrays.get(this.bounds, 15) + JArrays.get(this.bounds, 17) / 2, y + JArrays.get(this.bounds, 16) + JArrays.get(this.bounds, 18) / 2); if (JThrowable.pending !== null) break;
                if (this.count() > 0 && !JString.isEmpty0(jnp(this.row(this.selection)).description) && width > 700) { if (JThrowable.pending !== null) break;
                    graphics!.setFont(Font.getFont_3(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 18)); if (JThrowable.pending !== null) break;
                    GDSettingsDialog.text(graphics, jnp(this.row(this.selection)).description, x + JArrays.get(this.bounds, 15) + JArrays.get(this.bounds, 17) + 14, y + JArrays.get(this.bounds, 16) + JArrays.get(this.bounds, 18) / 2, 0xbbcde4); if (JThrowable.pending !== null) break;
                    graphics!.setFont(Font.getFont_3(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22)); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            let left: i32 = x + JArrays.get(this.bounds, 3); if (JThrowable.pending !== null) break;
            let w: i32 = JArrays.get(this.bounds, 5); if (JThrowable.pending !== null) break;
            let h: i32 = JArrays.get(this.bounds, 6); if (JThrowable.pending !== null) break;
            for (let i: i32 = this.first; (i < JMath.min(this.count(), this.first + this.capacity())) && JThrowable.pending === null; i++) {
                let top: i32 = y + this.top(i); if (JThrowable.pending !== null) break;
                let middle: i32 = top + h / 2; if (JThrowable.pending !== null) break;
                GDSettingsDialog.box(graphics, left, top, w, h, (i == this.selection ? accent : 0x2a415e)); if (JThrowable.pending !== null) break;
                if (this.pause) {
                    GDSettingsDialog.center(graphics, JArrays.get(this.buttons, i), left + w / 2, middle); if (JThrowable.pending !== null) break;
                } else {
                    let row: Row | null = this.row(i); if (JThrowable.pending !== null) break;
                    let item: Item | null = row!.item;
                    GDSettingsDialog.text(graphics, row!.caption, left + 16, middle, 0xffffff); if (JThrowable.pending !== null) break;
                    if (item!.kind == GDSettingsDialog.SLIDER) {
                        let track: i32 = left + w / 2; if (JThrowable.pending !== null) break;
                        let range: i32 = w / 2 - 100; if (JThrowable.pending !== null) break;
                        let fill: i32 = (<i32>(JMath.round(range * (item!.value - item!.low) / JMath.max(0.000001, item!.high - item!.low)))); if (JThrowable.pending !== null) break;
                        GDSettingsDialog.box(graphics, track, middle - 4, range, 8, 0x101c2b); if (JThrowable.pending !== null) break;
                        if (fill > 0) {
                            GDSettingsDialog.box(graphics, track, middle - 4, fill, 8, 0x88d9ed); if (JThrowable.pending !== null) break;
                        } if (JThrowable.pending !== null) break;
                        graphics!.setColor((<i32><u32>0xffffffff)); if (JThrowable.pending !== null) break;
                        graphics!.fillArc(track + fill - 8, middle - 8, 16, 16, 0, 360); if (JThrowable.pending !== null) break;
                        GDSettingsDialog.center(graphics, item!.label(), left + w - 51, middle); if (JThrowable.pending !== null) break;
                    } else if (item!.kind == GDSettingsDialog.TOGGLE) {
                        GDSettingsDialog.box(graphics, left + w - 108, top + 14, 90, h - 28, (item!.value >= 0.5 ? 0x267958 : 0x536079)); if (JThrowable.pending !== null) break;
                        GDSettingsDialog.center(graphics, item!.label(), left + w - 63, middle); if (JThrowable.pending !== null) break;
                    } else {
                        GDSettingsDialog.center(graphics, jstr(jstr("<  ") + jstr(item!.label())) + jstr("  >"), left + 3 * w / 4, middle); if (JThrowable.pending !== null) break;
                    } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false);
        { const jfin_N96472 = JThrowable.take();
            graphics!.setFont(original); if (JThrowable.pending !== null) return;
            graphics!.setColor(color); if (JThrowable.pending !== null) return; if (JThrowable.pending === null) JThrowable.pending = jfin_N96472;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) return; }
    }
}

@global export class Values extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Values";
    }
    settings: JHashMap | null = null;
    active: string | null = null;
    client: AbeClientInformationInterface | null = null;

    jfields_Values(): void {
        this.settings = new JHashMap().jinit_JHashMap_0();
        this.active = "";
        this.client = null;
    }

    jinit_Values_0(): Values {
        super.jinit_JObject_0();
        this.jfields_Values();
        return this;
    }
        

        bind(client: AbeClientInformationInterface | null): void {
            if (JThrowable.pending !== null) return;
            this.client = client;
        }
        

        clear(): void {
            if (JThrowable.pending !== null) return;
            this.settings!.clear(); if (JThrowable.pending !== null) return;
            this.active = "";
        }
        

        register(state: GDInstructionState | null, dialog: GDSettingsDialog | null, item: Item | null): Item | null {
            if (JThrowable.pending !== null) return null;
            this.active = dialog!.storage;
            let key: string | null = jstr(jstr(this.active) + jstr("/")) + jstr(item!.id);
            if (this.settings!.containsKey(key)) { if (JThrowable.pending !== null) return null;
                return this.settings!.get(key);
            } if (JThrowable.pending !== null) return null;
            if (dialog!.save && !JString.isEmpty0(this.active)) { if (JThrowable.pending !== null) return null;
                let record: JSONObject | null = state!.load(this.active, this.client, true); if (JThrowable.pending !== null) return null;
                if (record!.has(item!.id)) { if (JThrowable.pending !== null) return null;
                    let entry: Object | null = record!.get(item!.id); if (JThrowable.pending !== null) return null;
                    let number: Object | null = ((entry instanceof JSONObject) ? (changetype<JSONObject | null>(entry))!.get("value") : entry); if (JThrowable.pending !== null) return null;
                    item!.assign(JDouble.parseDouble(JObject.jtoString(number))); if (JThrowable.pending !== null) return null;
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            this.settings!.put(key, item); if (JThrowable.pending !== null) return null;
            return item;
        }
        

        write(state: GDInstructionState | null, dialog: GDSettingsDialog | null, item: Item | null): void {
            if (JThrowable.pending !== null) return;
            this.active = dialog!.storage;
            if (dialog!.save && !JString.isEmpty0(this.active)) { if (JThrowable.pending !== null) return;
                state!.storeValue(this.active, state!.load(this.active, this.client, false), item!.id, item!.value, this.client); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
        

        number(id: string | null): f64 {
            if (JThrowable.pending !== null) return 0.0;
            let key: string | null = jstr(jstr(this.active) + jstr("/")) + jstr(id);
            return (this.settings!.containsKey(key) ? jnp(this.settings!.get(key)).value : 0);
        }
        

        label(id: string | null): string | null {
            if (JThrowable.pending !== null) return null;
            let key: string | null = jstr(jstr(this.active) + jstr("/")) + jstr(id);
            return (this.settings!.containsKey(key) ? jnp(this.settings!.get(key)).label() : "");
        }
}

export class Item extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Item";
    }
    kind: i32 = 0;
    id: string | null = null;
    low: f64 = 0.0;
    high: f64 = 0.0;
    step: f64 = 0.0;
    initial: f64 = 0.0;
    choices: StaticArray<string | null> | null = null;
    suffix: string | null = null;
    value: f64 = 0.0;

    jfields_Item(): void {
        
        
        
        
        
        
        
        
        this.value = 0.0;
    }
        

        jinit_Item_8(kind: i32, id: string | null, low: f64, high: f64, step: f64, initial: f64, choices: StaticArray<string | null> | null, suffix: string | null): Item {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Item();
            this.kind = kind;
            this.id = id;
            this.low = low;
            { const jt = JMath.max(low, high); if (JThrowable.pending !== null) return this; this.high = jt; }; if (JThrowable.pending !== null) return this;
            this.step = (step > 0.0 ? step : 1);
            this.initial = initial;
            this.choices = choices;
            this.suffix = suffix;
            this.assign(initial); if (JThrowable.pending !== null) return this;
            return this;
        }
        

        assign(requested: f64): void {
            if (JThrowable.pending !== null) return;
            let snapped: f64 = this.low + JMath.round((requested - this.low) / this.step) * this.step; if (JThrowable.pending !== null) return;
            { const jt = JMath.max(this.low, JMath.min(this.high, JMath.round(snapped * 1000000.0) / 1000000.0)); if (JThrowable.pending !== null) return; this.value = jt; }; if (JThrowable.pending !== null) return;
        }
        

        label(): string | null {
            if (JThrowable.pending !== null) return null;
            if (this.kind == GDSettingsDialog.TOGGLE) {
                return (this.value >= 0.5 ? "On" : "Off");
            }
            if (this.kind == GDSettingsDialog.CHOICE && this.choices!.length > 0) {
                return JString.trim0(jsnp(JArrays.get(this.choices, JMath.toInt(this.value))));
            } if (JThrowable.pending !== null) return null;
            return jstr(((this.value == (<f64>(JMath.toLong(this.value))) ? JLong.toString1(JMath.toLong(this.value)) : JDouble.toString1(this.value)))) + jstr(this.suffix);
        }
}

@global export class Row extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Row";
    }
    item: Item | null = null;
    caption: string | null = null;
    category: string | null = null;
    description: string | null = null;

    jfields_Row(): void {
        
        
        
        this.description = "";
    }
        

        jinit_Row_3(item: Item | null, caption: string | null, category: string | null): Row {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Row();
            this.item = item;
            this.caption = caption;
            this.category = category;
            return this;
        }
}

