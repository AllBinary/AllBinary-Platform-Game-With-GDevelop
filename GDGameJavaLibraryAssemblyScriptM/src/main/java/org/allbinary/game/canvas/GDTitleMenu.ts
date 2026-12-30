// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.allbinary.game.layer.GDGameLayer

// Selection and hit areas for a sprite-backed GDevelop title menu. 
@global export class GDTitleMenu extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDTitleMenu";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDTitleMenu.jclinitDone) return;
        const jsaved = JThrowable.take(); GDTitleMenu.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDTitleMenu.jclinitDone = true;
        GDTitleMenu.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDTitleMenu | null = null;
    static get EMPTY(): GDTitleMenu | null {
        GDTitleMenu.jclinit();
        return GDTitleMenu.jv_EMPTY;
    }
    static set EMPTY(value: GDTitleMenu | null) {
        GDTitleMenu.jclinit();
        GDTitleMenu.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDTitleMenu.jv_EMPTY = new GDTitleMenu().jinit_GDTitleMenu_4(false, false, new StaticArray<string | null>(0), new StaticArray<i32>(0));
    }
    horizontal: bool = false;
    keyboard: bool = false;
    names: StaticArray<string | null> | null = null;
    disabled: StaticArray<bool> | null = null;
    bounds: StaticArray<i32> | null = null;
    selected: i32 = 0;
    clicked_f: string | null = null;
    lastFrame: i64 = 0;
    focused: bool = false;
    initialized: bool = false;
    initialVisibility: bool = false;

    jfields_GDTitleMenu(): void {
    
    
    
    
    
    this.selected = 0;
    this.clicked_f = "";
    this.lastFrame = (<i64>(-1));
    this.focused = false;
    this.initialized = false;
    this.initialVisibility = false;
    }
    

    jinit_GDTitleMenu_4(horizontal: bool, keyboard: bool, names: StaticArray<string | null> | null, bounds: StaticArray<i32> | null): GDTitleMenu {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDTitleMenu();
        this.horizontal = horizontal;
        this.keyboard = keyboard;
        this.names = names;
        this.disabled = new StaticArray<bool>(names!.length);
        this.bounds = bounds;
        return this;
    }
    

    clicked(): string | null {
        return this.clicked_f;
    }
    

    move(step: i32): void {
        if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < this.names!.length; i++) {
            { const jt = jirem(<i32>((this.selected + step + this.names!.length)), <i32>(this.names!.length)); if (JThrowable.pending !== null) return; this.selected = jt; }; if (JThrowable.pending !== null) return;
            if (!JArrays.get(this.disabled, this.selected)) { if (JThrowable.pending !== null) return;
                break;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    enable(name: string | null, enabled: bool): void {
        if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < this.names!.length; i++) {
            if (JString.equals1(jsnp(JArrays.get(this.names, i)), name)) { if (JThrowable.pending !== null) return;
                JArrays.put(this.disabled, i, !enabled); if (JThrowable.pending !== null) return;
                if (!enabled && this.selected == i) {
                    this.move(1); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    show(layer: GDGameLayer | null, visible: bool): void {
        if (JThrowable.pending !== null) return;
        if (!this.initialized) {
            this.initialVisibility = visible;
            this.initialized = true;
        }
        layer!.setVisible(visible); if (JThrowable.pending !== null) return;
        this.clicked_f = "";
        this.focused = false;
        this.selected = 0;
        if (this.disabled!.length > 0 && JArrays.get(this.disabled, 0)) { if (JThrowable.pending !== null) return;
            this.move(1); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    reset(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        this.lastFrame = (<i64>(-1));
        for (let i: i32 = 0; i < this.disabled!.length; i++) {
            JArrays.put(this.disabled, i, false); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.show(layer, this.initialVisibility); if (JThrowable.pending !== null) return;
    }
    

    input(state: GDInstructionState | null, layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        if (!layer!.isVisible() || this.names!.length == 0) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        if (this.lastFrame == state!.frameIndex()) { if (JThrowable.pending !== null) return false;
            return !JString.isEmpty0(this.clicked_f);
        } if (JThrowable.pending !== null) return false;
        { const jt = state!.frameIndex(); if (JThrowable.pending !== null) return false; this.lastFrame = jt; }; if (JThrowable.pending !== null) return false;
        this.clicked_f = "";
        let hit: i32 = state!.titleHit(layer, this.bounds); if (JThrowable.pending !== null) return false;
        if (hit >= 0 && !JArrays.get(this.disabled, hit)) { if (JThrowable.pending !== null) return false;
            this.selected = hit;
            this.focused = true;
            { const jt = JArrays.get(this.names, hit); if (JThrowable.pending !== null) return false; this.clicked_f = jt; }; if (JThrowable.pending !== null) return false;
        } else { if (JThrowable.pending !== null) return false; if (this.keyboard) {
            let next: bool = state!.justPressed((this.horizontal ? "Right" : "Down")) || state!.justPressed((this.horizontal ? "d" : "s")); if (JThrowable.pending !== null) return false;
            let previous: bool = state!.justPressed((this.horizontal ? "Left" : "Up")) || state!.justPressed((this.horizontal ? "a" : "w")); if (JThrowable.pending !== null) return false;
            if (next || previous) {
                this.move((next ? 1 : -1)); if (JThrowable.pending !== null) return false;
                this.focused = true;
            } if (JThrowable.pending !== null) return false;
            if (!JArrays.get(this.disabled, this.selected) && (state!.justPressed("Return") || state!.justPressed("Space"))) { if (JThrowable.pending !== null) return false;
                { const jt = JArrays.get(this.names, this.selected); if (JThrowable.pending !== null) return false; this.clicked_f = jt; }; if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } } if (JThrowable.pending !== null) return false;
        return !JString.isEmpty0(this.clicked_f);
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < this.names!.length; i++) {
            let index: i32 = 2 + 4 * i;
            let left: i32 = x + JArrays.get(this.bounds, index); if (JThrowable.pending !== null) return;
            let top: i32 = y + JArrays.get(this.bounds, index + 1); if (JThrowable.pending !== null) return;
            let width: i32 = JArrays.get(this.bounds, index + 2); if (JThrowable.pending !== null) return;
            let height: i32 = JArrays.get(this.bounds, index + 3); if (JThrowable.pending !== null) return;
            if (JArrays.get(this.disabled, i)) { if (JThrowable.pending !== null) return;
                graphics!.setColor(0x393939); if (JThrowable.pending !== null) return;
                for (let row: i32 = 0; row < height; row += 3) {
                    graphics!.fillRect(left, top + row, width, 1); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (this.focused && i == this.selected) {
                graphics!.setColor(0xffffff); if (JThrowable.pending !== null) return;
                graphics!.drawRect(left - 2, top - 2, width + 3, height + 3); if (JThrowable.pending !== null) return;
            } } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

