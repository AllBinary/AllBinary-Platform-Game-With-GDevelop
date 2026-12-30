// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import java.util.HashSet
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject

// Tracks the drag preview independently of the committed selection. 
@global export class GDRtsSelection extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDRtsSelection";
    }
    selected: JHashSet | null = null;
    preview: JHashSet | null = null;
    startX: i32 = 0;
    startY: i32 = 0;
    dragging: bool = false;
    additive: bool = false;
    subtractive: bool = false;

    jfields_GDRtsSelection(): void {
    this.selected = new JHashSet().jinit_JHashSet_0();
    this.preview = new JHashSet().jinit_JHashSet_0();
    this.startX = 0;
    this.startY = 0;
    this.dragging = false;
    this.additive = false;
    this.subtractive = false;
    }

    jinit_GDRtsSelection_0(): GDRtsSelection {
        super.jinit_JObject_0();
        this.jfields_GDRtsSelection();
        return this;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.selected!.clear(); if (JThrowable.pending !== null) return;
        this.preview!.clear(); if (JThrowable.pending !== null) return;
        this.dragging = false;
    }
    

    contains(unit: GDGameLayer | null, pending: bool): bool {
        if (JThrowable.pending !== null) return false;
        return ((pending ? this.preview : this.selected))!.contains(unit);
    }
    

    update(state: GDInstructionState | null, units: JArrayList | null, painter: GDGameLayer | null, x: i32, y: i32, button: string | null, add_: string | null, subtract: string | null, color: i32): void {
        if (JThrowable.pending !== null) return;
        jnp<GDViewControl | null>(painter!.control()).beginFrame(); if (JThrowable.pending !== null) return;
        let pressed: bool = state!.pointerDown_1(button); if (JThrowable.pending !== null) return;
        if (pressed && !this.dragging) {
            this.dragging = true;
            this.startX = x;
            this.startY = y;
            { const jt = state!.held(add_); if (JThrowable.pending !== null) return; this.additive = jt; }; if (JThrowable.pending !== null) return;
            { const jt = state!.held(subtract); if (JThrowable.pending !== null) return; this.subtractive = jt; }; if (JThrowable.pending !== null) return;
            if (!this.additive && !this.subtractive) {
                this.selected!.clear(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (!this.dragging) {
            return;
        }
        let left: i32 = JMath.min(this.startX, x); if (JThrowable.pending !== null) return;
        let right: i32 = JMath.max(this.startX, x); if (JThrowable.pending !== null) return;
        let top: i32 = JMath.min(this.startY, y); if (JThrowable.pending !== null) return;
        let bottom: i32 = JMath.max(this.startY, y); if (JThrowable.pending !== null) return;
        let box: bool = left != right && top != bottom;
        if (pressed && box) {
            jnp<GDViewControl | null>(painter!.control()).rectangle(left, top, right, bottom, color); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.preview!.clear(); if (JThrowable.pending !== null) return;
        const jiterable_1 = units;
        const jiterator_1 = jiterable_1!.iterator()!;
        while (jiterator_1.hasNext()) {
            let unit: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_1.next());
            if (unit!.isDestroyed()) { if (JThrowable.pending !== null) return;
                this.selected!.remove1(unit); if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            let anyType: GDObject | null = unit!.gdObject;
            let centerX: i32 = anyType!.CenterX() - unit!.spriteOriginX(); if (JThrowable.pending !== null) return;
            let centerY: i32 = anyType!.CenterY() - unit!.spriteOriginY(); if (JThrowable.pending !== null) return;
            let contains: bool = (box ? centerX >= left && centerX <= right && centerY >= top && centerY <= bottom : unit!.pathContains(x, y)); if (JThrowable.pending !== null) return;
            if (contains) {
                this.preview!.add1(unit); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (!pressed) {
            if (this.subtractive) {
                this.selected!.removeAll(this.preview); if (JThrowable.pending !== null) return;
            } else {
                this.selected!.addAll(this.preview); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.preview!.clear(); if (JThrowable.pending !== null) return;
            this.dragging = false;
        } if (JThrowable.pending !== null) return;
    }
}

