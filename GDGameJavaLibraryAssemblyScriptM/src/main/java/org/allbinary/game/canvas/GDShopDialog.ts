// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import java.util.HashMap
// import javax.microedition.lcdui.Font
// import javax.microedition.lcdui.Graphics
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDWorldImage
// import org.json.me.JSONObject

// An in-memory inventory and dialog for game tokens, with no payment or network API. 
@global export class GDShopDialog extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDShopDialog";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDShopDialog.jclinitDone) return;
        const jsaved = JThrowable.take(); GDShopDialog.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDShopDialog.jclinitDone = true;
        GDShopDialog.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDShopDialog | null = null;
    static get EMPTY(): GDShopDialog | null {
        GDShopDialog.jclinit();
        return GDShopDialog.jv_EMPTY;
    }
    static set EMPTY(value: GDShopDialog | null) {
        GDShopDialog.jclinit();
        GDShopDialog.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDShopDialog.jv_EMPTY = new GDShopDialog().jinit_GDShopDialog_4("", false, false, new StaticArray<i32>(0));
    }
    items: JArrayList | null = null;
    groups: JArrayList | null = null;
    byId: JHashMap | null = null;
    equipped_f: JHashMap | null = null;
    balances: JHashMap | null = null;
    icons: JHashMap | null = null;
    bounds: StaticArray<i32> | null = null;
    title: string | null = null;
    counter: bool = false;
    autoEquip: bool = false;
    page: i32 = 0;
    offset: i32 = 0;
    amount_f: i32 = 0;
    last: i64 = 0;
    closed_f: i64 = 0;
    bought_f: string | null = null;
    failure_f: string | null = null;

    jfields_GDShopDialog(): void {
    this.items = new JArrayList().jinit_JArrayList_0();
    this.groups = new JArrayList().jinit_JArrayList_0();
    this.byId = new JHashMap().jinit_JHashMap_0();
    this.equipped_f = new JHashMap().jinit_JHashMap_0();
    this.balances = new JHashMap().jinit_JHashMap_0();
    this.icons = new JHashMap().jinit_JHashMap_0();
    
    
    
    
    this.page = 0;
    this.offset = 0;
    this.amount_f = 0;
    this.last = (<i64>(-1));
    this.closed_f = (<i64>(-1));
    this.bought_f = "";
    this.failure_f = "";
    }
    

    jinit_GDShopDialog_4(title: string | null, counter: bool, autoEquip: bool, bounds: StaticArray<i32> | null): GDShopDialog {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDShopDialog();
        this.title = title;
        this.counter = counter;
        this.autoEquip = autoEquip;
        this.bounds = bounds;
        return this;
    }
    

    icon(key: string | null, texture: StaticArray<GDWorldImage | null> | null): void {
        if (JThrowable.pending !== null) return;
        this.icons!.put(key, texture); if (JThrowable.pending !== null) return;
    }
    

    money_1(currency: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.balances!.getOrDefault(currency, 0);
    }
    

    amount_0(): i32 {
        return this.amount_f;
    }
    

    count(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.items!.size();
    }
    

    level(id: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return (this.byId!.containsKey(id) ? jnp(this.byId!.get(id)).level : 0);
    }
    

    image(id: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        return (this.byId!.containsKey(id) ? jnp(this.byId!.get(id)).icon : "");
    }
    

    equipped(group: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        return this.equipped_f!.getOrDefault(group, "");
    }
    

    failure(): string | null {
        return this.failure_f;
    }
    

    bought(): string | null {
        return this.bought_f;
    }
    

    closed(frame: i64): bool {
        return this.closed_f == frame;
    }
    

    known(id: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.byId!.containsKey(id);
    }
    

    item(id: string | null): Item | null {
        if (JThrowable.pending !== null) return null;
        return this.byId!.get(id);
    }
    

    money_2(currency: string | null, total: i32): void {
        if (JThrowable.pending !== null) return;
        this.balances!.put(currency, JMath.max(0, total)); if (JThrowable.pending !== null) return;
    }
    

    amount_1(total: i32): void {
        if (JThrowable.pending !== null) return;
        { const jt = JMath.max(0, total); if (JThrowable.pending !== null) return; this.amount_f = jt; }; if (JThrowable.pending !== null) return;
    }
    

    reset(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        this.items!.clear(); if (JThrowable.pending !== null) return;
        this.groups!.clear(); if (JThrowable.pending !== null) return;
        this.byId!.clear(); if (JThrowable.pending !== null) return;
        this.equipped_f!.clear(); if (JThrowable.pending !== null) return;
        this.balances!.clear(); if (JThrowable.pending !== null) return;
        this.amount_f = 0;
        this.closed_f = (<i64>(-1));
        this.last = (<i64>(-1));
        this.bought_f = "";
        this.failure_f = "";
        layer!.setVisible(this.counter); if (JThrowable.pending !== null) return;
    }
    

    add(id: string | null, title: string | null, description: string | null, price: i32, icon: string | null, category: string | null): void {
        if (JThrowable.pending !== null) return;
        if (JString.isEmpty0(id) || this.byId!.containsKey(id)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let item: Item | null = new Item().jinit_Item_6(id, title, description, price, icon, category); if (JThrowable.pending !== null) return;
        this.items!.add1(item); if (JThrowable.pending !== null) return;
        this.byId!.put(id, item); if (JThrowable.pending !== null) return;
        if (!this.groups!.contains(category)) { if (JThrowable.pending !== null) return;
            this.groups!.add1(category); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    equip(item: Item | null): void {
        if (JThrowable.pending !== null) return;
        if (item!.equip && item!.level > 0) {
            this.equipped_f!.put(item!.category, item!.id); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    save(): string | null {
        if (JThrowable.pending !== null) return null;
        let data: JSONObject | null = new JSONObject().jinit_JSONObject_0(); if (JThrowable.pending !== null) return null;
        const jiterable_1 = this.items;
        const jiterator_1 = jiterable_1!.iterator()!;
        while (jiterator_1.hasNext()) {
            let item: Item | null = changetype<Item | null>(jiterator_1.next());
            if (item!.level <= 0) {
                continue;
            }
            let state: JSONObject | null = new JSONObject().jinit_JSONObject_0(); if (JThrowable.pending !== null) return null;
            state!.put("level", item!.level); if (JThrowable.pending !== null) return null;
            state!.put("equipped", JString.equals1(item!.id, this.equipped(item!.category))); if (JThrowable.pending !== null) return null;
            data!.put(item!.id, state); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return JObject.jtoString(data);
    }
    

    load(saved: string | null): void {
        if (JThrowable.pending !== null) return;
        if (JString.isEmpty0(saved)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let data: JSONObject | null = new JSONObject().jinit_JSONObject_1(saved); if (JThrowable.pending !== null) return;
        const jiterable_2 = this.items;
        const jiterator_2 = jiterable_2!.iterator()!;
        while (jiterator_2.hasNext()) {
            let item: Item | null = changetype<Item | null>(jiterator_2.next());
            if (!data!.has(item!.id)) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            let fields: JSONObject | null = data!.getJSONObject(item!.id); if (JThrowable.pending !== null) return;
            { const jo = item; const jt = JMath.max(0, fields!.getInt("level")); if (JThrowable.pending !== null) return; jo!.level = jt; }; if (JThrowable.pending !== null) return;
            if (fields!.getBoolean("equipped")) { if (JThrowable.pending !== null) return;
                this.equip(item); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    open(layer: GDGameLayer | null, frame: i64): void {
        if (JThrowable.pending !== null) return;
        this.page = 0;
        this.offset = 0;
        this.bought_f = "";
        this.failure_f = "";
        this.last = frame;
        this.closed_f = (<i64>(-1));
        layer!.setVisible(true); if (JThrowable.pending !== null) return;
    }
    

    spendTokens(item: Item | null): void {
        if (JThrowable.pending !== null) return;
        if (item!.locked) {
            this.failure_f = "Locked";
            return;
        }
        if (item!.maxed()) { if (JThrowable.pending !== null) return;
            if (item!.equip) {
                this.equip(item); if (JThrowable.pending !== null) return;
            } else {
                this.failure_f = "MaxLevel";
            } if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let funds: i32 = this.money_1(item!.currency); if (JThrowable.pending !== null) return;
        let price: i32 = item!.price(); if (JThrowable.pending !== null) return;
        if (funds < price) {
            this.failure_f = "NotEnoughMoney";
            return;
        }
        this.money_2(item!.currency, funds - price); if (JThrowable.pending !== null) return;
        item!.level++;
        if (this.autoEquip) {
            this.equip(item); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.bought_f = item!.id;
    }
    

    current(item: Item | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.groups!.isEmpty() || JObject.jequals(this.groups!.get(this.page), item!.category);
    }
    

    columns(): i32 {
        if (JThrowable.pending !== null) return 0;
        return JMath.max(1, JArrays.get(this.bounds, 2));
    }
    

    rowHeight(): i32 {
        if (JThrowable.pending !== null) return 0;
        return (this.columns() > 1 ? JMath.min(JArrays.get(this.bounds, 8), (JArrays.get(this.bounds, 20) - JArrays.get(this.bounds, 3)) / 2) : JArrays.get(this.bounds, 8));
    }
    

    capacity(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.columns() * JMath.max(1, jidiv(<i32>((JArrays.get(this.bounds, 20) + JArrays.get(this.bounds, 3))), <i32>((this.rowHeight() + JArrays.get(this.bounds, 3)))));
    }
    

    left(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return JArrays.get(this.bounds, 5) + jirem(<i32>(index), <i32>(this.columns())) * (JArrays.get(this.bounds, 7) + JArrays.get(this.bounds, 4));
    }
    

    top(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return JArrays.get(this.bounds, 6) + jidiv(<i32>(index), <i32>(this.columns())) * (this.rowHeight() + JArrays.get(this.bounds, 3));
    }
    

    visibleCount(): i32 {
        if (JThrowable.pending !== null) return 0;
        let size: i32 = 0;
        const jiterable_3 = this.items;
        const jiterator_3 = jiterable_3!.iterator()!;
        while (jiterator_3.hasNext()) {
            let item: Item | null = changetype<Item | null>(jiterator_3.next());
            if (this.current(item)) { if (JThrowable.pending !== null) return 0;
                size++;
            } if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        return size;
    }
    

    input(state: GDInstructionState | null, layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (this.counter || this.last == state!.frameIndex()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        { const jt = state!.frameIndex(); if (JThrowable.pending !== null) return; this.last = jt; }; if (JThrowable.pending !== null) return;
        this.bought_f = "";
        this.failure_f = "";
        if (!layer!.isVisible()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let x: i32 = state!.dialogCoordinate(layer, true); if (JThrowable.pending !== null) return;
        let y: i32 = state!.dialogCoordinate(layer, false); if (JThrowable.pending !== null) return;
        if (state!.justPressed("Escape") || (x >= JArrays.get(this.bounds, 13) && x < +(JArrays.get(this.bounds, 13)) + (JArrays.get(this.bounds, 15)) && y >= JArrays.get(this.bounds, 14) && y < +(JArrays.get(this.bounds, 14)) + (JArrays.get(this.bounds, 16)))) { if (JThrowable.pending !== null) return;
            this.closed_f = this.last;
            layer!.setVisible(false); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (this.groups!.size() > 1 && x >= JArrays.get(this.bounds, 9) && y >= JArrays.get(this.bounds, 10) && y < +(JArrays.get(this.bounds, 10)) + (JArrays.get(this.bounds, 12))) { if (JThrowable.pending !== null) return;
            let tab: i32 = jidiv(<i32>((x - JArrays.get(this.bounds, 9))), <i32>((JArrays.get(this.bounds, 11) + JArrays.get(this.bounds, 4)))); if (JThrowable.pending !== null) return;
            if (tab < this.groups!.size()) { if (JThrowable.pending !== null) return;
                this.page = tab;
                this.offset = 0;
            } if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let size: i32 = this.visibleCount(); if (JThrowable.pending !== null) return;
        if (size > this.capacity()) { if (JThrowable.pending !== null) return;
            let edge: bool = x >= JArrays.get(this.bounds, 0) - 66 && x < +JArrays.get(this.bounds, 0) && y >= JArrays.get(this.bounds, 6); if (JThrowable.pending !== null) return;
            if (state!.justPressed("Up") || (edge && y < +(JArrays.get(this.bounds, 1)) / 2)) { if (JThrowable.pending !== null) return;
                { const jt = JMath.max(0, this.offset - this.columns()); if (JThrowable.pending !== null) return; this.offset = jt; }; if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            if (state!.justPressed("Down") || edge) { if (JThrowable.pending !== null) return;
                if (this.offset + this.capacity() < size) { if (JThrowable.pending !== null) return;
                    { const jl = this.offset; const jt = this.columns(); if (JThrowable.pending !== null) return; this.offset = jl + jt; }; if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (x < 0 || y < 0) {
            return;
        }
        let available: i32 = 0;
        const jiterable_4 = this.items;
        const jiterator_4 = jiterable_4!.iterator()!;
        while (jiterator_4.hasNext()) {
            let item: Item | null = changetype<Item | null>(jiterator_4.next());
            if (!this.current(item)) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            let index: i32 = available++ - this.offset;
            if (index < 0) {
                continue;
            }
            if (index >= this.capacity()) { if (JThrowable.pending !== null) return;
                break;
            } if (JThrowable.pending !== null) return;
            let left: i32 = this.left(index); if (JThrowable.pending !== null) return;
            let top: i32 = this.top(index); if (JThrowable.pending !== null) return;
            if (x >= left && x < left + (JArrays.get(this.bounds, 7)) && y >= top && y < top + this.rowHeight()) { if (JThrowable.pending !== null) return;
                this.spendTokens(item); if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    glyph(g: Graphics | null, key: string | null, x: i32, y: i32, size: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.icons!.containsKey(key)) { if (JThrowable.pending !== null) return;
            jnp(JArrays.get(changetype<StaticArray<GDWorldImage | null>>(this.icons!.get(key)), 0)).draw_6(g, x, y, 0, size, size); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paintRow(g: Graphics | null, item: Item | null, left: i32, top: i32): void {
        if (JThrowable.pending !== null) return;
        let w: i32 = JArrays.get(this.bounds, 7); if (JThrowable.pending !== null) return;
        let h: i32 = this.rowHeight(); if (JThrowable.pending !== null) return;
        GDSettingsDialog.box(g, left, top, w, h, (item!.locked ? 0x503b54 : 0x283f5e)); if (JThrowable.pending !== null) return;
        let state: string | null = (item!.locked ? item!.lockReason : (item!.maxed() ? ((JString.equals1(item!.id, this.equipped(item!.category)) ? "Equipped" : (item!.equip ? "Equip" : "Owned"))) : jstr(jstr(item!.price()) + jstr(" ")) + jstr(item!.currency))); if (JThrowable.pending !== null) return;
        if (this.columns() == 1) { if (JThrowable.pending !== null) return;
            this.glyph(g, item!.icon, left + 14, top + (h - 54) / 2, 54); if (JThrowable.pending !== null) return;
            GDSettingsDialog.text(g, jstr(item!.title) + jstr(((item!.max > 1 ? jstr(jstr(jstr("   ") + jstr(item!.level)) + jstr("/")) + jstr(item!.max) : ""))), left + 86, top + h / 3, 0xffffff); if (JThrowable.pending !== null) return;
            GDSettingsDialog.text(g, item!.description, left + 86, top + 2 * h / 3, 0x99c4ef); if (JThrowable.pending !== null) return;
            GDSettingsDialog.box(g, left + w - 177, top + 16, 158, h - 32, (item!.locked ? 0x7e4863 : 0x1b7260)); if (JThrowable.pending !== null) return;
            GDSettingsDialog.center(g, state, left + w - 98, top + h / 2); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            let center: i32 = left + w / 2; if (JThrowable.pending !== null) return;
            this.glyph(g, item!.icon, center - 40, top + 22, 80); if (JThrowable.pending !== null) return;
            GDSettingsDialog.center(g, item!.title, center, top + 122); if (JThrowable.pending !== null) return;
            GDSettingsDialog.box(g, left + 8, top + h - 63, w - 16, 50, 0x1b7260); if (JThrowable.pending !== null) return;
            GDSettingsDialog.center(g, state, center, top + h - 38); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    static paintNotice(g: Graphics | null, x: i32, y: i32, message: string | null): void {
        if (JThrowable.pending !== null) return;
        let font: Font | null = g!.getFont(); if (JThrowable.pending !== null) return;
        let color: i32 = g!.getColor(); if (JThrowable.pending !== null) return;
        { do {
            g!.setFont(Font.getFont_3(Font.FACE_SYSTEM, Font.STYLE_BOLD, 26)); if (JThrowable.pending !== null) break;
            let w: i32 = jnp<Font | null>(g!.getFont()).stringWidth(message) + 22; if (JThrowable.pending !== null) break;
            GDSettingsDialog.box(g, x - w / 2, y - 20, w, 40, 0x18354e); if (JThrowable.pending !== null) break;
            GDSettingsDialog.center(g, message, x, y); if (JThrowable.pending !== null) break;
        } while (false);
        { const jfin_N92141 = JThrowable.take();
            g!.setFont(font); if (JThrowable.pending !== null) return;
            g!.setColor(color); if (JThrowable.pending !== null) return; if (JThrowable.pending === null) JThrowable.pending = jfin_N92141;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) return; }
    }
    

    paint(g: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let original: Font | null = g!.getFont(); if (JThrowable.pending !== null) return;
        let color: i32 = g!.getColor(); if (JThrowable.pending !== null) return;
        let width: i32 = JArrays.get(this.bounds, 0); if (JThrowable.pending !== null) return;
        let height: i32 = JArrays.get(this.bounds, 1); if (JThrowable.pending !== null) return;
        { do {
            g!.setFont(Font.getFont_3(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22)); if (JThrowable.pending !== null) break;
            if (this.counter) {
                GDSettingsDialog.box(g, x + 5, y + 5, width - 10, height - 10, 0x162944); if (JThrowable.pending !== null) break;
                this.glyph(g, this.title, x + 13, y + 7, 32); if (JThrowable.pending !== null) break;
                GDSettingsDialog.text(g, JInteger.toString1(this.amount_f), x + 51, y + height / 2, 0xffffff); if (JThrowable.pending !== null) break;
                { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
            } if (JThrowable.pending !== null) break;
            GDSettingsDialog.box(g, x + 15, y + 15, width - 30, height - 30, 0x18263a); if (JThrowable.pending !== null) break;
            g!.setFont(Font.getFont_3(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30)); if (JThrowable.pending !== null) break;
            GDSettingsDialog.text(g, this.title, x + JArrays.get(this.bounds, 5), y + 64, 0xffffff); if (JThrowable.pending !== null) break;
            g!.setFont(Font.getFont_3(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22)); if (JThrowable.pending !== null) break;
            GDSettingsDialog.text(g, jstr(jstr(jstr("Coins ") + jstr(this.money_1("Coins"))) + jstr("     Gems ")) + jstr(this.money_1("Gems")), x + width / 2, y + 64, 0xfadb77); if (JThrowable.pending !== null) break;
            GDSettingsDialog.box(g, x + JArrays.get(this.bounds, 13), y + JArrays.get(this.bounds, 14), JArrays.get(this.bounds, 15), JArrays.get(this.bounds, 16), 0x9b4564); if (JThrowable.pending !== null) break;
            GDSettingsDialog.center(g, "X", x + JArrays.get(this.bounds, 13) + JArrays.get(this.bounds, 15) / 2, y + JArrays.get(this.bounds, 14) + JArrays.get(this.bounds, 16) / 2); if (JThrowable.pending !== null) break;
            if (this.groups!.size() > 1) { if (JThrowable.pending !== null) break;
                for (let i: i32 = 0; (i < this.groups!.size()) && JThrowable.pending === null; i++) {
                    let tab: i32 = x + JArrays.get(this.bounds, 9) + i * (JArrays.get(this.bounds, 11) + JArrays.get(this.bounds, 4)); if (JThrowable.pending !== null) break;
                    GDSettingsDialog.box(g, tab, y + JArrays.get(this.bounds, 10), JArrays.get(this.bounds, 11), JArrays.get(this.bounds, 12), (this.page == i ? 0x3574aa : 0x324763)); if (JThrowable.pending !== null) break;
                    GDSettingsDialog.center(g, changetype<string | null>(this.groups!.get(i)), tab + JArrays.get(this.bounds, 11) / 2, y + JArrays.get(this.bounds, 10) + JArrays.get(this.bounds, 12) / 2); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            let available: i32 = 0;
            const jiterable_5 = this.items;
            const jiterator_5 = jiterable_5!.iterator()!;
            while (jiterator_5.hasNext()) {
                let item: Item | null = changetype<Item | null>(jiterator_5.next());
                if (!this.current(item)) { if (JThrowable.pending !== null) break;
                    continue;
                } if (JThrowable.pending !== null) break;
                let index: i32 = available++ - this.offset;
                if (index < 0) {
                    continue;
                }
                if (index >= this.capacity()) { if (JThrowable.pending !== null) break;
                    break;
                } if (JThrowable.pending !== null) break;
                this.paintRow(g, item, x + this.left(index), y + this.top(index)); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            let count: i32 = this.visibleCount(); if (JThrowable.pending !== null) break;
            if (count > this.capacity()) { if (JThrowable.pending !== null) break;
                let edge: i32 = x + width - 61;
                GDSettingsDialog.box(g, edge, y + JArrays.get(this.bounds, 6), 39, 50, 0x316eaf); if (JThrowable.pending !== null) break;
                GDSettingsDialog.center(g, "^", edge + 20, y + JArrays.get(this.bounds, 6) + 25); if (JThrowable.pending !== null) break;
                GDSettingsDialog.box(g, edge, y + height - 89, 39, 50, 0x316eaf); if (JThrowable.pending !== null) break;
                GDSettingsDialog.center(g, "v", edge + 20, y + height - 64); if (JThrowable.pending !== null) break;
                GDSettingsDialog.text(g, jstr(jstr(jstr(jstr((this.offset + 1)) + jstr(" - ")) + jstr(JMath.min(count, this.offset + this.capacity()))) + jstr(" / ")) + jstr(count), x + JArrays.get(this.bounds, 5), y + 139, 0xb5deff); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false);
        { const jfin_N92836 = JThrowable.take();
            g!.setFont(original); if (JThrowable.pending !== null) return;
            g!.setColor(color); if (JThrowable.pending !== null) return; if (JThrowable.pending === null) JThrowable.pending = jfin_N92836;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) return; }
    }
}

export class Item extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Item";
    }
    id: string | null = null;
    title: string | null = null;
    description: string | null = null;
    icon: string | null = null;
    category: string | null = null;
    base: i32 = 0;
    currency: string | null = null;
    lockReason: string | null = null;
    multiplier: f64 = 0.0;
    level: i32 = 0;
    max: i32 = 0;
    equip: bool = false;
    locked: bool = false;

    jfields_Item(): void {
        
        
        
        
        
        
        this.currency = "Coins";
        this.lockReason = "";
        this.multiplier = 1.0;
        this.level = 0;
        this.max = 1;
        this.equip = false;
        this.locked = false;
    }
        

        jinit_Item_6(id: string | null, title: string | null, description: string | null, price: i32, icon: string | null, category: string | null): Item {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Item();
            this.id = id;
            this.title = title;
            this.description = description;
            { const jt = JMath.max(0, price); if (JThrowable.pending !== null) return this; this.base = jt; }; if (JThrowable.pending !== null) return this;
            this.icon = icon;
            this.category = category;
            return this;
        }
        

        price(): i32 {
            if (JThrowable.pending !== null) return 0;
            return (<i32>(JMath.min(JInteger.MAX_VALUE, JMath.round((<f64>(this.base)) * JMath.pow(this.multiplier, this.level)))));
        }
        

        maxed(): bool {
            return this.max > 0 && this.level >= this.max;
        }
}

