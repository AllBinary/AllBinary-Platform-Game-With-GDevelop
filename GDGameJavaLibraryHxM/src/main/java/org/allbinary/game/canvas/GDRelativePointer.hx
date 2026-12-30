// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.graphics.GPoint;

// Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
class GDRelativePointer {
    private static final DEFAULT_TOUCH_SPEED : Float = 2.0;
    private var activeField : Bool = false;
    private var contact : Bool = false;
    private var releaseWithContact : Bool = false;
    private var contactId : Int = 0;
    private var x : Int = 0;
    private var y : Int = 0;
    private var sampled : Bool = false;
    public var dx : Float = 0.0;
    public var dy : Float = 0.0;
    public var touchSpeed : Float = jre.lang.JavaNumber.toFloat(GDRelativePointer.DEFAULT_TOUCH_SPEED);
    public function active() : Bool {
        return this.activeField;
    }

    public function request(mouseX : Int, mouseY : Int) : Void {
        if (this.activeField) {
            return;
        }
        this.activeField = true;
        this.releaseWithContact = this.contact;
        if (!this.contact) {
            this.x = mouseX;
            this.y = mouseY;
        }
        this.sampled = true;
        this.dx = 0.0;
        this.dy = 0.0;
    }

    public function exit() : Void {
        this.activeField = false;
        this.releaseWithContact = false;
        this.dx = 0.0;
        this.dy = 0.0;
    }

    public function reset() : Void {
        this.exit();
        this.contact = false;
        this.sampled = false;
        this.touchSpeed = jre.lang.JavaNumber.toFloat(GDRelativePointer.DEFAULT_TOUCH_SPEED);
    }

    public function pressed(id : Int, point : GPoint) : Void {
        if (this.contact && this.contactId != id) {
            return;
        }
        this.contact = true;
        this.contactId = id;
        this.x = point.getX();
        this.y = point.getY();
        this.sampled = true;
    }

    public function moved(id : Int, point : GPoint, ended : Bool) : Void {
        if (!this.contact || id != this.contactId) {
            return;
        }
        if (this.activeField) {
            this.dx += (point.getX() - this.x) * this.touchSpeed;
            this.dy += (point.getY() - this.y) * this.touchSpeed;
        }
        this.x = point.getX();
        this.y = point.getY();
        this.sampled = true;
        if (ended) {
            this.contact = false;
            if (this.releaseWithContact) {
                this.exit();
            }
        }
    }

    public function hover(mouseX : Int, mouseY : Int) : Void {
        if (!this.activeField || this.contact || this.sampled) {
            return;
        }
        this.dx += mouseX - this.x;
        this.dy += mouseY - this.y;
        this.x = mouseX;
        this.y = mouseY;
        this.sampled = true;
    }

    public function finishFrame() : Void {
        this.sampled = false;
        this.dx = 0.0;
        this.dy = 0.0;
    }

    public function new() {
    }
}

