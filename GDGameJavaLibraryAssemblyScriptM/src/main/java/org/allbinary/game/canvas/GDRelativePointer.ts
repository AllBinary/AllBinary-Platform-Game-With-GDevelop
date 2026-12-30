// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.graphics.GPoint

// Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
@global export class GDRelativePointer extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDRelativePointer";
    }
    static readonly DEFAULT_TOUCH_SPEED: f64 = 2.0;
    active_f: bool = false;
    contact: bool = false;
    releaseWithContact: bool = false;
    contactId: i32 = 0;
    x: i32 = 0;
    y: i32 = 0;
    sampled: bool = false;
    dx: f64 = 0.0;
    dy: f64 = 0.0;
    touchSpeed: f64 = 0.0;

    jfields_GDRelativePointer(): void {
    this.active_f = false;
    this.contact = false;
    this.releaseWithContact = false;
    this.contactId = 0;
    this.x = 0;
    this.y = 0;
    this.sampled = false;
    this.dx = 0.0;
    this.dy = 0.0;
    this.touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED;
    }

    jinit_GDRelativePointer_0(): GDRelativePointer {
        super.jinit_JObject_0();
        this.jfields_GDRelativePointer();
        return this;
    }
    

    active(): bool {
        return this.active_f;
    }
    

    request(mouseX: i32, mouseY: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.active_f) {
            return;
        }
        this.active_f = true;
        this.releaseWithContact = this.contact;
        if (!this.contact) {
            this.x = mouseX;
            this.y = mouseY;
        }
        this.sampled = true;
        this.dx = 0.0;
        this.dy = 0.0;
    }
    

    exit(): void {
        if (JThrowable.pending !== null) return;
        this.active_f = false;
        this.releaseWithContact = false;
        this.dx = 0.0;
        this.dy = 0.0;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.exit(); if (JThrowable.pending !== null) return;
        this.contact = false;
        this.sampled = false;
        this.touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED;
    }
    

    pressed(id: i32, point: GPoint | null): void {
        if (JThrowable.pending !== null) return;
        if (this.contact && this.contactId != id) {
            return;
        }
        this.contact = true;
        this.contactId = id;
        { const jt = point!.getX(); if (JThrowable.pending !== null) return; this.x = jt; }; if (JThrowable.pending !== null) return;
        { const jt = point!.getY(); if (JThrowable.pending !== null) return; this.y = jt; }; if (JThrowable.pending !== null) return;
        this.sampled = true;
    }
    

    moved(id: i32, point: GPoint | null, ended: bool): void {
        if (JThrowable.pending !== null) return;
        if (!this.contact || id != this.contactId) {
            return;
        }
        if (this.active_f) {
            { const jl = this.dx; const jt = (point!.getX() - this.x) * this.touchSpeed; if (JThrowable.pending !== null) return; this.dx = jl + jt; }; if (JThrowable.pending !== null) return;
            { const jl = this.dy; const jt = (point!.getY() - this.y) * this.touchSpeed; if (JThrowable.pending !== null) return; this.dy = jl + jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        { const jt = point!.getX(); if (JThrowable.pending !== null) return; this.x = jt; }; if (JThrowable.pending !== null) return;
        { const jt = point!.getY(); if (JThrowable.pending !== null) return; this.y = jt; }; if (JThrowable.pending !== null) return;
        this.sampled = true;
        if (ended) {
            this.contact = false;
            if (this.releaseWithContact) {
                this.exit(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    hover(mouseX: i32, mouseY: i32): void {
        if (JThrowable.pending !== null) return;
        if (!this.active_f || this.contact || this.sampled) {
            return;
        }
        this.dx += (<f64>(mouseX - this.x));
        this.dy += (<f64>(mouseY - this.y));
        this.x = mouseX;
        this.y = mouseY;
        this.sampled = true;
    }
    

    finishFrame(): void {
        if (JThrowable.pending !== null) return;
        this.sampled = false;
        this.dx = 0.0;
        this.dy = 0.0;
    }
}

