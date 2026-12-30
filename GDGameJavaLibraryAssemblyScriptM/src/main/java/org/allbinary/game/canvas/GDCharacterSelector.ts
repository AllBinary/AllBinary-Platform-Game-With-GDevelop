// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import javax.microedition.lcdui.Font
// import javax.microedition.lcdui.Graphics
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDWorldImage

// CharacterSelector carousel. The selected item is distinct from the currently focused card. 
@global export class GDCharacterSelector extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDCharacterSelector";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDCharacterSelector.jclinitDone) return;
        const jsaved = JThrowable.take(); GDCharacterSelector.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDCharacterSelector.jclinitDone = true;
        GDCharacterSelector.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDCharacterSelector | null = null;
    static get EMPTY(): GDCharacterSelector | null {
        GDCharacterSelector.jclinit();
        return GDCharacterSelector.jv_EMPTY;
    }
    static set EMPTY(value: GDCharacterSelector | null) {
        GDCharacterSelector.jclinit();
        GDCharacterSelector.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDCharacterSelector.jv_EMPTY = new GDCharacterSelector().jinit_GDCharacterSelector_3(new StaticArray<string | null>(0), new StaticArray<i32>(0), new StaticArray<StaticArray<string | null> | null>(0));
    }
    cards: JArrayList | null = null;
    labels: StaticArray<string | null> | null = null;
    bounds: StaticArray<i32> | null = null;
    animations: StaticArray<StaticArray<string | null> | null> | null = null;
    focused_f: i32 = 0;
    selected_f: string | null = null;
    lockedChoice_f: string | null = null;
    selectedFrame: i64 = 0;
    lockedFrame: i64 = 0;
    inputFrame: i64 = 0;

    jfields_GDCharacterSelector(): void {
    this.cards = new JArrayList().jinit_JArrayList_0();
    
    
    
    this.focused_f = 0;
    this.selected_f = "";
    this.lockedChoice_f = "";
    this.selectedFrame = (<i64>(-1));
    this.lockedFrame = (<i64>(-1));
    this.inputFrame = (<i64>(-1));
    }
    

    jinit_GDCharacterSelector_3(labels: StaticArray<string | null> | null, bounds: StaticArray<i32> | null, animations: StaticArray<StaticArray<string | null> | null> | null): GDCharacterSelector {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDCharacterSelector();
        this.labels = labels;
        this.bounds = bounds;
        this.animations = animations;
        return this;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.cards!.clear(); if (JThrowable.pending !== null) return;
        this.focused_f = 0;
        this.selected_f = "";
        this.lockedChoice_f = "";
        this.selectedFrame = (<i64>(-1));
        this.lockedFrame = (<i64>(-1));
        this.inputFrame = (<i64>(-1));
    }
    

    find(id: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        for (let index: i32 = 0; (index < this.cards!.size()) && JThrowable.pending === null; index++) {
            if (JString.equals1(id, changetype<Card>(this.cards!.get(index)).id)) { if (JThrowable.pending !== null) return 0;
                return index;
            } if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        return -1;
    }
    

    add(state: GDInstructionState | null, card: Card | null): void {
        if (JThrowable.pending !== null) return;
        const jiterable_1 = this.animations;
        for (let jindex_1: i32 = 0; jindex_1 < jiterable_1!.length; jindex_1++) {
            let frames: StaticArray<string | null> | null = jiterable_1![jindex_1];
            if (frames!.length > 1 && JString.equals1(jsnp(JArrays.get(frames, 0)), card!.animation)) { if (JThrowable.pending !== null) return;
                card!.images = new StaticArray<GDWorldImage | null>(frames!.length - 1);
                for (let i: i32 = 1; i < frames!.length; i++) {
                    JArrays.put(card!.images, i - 1, JArrays.get(state!.worldImage(JArrays.get(frames, i)), 0)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let index: i32 = this.find(card!.id); if (JThrowable.pending !== null) return;
        if (index < 0) {
            this.cards!.add1(card); if (JThrowable.pending !== null) return;
        } else {
            this.cards!.set2(index, card); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    confirm(card: Card | null, frame: i64): void {
        if (JThrowable.pending !== null) return;
        if (card!.locked) {
            this.lockedChoice_f = card!.id;
            this.lockedFrame = frame;
        } else {
            this.selected_f = card!.id;
            this.selectedFrame = frame;
        }
    }
    

    input(state: GDInstructionState | null, layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        let frame: i64 = state!.frameIndex(); if (JThrowable.pending !== null) return;
        if (this.inputFrame == frame || this.cards!.isEmpty() || !layer!.isVisible()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.inputFrame = frame;
        let hit: i32 = state!.titleHit(layer, this.bounds); if (JThrowable.pending !== null) return;
        if (hit == 0 || state!.justPressed("Left") || state!.justPressed("a")) { if (JThrowable.pending !== null) return;
            { const jt = jirem(<i32>((this.focused_f + this.cards!.size() - 1)), <i32>(this.cards!.size())); if (JThrowable.pending !== null) return; this.focused_f = jt; }; if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if (hit == 1 || state!.justPressed("Right") || state!.justPressed("d")) { if (JThrowable.pending !== null) return;
            { const jt = jirem(<i32>((this.focused_f + 1)), <i32>(this.cards!.size())); if (JThrowable.pending !== null) return; this.focused_f = jt; }; if (JThrowable.pending !== null) return;
        } } if (JThrowable.pending !== null) return;
        if (hit == 2 || state!.justPressed("Return") || state!.justPressed("Space") || state!.justPressed("NumpadReturn")) { if (JThrowable.pending !== null) return;
            this.confirm(this.cards!.get(this.focused_f), frame); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    process(data: GDInstruction | null, layer: GDGameLayer | null, operation: string | null): bool {
        if (JThrowable.pending !== null) return false;
        let frame: i64 = data!.state!.frameIndex(); if (JThrowable.pending !== null) return false;
        if (JString.equals1("WasItemSelected", operation) || JString.equals1("WasLockedItemChosen", operation)) { if (JThrowable.pending !== null) return false;
            this.input(data!.state, layer); if (JThrowable.pending !== null) return false;
            return (JString.equals1("WasItemSelected", operation) ? this.selectedFrame == frame : this.lockedFrame == frame);
        } if (JThrowable.pending !== null) return false;
        let id: string | null = data!.text(data!.p(1)); if (JThrowable.pending !== null) return false;
        if (JString.equals1("AddItem", operation)) { if (JThrowable.pending !== null) return false;
            this.add(data!.state, new Card().jinit_Card_4(id, data!.text(data!.p(2)), data!.text(data!.p(3)), data!.text(data!.p(4)))); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        let index: i32 = this.find(id); if (JThrowable.pending !== null) return false;
        if (index < 0) {
            return false;
        }
        let card: Card | null = changetype<Card | null>(this.cards!.get(index)); if (JThrowable.pending !== null) return false;
        switch (operation) {
            case "SetItemStats":
                for (let i: i32 = 0; i < card!.stats!.length; i++) {
                    JArrays.put(card!.stats, i, JMath.max(0, JMath.min(100, (<i32>(JMath.round(data!.n(i + 2))))))); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                break;
            case "LockItem":
                { const jo = card; const jt = JString.equalsIgnoreCase1("yes", data!.p(2)) || JString.equalsIgnoreCase1("true", data!.p(2)); if (JThrowable.pending !== null) return false; jo!.locked = jt; }; if (JThrowable.pending !== null) return false;
                { const jo = card; const jt = JMath.toInt(data!.n(3)); if (JThrowable.pending !== null) return false; jo!.price = jt; }; if (JThrowable.pending !== null) return false;
                break;
            case "SelectItem":
                this.selected_f = id;
                this.focused_f = index;
                break;
            case "FocusItem":
                this.focused_f = index;
                break;
            case "ChooseItem":
                this.confirm(card, frame); if (JThrowable.pending !== null) return false;
                break;
            case "IsItemLocked":
                return card!.locked;
            default:
                return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    selected(): string | null {
        return this.selected_f;
    }
    

    lockedChoice(): string | null {
        return this.lockedChoice_f;
    }
    

    focused(): string | null {
        if (JThrowable.pending !== null) return null;
        return (this.cards!.isEmpty() ? "" : changetype<Card>(this.cards!.get(this.focused_f)).id);
    }
    

    static button(g: Graphics | null, bounds: StaticArray<i32> | null, index: i32, x: i32, y: i32, label: string | null): void {
        if (JThrowable.pending !== null) return;
        let start: i32 = 2 + index * 4;
        let left: i32 = x + JArrays.get(bounds, start); if (JThrowable.pending !== null) return;
        let top: i32 = y + JArrays.get(bounds, start + 1); if (JThrowable.pending !== null) return;
        let width: i32 = JArrays.get(bounds, start + 2); if (JThrowable.pending !== null) return;
        let height: i32 = JArrays.get(bounds, start + 3); if (JThrowable.pending !== null) return;
        GDSettingsDialog.box(g, left, top, width, height, 0x3967a0); if (JThrowable.pending !== null) return;
        GDSettingsDialog.center(g, label, left + width / 2, top + height / 2); if (JThrowable.pending !== null) return;
    }
    

    paint(g: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.cards!.isEmpty()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let original: Font | null = g!.getFont(); if (JThrowable.pending !== null) return;
        let color: i32 = g!.getColor(); if (JThrowable.pending !== null) return;
        { do {
            let center: i32 = x + JArrays.get(this.bounds, 0) / 2; if (JThrowable.pending !== null) break;
            GDSettingsDialog.box(g, x, y, JArrays.get(this.bounds, 0), JArrays.get(this.bounds, 1), 0x14263e); if (JThrowable.pending !== null) break;
            g!.setFont(Font.getFont_3(Font.FACE_SYSTEM, Font.STYLE_BOLD, 32)); if (JThrowable.pending !== null) break;
            GDSettingsDialog.center(g, JArrays.get(this.labels, 0), center, y + 66); if (JThrowable.pending !== null) break;
            for (let delta: i32 = -1; delta <= 1; delta++) {
                if (JMath.abs(delta) >= this.cards!.size()) { if (JThrowable.pending !== null) break;
                    continue;
                } if (JThrowable.pending !== null) break;
                let card: Card | null = changetype<Card | null>(this.cards!.get(JMath.floorMod(this.focused_f + delta, this.cards!.size()))); if (JThrowable.pending !== null) break;
                let mid: i32 = center + delta * 258;
                let top: i32 = y + 128 + 28 * JMath.abs(delta); if (JThrowable.pending !== null) break;
                let width: i32 = (delta == 0 ? 268 : 190);
                let height: i32 = (delta == 0 ? 362 : 304);
                GDSettingsDialog.box(g, mid - width / 2 - 3, top - 3, width + 6, height + 6, (delta == 0 ? 0xe9c064 : 0x344869)); if (JThrowable.pending !== null) break;
                GDSettingsDialog.box(g, mid - width / 2, top, width, height, 0x223957); if (JThrowable.pending !== null) break;
                if (card!.images!.length > 0) {
                    let image: GDWorldImage | null = JArrays.get(card!.images, (<i32>((jlrem(<i64>((JSystem.currentTimeMillis() / (<i64>120))), <i64>((<i64>(card!.images!.length)))))))); if (JThrowable.pending !== null) break;
                    let size: i32 = (delta == 0 ? 128 : 92);
                    let imageWidth: i32 = jnp(image!.getSource()).getWidth(); if (JThrowable.pending !== null) break;
                    let imageHeight: i32 = jnp(image!.getSource()).getHeight(); if (JThrowable.pending !== null) break;
                    let largest: i32 = JMath.max(1, JMath.max(imageWidth, imageHeight)); if (JThrowable.pending !== null) break;
                    let w: i32 = jidiv(<i32>(imageWidth * size), <i32>(largest)); if (JThrowable.pending !== null) break;
                    let h: i32 = jidiv(<i32>(imageHeight * size), <i32>(largest)); if (JThrowable.pending !== null) break;
                    image!.draw_6(g, mid - w / 2, top + 20 + (size - h) / 2, 0, w, h); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                g!.setFont(Font.getFont_3(Font.FACE_SYSTEM, Font.STYLE_BOLD, 21)); if (JThrowable.pending !== null) break;
                GDSettingsDialog.center(g, card!.name, mid, top + height - 176); if (JThrowable.pending !== null) break;
                g!.setFont(Font.getFont_3(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 15)); if (JThrowable.pending !== null) break;
                GDSettingsDialog.center(g, card!.description, mid, top + height - 148); if (JThrowable.pending !== null) break;
                for (let i: i32 = 0; i < card!.stats!.length; i++) {
                    let row: i32 = top + height - 112 + 27 * i;
                    let start: i32 = mid - width / 2 + 82; if (JThrowable.pending !== null) break;
                    GDSettingsDialog.center(g, JArrays.get(this.labels, i + 1), mid - width / 2 + 44, row); if (JThrowable.pending !== null) break;
                    GDSettingsDialog.box(g, start, row - 5, width - 100, 10, 0x14263e); if (JThrowable.pending !== null) break;
                    GDSettingsDialog.box(g, start, row - 5, (width - 100) * JArrays.get(card!.stats, i) / 100, 10, 0x50d6bc); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                if (card!.locked || JString.equals1(this.selected_f, card!.id)) { if (JThrowable.pending !== null) break;
                    GDSettingsDialog.center(g, (card!.locked ? jstr(jstr(JArrays.get(this.labels, 6)) + jstr(" ")) + jstr(card!.price) : JArrays.get(this.labels, 5)), mid, top + height - 24); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            g!.setFont(Font.getFont_3(Font.FACE_SYSTEM, Font.STYLE_BOLD, 23)); if (JThrowable.pending !== null) break;
            GDCharacterSelector.button(g, this.bounds, 0, x, y, "<"); if (JThrowable.pending !== null) break;
            GDCharacterSelector.button(g, this.bounds, 1, x, y, ">"); if (JThrowable.pending !== null) break;
            GDCharacterSelector.button(g, this.bounds, 2, x, y, (changetype<Card>(this.cards!.get(this.focused_f)).locked ? JArrays.get(this.labels, 6) : JArrays.get(this.labels, 4))); if (JThrowable.pending !== null) break;
        } while (false);
        { const jfin_N90044 = JThrowable.take();
            g!.setFont(original); if (JThrowable.pending !== null) return;
            g!.setColor(color); if (JThrowable.pending !== null) return; if (JThrowable.pending === null) JThrowable.pending = jfin_N90044;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) return; }
    }
}

export class Card extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Card";
    }
    id: string | null = null;
    name: string | null = null;
    description: string | null = null;
    animation: string | null = null;
    stats: StaticArray<i32> | null = null;
    images: StaticArray<GDWorldImage | null> | null = null;
    locked: bool = false;
    price: i32 = 0;

    jfields_Card(): void {
        
        
        
        
        this.stats = new StaticArray<i32>(3);
        this.images = new StaticArray<GDWorldImage | null>(0);
        this.locked = false;
        this.price = 0;
    }
        

        jinit_Card_4(id: string | null, name: string | null, description: string | null, animation: string | null): Card {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Card();
            this.id = id;
            this.name = name;
            this.description = description;
            this.animation = animation;
            return this;
        }
}

