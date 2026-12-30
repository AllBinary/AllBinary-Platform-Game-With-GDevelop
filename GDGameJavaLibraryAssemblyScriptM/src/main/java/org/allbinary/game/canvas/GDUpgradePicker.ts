// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import javax.microedition.lcdui.Font
// import javax.microedition.lcdui.Graphics
// import org.allbinary.game.layer.GDGameLayer

// Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
@global export class GDUpgradePicker extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDUpgradePicker";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDUpgradePicker.jclinitDone) return;
        const jsaved = JThrowable.take(); GDUpgradePicker.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDUpgradePicker.jclinitDone = true;
        GDUpgradePicker.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDUpgradePicker | null = null;
    static get EMPTY(): GDUpgradePicker | null {
        GDUpgradePicker.jclinit();
        return GDUpgradePicker.jv_EMPTY;
    }
    static set EMPTY(value: GDUpgradePicker | null) {
        GDUpgradePicker.jclinit();
        GDUpgradePicker.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDUpgradePicker.jv_EMPTY = new GDUpgradePicker().jinit_GDUpgradePicker_8("", "", "", 0, 0, false, false, false);
    }
    cards: JArrayList | null = null;
    originalTitle: string | null = null;
    originalSubtitle: string | null = null;
    originalRerollText: string | null = null;
    originalCount: i32 = 0;
    spacing: i32 = 0;
    pause: bool = false;
    darken: bool = false;
    escape: bool = false;
    lastFrame: i64 = 0;
    pickedFrame: i64 = 0;
    rerollFrame: i64 = 0;
    picked_f: string | null = null;
    focused: i32 = 0;
    bounds: StaticArray<i32> | null = null;
    opened: bool = false;
    previousScale: f64 = 0.0;
    title: string | null = null;
    subtitle: string | null = null;
    rerollText: string | null = null;
    rerolls: i32 = 0;

    jfields_GDUpgradePicker(): void {
    this.cards = new JArrayList().jinit_JArrayList_0();
    
    
    
    
    
    
    
    
    this.lastFrame = (<i64>(-1));
    this.pickedFrame = (<i64>(-1));
    this.rerollFrame = (<i64>(-1));
    this.picked_f = "";
    this.focused = 0;
    this.bounds = new StaticArray<i32>(0);
    this.opened = false;
    this.previousScale = 1.0;
    
    this.subtitle = null;
    this.rerollText = null;
    this.rerolls = 0;
    }
    

    jinit_GDUpgradePicker_8(title: string | null, subtitle: string | null, rerollText: string | null, rerolls: i32, spacing: i32, pause: bool, darken: bool, escape: bool): GDUpgradePicker {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDUpgradePicker();
        this.originalTitle = title;
        this.originalSubtitle = subtitle;
        this.originalRerollText = rerollText;
        { const jt = JMath.max(0, rerolls); if (JThrowable.pending !== null) return this; this.originalCount = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = JMath.max(0, spacing); if (JThrowable.pending !== null) return this; this.spacing = jt; }; if (JThrowable.pending !== null) return this;
        this.pause = pause;
        this.darken = darken;
        this.escape = escape;
        this.reset(); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.clear(); if (JThrowable.pending !== null) return;
        this.title = this.originalTitle;
        this.subtitle = this.originalSubtitle;
        this.rerollText = this.originalRerollText;
        this.rerolls = this.originalCount;
        this.opened = false;
        this.lastFrame = (<i64>(-1));
        this.pickedFrame = (<i64>(-1));
        this.rerollFrame = (<i64>(-1));
        this.picked_f = "";
    }
    

    clear(): void {
        if (JThrowable.pending !== null) return;
        this.cards!.clear(); if (JThrowable.pending !== null) return;
        this.focused = 0;
        this.bounds = new StaticArray<i32>(0);
    }
    

    add(id: string | null, title: string | null, description: string | null, icon: string | null, rarity: string | null, badge: string | null, stat: string | null): void {
        if (JThrowable.pending !== null) return;
        this.cards!.add1(new Card().jinit_Card_7(id, title, description, icon, rarity, badge, stat)); if (JThrowable.pending !== null) return;
    }
    

    count(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.cards!.size();
    }
    

    isOpen(): bool {
        return this.opened;
    }
    

    rerolled(frame: i64): bool {
        return this.rerollFrame == frame;
    }
    

    wasPicked(frame: i64): bool {
        return this.pickedFrame == frame;
    }
    

    picked(frame: i64, id: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.wasPicked(frame) && JString.equals1(this.picked_f, id);
    }
    

    open(state: GDInstructionState | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.opened && this.pause) {
            this.previousScale = state!.timeScale;
            state!.timeScale = 0.0;
        }
        this.opened = true;
        { const jt = state!.frameIndex(); if (JThrowable.pending !== null) return; this.lastFrame = jt; }; if (JThrowable.pending !== null) return;
        this.focused = 0;
    }
    

    close(state: GDInstructionState | null): void {
        if (JThrowable.pending !== null) return;
        if (this.opened && this.pause) {
            state!.timeScale = this.previousScale;
        }
        this.opened = false;
    }
    

    layout(width: i32, height: i32): void {
        if (JThrowable.pending !== null) return;
        let count: i32 = this.cards!.size(); if (JThrowable.pending !== null) return;
        let length: i32 = 2 + 4 * (count + 1);
        if (this.bounds!.length == length && JArrays.get(this.bounds, 0) == width && JArrays.get(this.bounds, 1) == height) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.bounds = new StaticArray<i32>(length);
        JArrays.put(this.bounds, 0, width); if (JThrowable.pending !== null) return;
        JArrays.put(this.bounds, 1, height); if (JThrowable.pending !== null) return;
        let gap: i32 = JMath.min(this.spacing, jidiv(<i32>(width), <i32>((3 * (count + 1))))); if (JThrowable.pending !== null) return;
        let cardWidth: i32 = (width - (count + 1) * gap) / JMath.max(1, count); if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < count; i++) {
            let start: i32 = 2 + 4 * i;
            JArrays.put(this.bounds, start, gap + i * (cardWidth + gap)); if (JThrowable.pending !== null) return;
            JArrays.put(this.bounds, start + 1, height / 5); if (JThrowable.pending !== null) return;
            JArrays.put(this.bounds, start + 2, cardWidth); if (JThrowable.pending !== null) return;
            JArrays.put(this.bounds, start + 3, height * 3 / 5); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        JArrays.put(this.bounds, length - 4, width / 3); if (JThrowable.pending !== null) return;
        JArrays.put(this.bounds, length - 3, height * 5 / 6); if (JThrowable.pending !== null) return;
        JArrays.put(this.bounds, length - 2, width / 3); if (JThrowable.pending !== null) return;
        JArrays.put(this.bounds, length - 1, height / 8); if (JThrowable.pending !== null) return;
    }
    

    input(state: GDInstructionState | null, layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        let frame: i64 = state!.frameIndex(); if (JThrowable.pending !== null) return;
        if (!this.opened || this.lastFrame == frame || this.cards!.isEmpty() || !layer!.isVisible()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.lastFrame = frame;
        this.layout(layer!.gdObject!.width, layer!.gdObject!.height); if (JThrowable.pending !== null) return;
        let hit: i32 = state!.titleHit(layer, this.bounds); if (JThrowable.pending !== null) return;
        let count: i32 = this.cards!.size(); if (JThrowable.pending !== null) return;
        if (this.escape && state!.justPressed("Escape")) { if (JThrowable.pending !== null) return;
            this.close(state); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let selection: i32 = hit;
        if (selection < 0) {
            for (let i: i32 = 0; (i < JMath.min(4, count)) && JThrowable.pending === null; i++) {
                if (state!.justPressed(jstr("Num") + jstr((i + 1)))) { if (JThrowable.pending !== null) return;
                    selection = i;
                    break;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.rerolls > 0 && (hit == count || (selection < 0 && state!.justPressed("r")))) { if (JThrowable.pending !== null) return;
            this.rerolls--;
            this.rerollFrame = frame;
            return;
        } if (JThrowable.pending !== null) return;
        if (selection < 0) {
            if (state!.justPressed("Right") || state!.justPressed("d")) { if (JThrowable.pending !== null) return;
                { const jt = jirem(<i32>((this.focused + 1)), <i32>(count)); if (JThrowable.pending !== null) return; this.focused = jt; }; if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (state!.justPressed("Left") || state!.justPressed("a")) { if (JThrowable.pending !== null) return;
                { const jt = jirem(<i32>((this.focused + count - 1)), <i32>(count)); if (JThrowable.pending !== null) return; this.focused = jt; }; if (JThrowable.pending !== null) return;
            } } if (JThrowable.pending !== null) return;
            if (state!.justPressed("Space") || state!.justPressed("Return")) { if (JThrowable.pending !== null) return;
                selection = this.focused;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (selection >= 0 && selection < count) {
            { const jt = jnp(this.cards!.get(selection)).id; if (JThrowable.pending !== null) return; this.picked_f = jt; }; if (JThrowable.pending !== null) return;
            this.pickedFrame = frame;
            this.close(state); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    static description(graphics: Graphics | null, text: string | null, center: i32, y: i32, width: i32): void {
        if (JThrowable.pending !== null) return;
        let font: Font | null = graphics!.getFont(); if (JThrowable.pending !== null) return;
        let start: i32 = 0;
        for (let row: i32 = 0; (row < 3 && start < JString.length0(text)) && JThrowable.pending === null; row++) {
            let end: i32 = JString.length0(text); if (JThrowable.pending !== null) return;
            while ((end > start + 1 && font!.stringWidth(JString.substring2(text, start, end)) > width) && JThrowable.pending === null) {
                end--;
            } if (JThrowable.pending !== null) return;
            if (end < JString.length0(text)) { if (JThrowable.pending !== null) return;
                let space: i32 = JString.lastIndexOf2(text, (<u16>0x20), end); if (JThrowable.pending !== null) return;
                if (space > start) {
                    end = space;
                }
            } if (JThrowable.pending !== null) return;
            GDSettingsDialog.center(graphics, JString.substring2(text, start, end), center, y + row * font!.getHeight()); if (JThrowable.pending !== null) return;
            start = end;
            while ((start < JString.length0(text) && JString.charAt1(text, start) == (<u16>0x20)) && JThrowable.pending === null) {
                start++;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32, width: i32, height: i32): void {
        if (JThrowable.pending !== null) return;
        if (!this.opened || width <= 0 || height <= 0) {
            return;
        }
        this.layout(width, height); if (JThrowable.pending !== null) return;
        let font: Font | null = graphics!.getFont(); if (JThrowable.pending !== null) return;
        let color: i32 = graphics!.getColor(); if (JThrowable.pending !== null) return;
        { do {
            if (this.darken) {
                GDSettingsDialog.box(graphics, x, y, width, height, 0x141a30); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            graphics!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, JMath.max(12, height / 16))); if (JThrowable.pending !== null) break;
            GDSettingsDialog.center(graphics, this.title, x + width / 2, y + height / 15); if (JThrowable.pending !== null) break;
            let regular: Font | null = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, JMath.max(10, height / 30)); if (JThrowable.pending !== null) break;
            graphics!.setFont(regular); if (JThrowable.pending !== null) break;
            GDSettingsDialog.center(graphics, this.subtitle, x + width / 2, y + height / 7); if (JThrowable.pending !== null) break;
            for (let i: i32 = 0; (i < this.cards!.size()) && JThrowable.pending === null; i++) {
                let card: Card | null = changetype<Card | null>(this.cards!.get(i)); if (JThrowable.pending !== null) break;
                let offset: i32 = 2 + 4 * i;
                let left: i32 = x + JArrays.get(this.bounds, offset); if (JThrowable.pending !== null) break;
                let top: i32 = y + JArrays.get(this.bounds, offset + 1); if (JThrowable.pending !== null) break;
                let w: i32 = JArrays.get(this.bounds, offset + 2); if (JThrowable.pending !== null) break;
                let h: i32 = JArrays.get(this.bounds, offset + 3); if (JThrowable.pending !== null) break;
                let center: i32 = left + w / 2; if (JThrowable.pending !== null) break;
                GDSettingsDialog.box(graphics, left, top, w, h, (i == this.focused ? 0xffffff : card!.color())); if (JThrowable.pending !== null) break;
                GDSettingsDialog.box(graphics, left + 4, top + 4, w - 8, h - 8, (i == this.focused ? 0x394575 : 0x283253)); if (JThrowable.pending !== null) break;
                GDSettingsDialog.text(graphics, jstr(jstr((i + 1)) + jstr("  ")) + jstr(card!.rarity), left + 14, top + h / 10, card!.color()); if (JThrowable.pending !== null) break;
                GDSettingsDialog.center(graphics, card!.badge, center, top + h / 4); if (JThrowable.pending !== null) break;
                graphics!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, JMath.max(11, JMath.min(w / 10, h / 13)))); if (JThrowable.pending !== null) break;
                GDSettingsDialog.center(graphics, card!.title, center, top + h * 2 / 5); if (JThrowable.pending !== null) break;
                graphics!.setFont(regular); if (JThrowable.pending !== null) break;
                GDUpgradePicker.description(graphics, card!.description, center, top + h * 11 / 20, w - 26); if (JThrowable.pending !== null) break;
                GDSettingsDialog.center(graphics, card!.stat, center, top + h * 7 / 8); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            let button: i32 = this.bounds!.length - 4;
            GDSettingsDialog.box(graphics, x + JArrays.get(this.bounds, button), y + JArrays.get(this.bounds, button + 1), JArrays.get(this.bounds, button + 2), JArrays.get(this.bounds, button + 3), (this.rerolls > 0 ? 0x395d90 : 0x3e4353)); if (JThrowable.pending !== null) break;
            GDSettingsDialog.center(graphics, jstr(jstr(jstr(this.rerollText) + jstr(" (")) + jstr(this.rerolls)) + jstr(")"), x + width / 2, y + JArrays.get(this.bounds, button + 1) + JArrays.get(this.bounds, button + 3) / 2); if (JThrowable.pending !== null) break;
        } while (false);
        { const jfin_N87859 = JThrowable.take();
            graphics!.setFont(font); if (JThrowable.pending !== null) return;
            graphics!.setColor(color); if (JThrowable.pending !== null) return; if (JThrowable.pending === null) JThrowable.pending = jfin_N87859;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) return; }
    }
}

@global export class Card extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Card";
    }
    id: string | null = null;
    title: string | null = null;
    description: string | null = null;
    icon: string | null = null;
    rarity: string | null = null;
    badge: string | null = null;
    stat: string | null = null;

    jfields_Card(): void {
        
        
        
        
        
        
        
    }
        

        jinit_Card_7(id: string | null, title: string | null, description: string | null, icon: string | null, rarity: string | null, badge: string | null, stat: string | null): Card {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Card();
            this.id = id;
            this.title = title;
            this.description = description;
            this.icon = icon;
            this.rarity = rarity;
            this.badge = badge;
            this.stat = stat;
            return this;
        }
        

        color(): i32 {
            if (JThrowable.pending !== null) return 0;
            if (JString.equalsIgnoreCase1("Legendary", this.rarity)) { if (JThrowable.pending !== null) return 0;
                return 0xffbd42;
            } if (JThrowable.pending !== null) return 0;
            if (JString.equalsIgnoreCase1("Epic", this.rarity)) { if (JThrowable.pending !== null) return 0;
                return 0xc48aff;
            } if (JThrowable.pending !== null) return 0;
            if (JString.equalsIgnoreCase1("Rare", this.rarity)) { if (JThrowable.pending !== null) return 0;
                return 0x61c9ff;
            } if (JThrowable.pending !== null) return 0;
            return 0x7be3b2;
        }
}

