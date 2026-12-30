// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import javax.microedition.lcdui.Font
// import javax.microedition.lcdui.Graphics
// import org.allbinary.game.layer.GDGameLayer

// Local queued dialogue and choices. The event sheet owns the results of each choice. 
@global export class GDDialogueBox extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDDialogueBox";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDDialogueBox.jclinitDone) return;
        const jsaved = JThrowable.take(); GDDialogueBox.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDDialogueBox.jclinitDone = true;
        GDDialogueBox.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDDialogueBox | null = null;
    static get EMPTY(): GDDialogueBox | null {
        GDDialogueBox.jclinit();
        return GDDialogueBox.jv_EMPTY;
    }
    static set EMPTY(value: GDDialogueBox | null) {
        GDDialogueBox.jclinit();
        GDDialogueBox.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDDialogueBox.jv_EMPTY = new GDDialogueBox().jinit_GDDialogueBox_11(0, false, false, false, false, false, false, false, "", 0, new StaticArray<i32>(0));
    }
    static readonly WIDTH: i32 = 0;
    static readonly HEIGHT: i32 = 1;
    static readonly BODY_LEFT: i32 = 2;
    static readonly BODY_TOP: i32 = 3;
    static readonly BODY_WIDTH: i32 = 4;
    static readonly FULL_LEFT: i32 = 5;
    static readonly BUTTON_WIDTH: i32 = 6;
    static readonly BUTTON_HEIGHT: i32 = 7;
    static readonly SIDE_MARGIN: i32 = 8;
    static readonly MINIMUM_WIDTH: i32 = 9;
    static readonly GAP: i32 = 10;
    lines: JArrayList | null = null;
    ids: JArrayList | null = null;
    labels: JArrayList | null = null;
    starts: JArrayList | null = null;
    ends: JArrayList | null = null;
    initialSpeed: f64 = 0.0;
    openOnAdd: bool = false;
    anywhere: bool = false;
    initialPause: bool = false;
    escape: bool = false;
    initialPortrait: bool = false;
    closeAtEnd: bool = false;
    controls: bool = false;
    widthMode: string | null = null;
    spacing: i32 = 0;
    style: StaticArray<i32> | null = null;
    bounds: StaticArray<i32> | null = null;
    current: i32 = 0;
    focused: i32 = 0;
    speed: f64 = 0.0;
    revealed: f64 = 0.0;
    priorScale: f64 = 0.0;
    open_f: bool = false;
    pause: bool = false;
    portrait_f: bool = false;
    pendingClose: bool = false;
    layoutDirty: bool = false;
    picked_f: string | null = null;
    inputFrame: i64 = 0;
    openedFrame: i64 = 0;
    pickedFrame: i64 = 0;
    advancedFrame: i64 = 0;
    typedFrame: i64 = 0;
    finishedFrame: i64 = 0;

    jfields_GDDialogueBox(): void {
    this.lines = new JArrayList().jinit_JArrayList_0();
    this.ids = new JArrayList().jinit_JArrayList_0();
    this.labels = new JArrayList().jinit_JArrayList_0();
    this.starts = new JArrayList().jinit_JArrayList_0();
    this.ends = new JArrayList().jinit_JArrayList_0();
    
    
    
    
    
    
    
    
    
    
    
    this.bounds = new StaticArray<i32>(0);
    this.current = 0;
    this.focused = 0;
    this.speed = 0.0;
    this.revealed = 0.0;
    this.priorScale = 1.0;
    this.open_f = false;
    this.pause = false;
    
    this.pendingClose = false;
    this.layoutDirty = false;
    this.picked_f = "";
    this.inputFrame = (<i64>(-1));
    this.openedFrame = (<i64>(-1));
    this.pickedFrame = (<i64>(-1));
    this.advancedFrame = (<i64>(-1));
    this.typedFrame = (<i64>(-1));
    this.finishedFrame = (<i64>(-1));
    }
    

    jinit_GDDialogueBox_11(speed: f64, openOnAdd: bool, anywhere: bool, pause: bool, escape: bool, portrait: bool, closeAtEnd: bool, controls: bool, widthMode: string | null, spacing: i32, style: StaticArray<i32> | null): GDDialogueBox {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDDialogueBox();
        this.initialSpeed = speed;
        this.openOnAdd = openOnAdd;
        this.anywhere = anywhere;
        this.initialPause = pause;
        this.escape = escape;
        this.initialPortrait = portrait;
        this.closeAtEnd = closeAtEnd;
        this.controls = controls;
        this.widthMode = widthMode;
        this.spacing = spacing;
        this.style = style;
        this.reset(); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.clear(); if (JThrowable.pending !== null) return;
        this.open_f = false;
        this.pause = this.initialPause;
        this.portrait_f = this.initialPortrait;
        this.speed = this.initialSpeed;
        this.inputFrame = (<i64>(-1));
        this.openedFrame = (<i64>(-1));
        this.pickedFrame = (<i64>(-1));
        this.finishedFrame = (<i64>(-1));
        this.advancedFrame = (<i64>(-1));
        this.typedFrame = (<i64>(-1));
        this.picked_f = "";
    }
    

    clear(): void {
        if (JThrowable.pending !== null) return;
        this.lines!.clear(); if (JThrowable.pending !== null) return;
        this.ids!.clear(); if (JThrowable.pending !== null) return;
        this.labels!.clear(); if (JThrowable.pending !== null) return;
        this.current = 0;
        this.focused = 0;
        this.revealed = 0.0;
        this.layoutDirty = true;
        this.bounds = new StaticArray<i32>(0);
    }
    

    setPause(state: GDInstructionState | null, pause: bool): void {
        if (JThrowable.pending !== null) return;
        if (this.open_f && this.pause != pause) {
            if (pause) {
                this.priorScale = state!.timeScale;
                state!.timeScale = 0.0;
            } else {
                state!.timeScale = this.priorScale;
            }
        }
        this.pause = pause;
    }
    

    setPortrait(portrait: bool): void {
        if (JThrowable.pending !== null) return;
        this.portrait_f = portrait;
        this.layoutDirty = true;
    }
    

    setSpeed(speed: f64): void {
        if (JThrowable.pending !== null) return;
        this.speed = speed;
        if (speed <= 0.0) {
            this.skip(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    open(state: GDInstructionState | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.open_f && this.pause) {
            this.priorScale = state!.timeScale;
            state!.timeScale = 0.0;
        }
        this.open_f = true;
        { const jt = state!.frameIndex(); if (JThrowable.pending !== null) return; this.openedFrame = jt; }; if (JThrowable.pending !== null) return;
        this.inputFrame = this.openedFrame;
        this.pendingClose = false;
        this.current = 0;
        this.loadLine(); if (JThrowable.pending !== null) return;
    }
    

    close(state: GDInstructionState | null): void {
        if (JThrowable.pending !== null) return;
        if (this.open_f && this.pause) {
            state!.timeScale = this.priorScale;
        }
        this.open_f = false;
        this.pendingClose = false;
    }
    

    addLine(state: GDInstructionState | null, speaker: string | null, body: string | null, portrait: string | null, replace: bool): void {
        if (JThrowable.pending !== null) return;
        if (replace) {
            this.clear(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.lines!.add1(new Line().jinit_Line_3(speaker, body, portrait)); if (JThrowable.pending !== null) return;
        this.pendingClose = false;
        if (!this.open_f && (this.openOnAdd || replace)) {
            this.open(state); if (JThrowable.pending !== null) return;
        } else if (this.lines!.size() == 1) { if (JThrowable.pending !== null) return;
            this.loadLine(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    addChoice(id: string | null, label: string | null): void {
        if (JThrowable.pending !== null) return;
        this.ids!.add1(id); if (JThrowable.pending !== null) return;
        this.labels!.add1(label); if (JThrowable.pending !== null) return;
        this.layoutDirty = true;
    }
    

    loadLine(): void {
        if (JThrowable.pending !== null) return;
        this.focused = 0;
        this.revealed = 0.0;
        this.layoutDirty = true;
        if (this.speed <= 0.0) {
            this.skip(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    skip(): void {
        if (JThrowable.pending !== null) return;
        if (this.current < this.lines!.size()) { if (JThrowable.pending !== null) return;
            { const jt = (<f64>(changetype<Line>(this.lines!.get(this.current)).body!.length)); if (JThrowable.pending !== null) return; this.revealed = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    typing(): bool {
        if (JThrowable.pending !== null) return false;
        return this.open_f && this.current < this.lines!.size() && this.revealed < (<f64>((<f64>(changetype<Line>(this.lines!.get(this.current)).body!.length))));
    }
    

    waiting(): bool {
        if (JThrowable.pending !== null) return false;
        return this.open_f && !this.typing() && this.current + 1 == this.lines!.size() && !this.ids!.isEmpty();
    }
    

    isOpen(): bool {
        return this.open_f;
    }
    

    finished(frame: i64): bool {
        return this.finishedFrame == frame;
    }
    

    advanced(frame: i64): bool {
        return this.advancedFrame == frame;
    }
    

    typed(frame: i64): bool {
        return this.typedFrame == frame;
    }
    

    chose(frame: i64): bool {
        return this.pickedFrame == frame;
    }
    

    picked(frame: i64): string | null {
        if (JThrowable.pending !== null) return null;
        return (this.chose(frame) ? this.picked_f : "");
    }
    

    focusedChoice(): string | null {
        if (JThrowable.pending !== null) return null;
        return (this.waiting() ? this.ids!.get(this.focused) : "");
    }
    

    speaker(): string | null {
        if (JThrowable.pending !== null) return null;
        return (this.lines!.isEmpty() ? "" : jnp(this.lines!.get(this.current)).speaker);
    }
    

    portrait(): string | null {
        if (JThrowable.pending !== null) return null;
        return (this.lines!.isEmpty() ? "" : jnp(this.lines!.get(this.current)).portrait);
    }
    

    lineIndex(): i32 {
        return this.current;
    }
    

    lineCount(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.lines!.size();
    }
    

    advance(state: GDInstructionState | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.open_f || this.lines!.isEmpty()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (this.typing()) { if (JThrowable.pending !== null) return;
            this.skip(); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if (this.waiting()) { if (JThrowable.pending !== null) return;
            { const jt = this.ids!.get(this.focused); if (JThrowable.pending !== null) return; this.picked_f = jt; }; if (JThrowable.pending !== null) return;
            { const jt = state!.frameIndex(); if (JThrowable.pending !== null) return; this.pickedFrame = jt; }; if (JThrowable.pending !== null) return;
            this.clear(); if (JThrowable.pending !== null) return;
            this.pendingClose = this.closeAtEnd;
        } else { if (JThrowable.pending !== null) return; if (this.current + 1 < this.lines!.size()) { if (JThrowable.pending !== null) return;
            this.current++;
            { const jt = state!.frameIndex(); if (JThrowable.pending !== null) return; this.advancedFrame = jt; }; if (JThrowable.pending !== null) return;
            this.loadLine(); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            { const jt = state!.frameIndex(); if (JThrowable.pending !== null) return; this.finishedFrame = jt; }; if (JThrowable.pending !== null) return;
            this.clear(); if (JThrowable.pending !== null) return;
            if (this.closeAtEnd) {
                this.close(state); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } } } if (JThrowable.pending !== null) return;
    }
    

    input(state: GDInstructionState | null, layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        let frame: i64 = state!.frameIndex(); if (JThrowable.pending !== null) return;
        if (!this.open_f || this.inputFrame == frame) {
            return;
        }
        this.inputFrame = frame;
        if (this.pendingClose) {
            this.close(state); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (this.typing()) { if (JThrowable.pending !== null) return;
            let before: i32 = JMath.toInt(this.revealed);
            { const jt = JMath.min(changetype<Line>(this.lines!.get(this.current)).body!.length, this.revealed + this.speed * state!.dialogueDelta); if (JThrowable.pending !== null) return; this.revealed = jt; }; if (JThrowable.pending !== null) return;
            if (JMath.toInt(this.revealed) > before) {
                this.typedFrame = frame;
            }
        } if (JThrowable.pending !== null) return;
        if (!this.controls || !layer!.isVisible() || !state!.layerVisible(layer!.gdObject!.gdLayerName) || frame - this.openedFrame < (<i64>2)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (this.escape && state!.justPressed("Escape")) { if (JThrowable.pending !== null) return;
            this.close(state); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (this.waiting()) { if (JThrowable.pending !== null) return;
            if (this.bounds!.length != 2 + 4 * this.ids!.size()) { if (JThrowable.pending !== null) return;
                this.choiceBounds(layer!.getYP(), new StaticArray<i32>(0)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            let hit: i32 = state!.titleHit(layer, this.bounds); if (JThrowable.pending !== null) return;
            if (hit >= 0) {
                this.focused = hit;
                this.advance(state); if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            if (state!.justPressed("Up") || state!.justPressed("w")) { if (JThrowable.pending !== null) return;
                { const jt = jirem(<i32>((this.focused + this.ids!.size() - 1)), <i32>(this.ids!.size())); if (JThrowable.pending !== null) return; this.focused = jt; }; if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (state!.justPressed("Down") || state!.justPressed("s")) { if (JThrowable.pending !== null) return;
                { const jt = jirem(<i32>((this.focused + 1)), <i32>(this.ids!.size())); if (JThrowable.pending !== null) return; this.focused = jt; }; if (JThrowable.pending !== null) return;
            } } if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if ((this.anywhere ? state!.hasDialogueClick() : state!.clicked(layer))) { if (JThrowable.pending !== null) return;
            this.advance(state); if (JThrowable.pending !== null) return;
            return;
        } } if (JThrowable.pending !== null) return;
        if (state!.justPressed("Space") || state!.justPressed("Return")) { if (JThrowable.pending !== null) return;
            this.advance(state); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    choiceBounds(originY: i32, measured: StaticArray<i32> | null): void {
        if (JThrowable.pending !== null) return;
        let width: i32 = JArrays.get(this.style, GDDialogueBox.WIDTH); if (JThrowable.pending !== null) return;
        let height: i32 = JArrays.get(this.style, GDDialogueBox.HEIGHT); if (JThrowable.pending !== null) return;
        let margin: i32 = JArrays.get(this.style, GDDialogueBox.SIDE_MARGIN); if (JThrowable.pending !== null) return;
        let h: i32 = JArrays.get(this.style, GDDialogueBox.BUTTON_HEIGHT); if (JThrowable.pending !== null) return;
        let stack: i32 = this.ids!.size() * (h + this.spacing) - this.spacing; if (JThrowable.pending !== null) return;
        let gap: i32 = JArrays.get(this.style, GDDialogueBox.GAP); if (JThrowable.pending !== null) return;
        let top: i32 = (originY >= stack + gap + 8 ? -stack - gap : height + gap);
        let shape: StaticArray<i32> | null = new StaticArray<i32>(2 + 4 * this.ids!.size()); if (JThrowable.pending !== null) return;
        JArrays.put(shape, 0, width); if (JThrowable.pending !== null) return;
        JArrays.put(shape, 1, height); if (JThrowable.pending !== null) return;
        let widest: i32 = 0;
        const jiterable_1 = measured;
        for (let jindex_1: i32 = 0; jindex_1 < jiterable_1!.length; jindex_1++) {
            let label: i32 = jiterable_1![jindex_1];
            { const jt = JMath.max(widest, label); if (JThrowable.pending !== null) return; widest = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < this.ids!.size()) && JThrowable.pending === null; i++) {
            let w: i32 = JArrays.get(this.style, GDDialogueBox.BUTTON_WIDTH); if (JThrowable.pending !== null) return;
            if (i < measured!.length && JString.startsWith1(this.widthMode, "Fit to")) { if (JThrowable.pending !== null) return;
                let text: i32 = (JString.equals1(this.widthMode, "Fit to each label") ? JArrays.get(measured, i) : widest); if (JThrowable.pending !== null) return;
                { const jt = JMath.min(width - 2 * margin, JMath.max(JArrays.get(this.style, GDDialogueBox.MINIMUM_WIDTH), text + h)); if (JThrowable.pending !== null) return; w = jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            let start: i32 = 2 + i * 4;
            JArrays.put(shape, start, width - margin - w); if (JThrowable.pending !== null) return;
            JArrays.put(shape, start + 1, top + i * (h + this.spacing)); if (JThrowable.pending !== null) return;
            JArrays.put(shape, start + 2, w); if (JThrowable.pending !== null) return;
            JArrays.put(shape, start + 3, h); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.bounds = shape;
    }
    

    layoutBodyText(text: string | null, font: Font | null, width: i32): void {
        if (JThrowable.pending !== null) return;
        this.starts!.clear(); if (JThrowable.pending !== null) return;
        this.ends!.clear(); if (JThrowable.pending !== null) return;
        let first: i32 = 0;
        while ((first < JString.length0(text)) && JThrowable.pending === null) {
            let end: i32 = first;
            let space: i32 = -1;
            while ((end < JString.length0(text) && JString.charAt1(text, end) != (<u16>0x0A)) && JThrowable.pending === null) {
                if (end > first && font!.stringWidth(JString.substring2(text, first, end + 1)) > width) { if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
                if (JString.charAt1(text, end) == (<u16>0x20)) { if (JThrowable.pending !== null) return;
                    space = end;
                } if (JThrowable.pending !== null) return;
                end++;
            } if (JThrowable.pending !== null) return;
            if (end < JString.length0(text) && JString.charAt1(text, end) != (<u16>0x0A) && space > first) { if (JThrowable.pending !== null) return;
                end = space;
            } if (JThrowable.pending !== null) return;
            this.starts!.add1(jbox(first)); if (JThrowable.pending !== null) return;
            this.ends!.add1(jbox(end)); if (JThrowable.pending !== null) return;
            first = end;
            while ((first < JString.length0(text) && JString.charAt1(text, first) == (<u16>0x20)) && JThrowable.pending === null) {
                first++;
            } if (JThrowable.pending !== null) return;
            if (first < JString.length0(text) && JString.charAt1(text, first) == (<u16>0x0A)) { if (JThrowable.pending !== null) return;
                first++;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32, width: i32, height: i32): void {
        if (JThrowable.pending !== null) return;
        if (!this.open_f || this.lines!.isEmpty() || width <= 0 || height <= 0) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let line: Line | null = changetype<Line | null>(this.lines!.get(this.current)); if (JThrowable.pending !== null) return;
        let previous: Font | null = graphics!.getFont(); if (JThrowable.pending !== null) return;
        let color: i32 = graphics!.getColor(); if (JThrowable.pending !== null) return;
        let sx: f64 = (<f64>(width)) / (<f64>(JArrays.get(this.style, GDDialogueBox.WIDTH))); if (JThrowable.pending !== null) return;
        let sy: f64 = (<f64>(height)) / (<f64>(JArrays.get(this.style, GDDialogueBox.HEIGHT))); if (JThrowable.pending !== null) return;
        let hasPortrait: bool = this.portrait_f && line!.portrait!.length > 0 && JArrays.get(this.style, GDDialogueBox.FULL_LEFT) < +JArrays.get(this.style, GDDialogueBox.BODY_LEFT); if (JThrowable.pending !== null) return;
        let left: i32 = (hasPortrait ? JArrays.get(this.style, GDDialogueBox.BODY_LEFT) : JArrays.get(this.style, GDDialogueBox.FULL_LEFT)); if (JThrowable.pending !== null) return;
        let textWidth: i32 = JMath.max(1, JMath.toInt(((<f64>((JArrays.get(this.style, GDDialogueBox.BODY_WIDTH) + JArrays.get(this.style, GDDialogueBox.BODY_LEFT) - left))) * sx))); if (JThrowable.pending !== null) return;
        let top: i32 = y + JMath.toInt(((<f64>(JArrays.get(this.style, GDDialogueBox.BODY_TOP))) * sy)); if (JThrowable.pending !== null) return;
        let accent: i32 = (JArrays.get(this.style, GDDialogueBox.WIDTH) > 800 ? 0x296451 : 0x246181); if (JThrowable.pending !== null) return;
        { do {
            let normal: Font | null = Font.getFont_3(Font.FACE_SYSTEM, Font.STYLE_PLAIN, JMath.max(10, height / 11)); if (JThrowable.pending !== null) break;
            let bold: Font | null = Font.getFont_3(Font.FACE_SYSTEM, Font.STYLE_BOLD, JMath.max(10, height / 11)); if (JThrowable.pending !== null) break;
            if (this.layoutDirty) {
                this.layoutBodyText(line!.body, normal, textWidth); if (JThrowable.pending !== null) break;
                let widths: StaticArray<i32> | null = new StaticArray<i32>(this.labels!.size()); if (JThrowable.pending !== null) break;
                for (let i: i32 = 0; i < widths!.length; i++) {
                    JArrays.put(widths, i, JMath.toInt(JMath.ceil((<f64>((<f64>(bold!.stringWidth(changetype<string | null>(this.labels!.get(i))))))) / sx))); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                this.choiceBounds(JMath.toInt(((<f64>(y)) / sy)), widths); if (JThrowable.pending !== null) break;
                this.layoutDirty = false;
            } if (JThrowable.pending !== null) break;
            GDSettingsDialog.box(graphics, x, y + height / 8, width, height * 7 / 8, accent); if (JThrowable.pending !== null) break;
            GDSettingsDialog.box(graphics, x + 4, y + height / 8 + 4, width - 8, height * 7 / 8 - 8, 0x162338); if (JThrowable.pending !== null) break;
            graphics!.setFont(bold); if (JThrowable.pending !== null) break;
            if (!JString.isEmpty0(line!.speaker)) { if (JThrowable.pending !== null) break;
                let plate: i32 = JMath.min(width * 4 / 5, JMath.max(width / 4, bold!.stringWidth(line!.speaker) + 40)); if (JThrowable.pending !== null) break;
                GDSettingsDialog.box(graphics, x + width / 16, y, plate, height / 4, accent); if (JThrowable.pending !== null) break;
                GDSettingsDialog.center(graphics, line!.speaker, x + width / 16 + plate / 2, y + height / 8); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (hasPortrait) {
                let inset: i32 = x + JMath.toInt(((<f64>(JArrays.get(this.style, GDDialogueBox.FULL_LEFT))) * sx)); if (JThrowable.pending !== null) break;
                let size: i32 = JMath.toInt(((<f64>((left - JArrays.get(this.style, GDDialogueBox.FULL_LEFT)))) * sx)) - 14; if (JThrowable.pending !== null) break;
                GDSettingsDialog.box(graphics, inset, top, size, size, accent); if (JThrowable.pending !== null) break;
                GDSettingsDialog.center(graphics, line!.portrait, inset + size / 2, top + size / 2); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            graphics!.setFont(normal); if (JThrowable.pending !== null) break;
            for (let i: i32 = 0; (i < this.starts!.size()) && JThrowable.pending === null; i++) {
                let start: i32 = JMath.toInt(changetype<JNumber>(this.starts!.get(i)).intValue()); if (JThrowable.pending !== null) break;
                let end: i32 = JMath.min(changetype<JNumber>(this.ends!.get(i)).intValue(), JMath.toInt(this.revealed)); if (JThrowable.pending !== null) break;
                if (end <= start) {
                    continue;
                }
                GDSettingsDialog.text(graphics, line!.body!.substring(start, end), x + JMath.toInt(((<f64>(left)) * sx)), top + i * normal!.getHeight() + normal!.getHeight() / 2, 0xffffff); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (this.waiting()) { if (JThrowable.pending !== null) break;
                graphics!.setFont(bold); if (JThrowable.pending !== null) break;
                for (let i: i32 = 0; (i < this.ids!.size()) && JThrowable.pending === null; i++) {
                    let start: i32 = 2 + 4 * i;
                    let bx: i32 = x + JMath.toInt(((<f64>(JArrays.get(this.bounds, start))) * sx)); if (JThrowable.pending !== null) break;
                    let by: i32 = y + JMath.toInt(((<f64>(JArrays.get(this.bounds, start + 1))) * sy)); if (JThrowable.pending !== null) break;
                    let w: i32 = JMath.toInt(((<f64>(JArrays.get(this.bounds, start + 2))) * sx)); if (JThrowable.pending !== null) break;
                    let h: i32 = JMath.toInt(((<f64>(JArrays.get(this.bounds, start + 3))) * sy)); if (JThrowable.pending !== null) break;
                    GDSettingsDialog.box(graphics, bx, by, w, h, (i == this.focused ? 0x8c5b26 : accent)); if (JThrowable.pending !== null) break;
                    GDSettingsDialog.center(graphics, changetype<string | null>(this.labels!.get(i)), bx + w / 2, by + h / 2); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } else { if (JThrowable.pending !== null) break; if (!this.typing()) { if (JThrowable.pending !== null) break;
                GDSettingsDialog.text(graphics, ">", x + width - 46, y + height - 34, 0xffdc84); if (JThrowable.pending !== null) break;
            } } if (JThrowable.pending !== null) break;
        } while (false);
        { const jfin_N92237 = JThrowable.take();
            graphics!.setFont(previous); if (JThrowable.pending !== null) return;
            graphics!.setColor(color); if (JThrowable.pending !== null) return; if (JThrowable.pending === null) JThrowable.pending = jfin_N92237;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) return; }
    }
}

export class Line extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Line";
    }
    speaker: string | null = null;
    body: string | null = null;
    portrait: string | null = null;

    jfields_Line(): void {
        
        
        
    }
        

        jinit_Line_3(speaker: string | null, body: string | null, portrait: string | null): Line {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Line();
            this.speaker = speaker;
            this.body = body;
            this.portrait = portrait;
            return this;
        }
}

