// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
::GDRelativePointer <- class(::JObject) {
    static jclassname = "GDRelativePointer";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    active = false;
    contact = false;
    releaseWithContact = false;
    contactId = 0;
    x = 0;
    y = 0;
    sampled = false;
    dx = 0.0;
    dy = 0.0;
    touchSpeed = 0.0;

    function initFields_GDRelativePointer() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.touchSpeed = ::GDRelativePointer.staticGet_DEFAULT_TOUCH_SPEED();
    }

    function jinit_GDRelativePointer_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDRelativePointer();
        return this;
    }
    function staticGet_DEFAULT_TOUCH_SPEED() {
        if (!("GDRelativePointer.DEFAULT_TOUCH_SPEED" in ::jstatic)) {
            ::jstatic["GDRelativePointer.DEFAULT_TOUCH_SPEED"] <- 0.0;
            ::jstatic["GDRelativePointer.DEFAULT_TOUCH_SPEED"] <- 2.0;
        }
        return ::jstatic["GDRelativePointer.DEFAULT_TOUCH_SPEED"];
    }
    function staticSet_DEFAULT_TOUCH_SPEED(value) {
        ::jstatic["GDRelativePointer.DEFAULT_TOUCH_SPEED"] <- value;
        return value;
    };
    

    function active_0() {
        return this.active;
    }
    

    function request_2(mouseX, mouseY) {
        if (this.active) {
            return;
        }
        this.active = true;
        this.releaseWithContact = this.contact;
        if (!this.contact) {
            this.x = mouseX;
            this.y = mouseY;
        }
        this.sampled = true;
        this.dx = 0.0;
        this.dy = 0.0;
    }
    

    function exit_0() {
        this.active = false;
        this.releaseWithContact = false;
        this.dx = 0.0;
        this.dy = 0.0;
    }
    

    function reset_0() {
        this.exit_0();
        this.contact = false;
        this.sampled = false;
        this.touchSpeed = ::GDRelativePointer.staticGet_DEFAULT_TOUCH_SPEED();
    }
    

    function pressed_2(id, point) {
        if ((this.contact && (this.contactId != id))) {
            return;
        }
        this.contact = true;
        this.contactId = id;
        this.x = point.getX_0();
        this.y = point.getY_0();
        this.sampled = true;
    }
    

    function moved_3(id, point, ended) {
        if ((!this.contact || (id != this.contactId))) {
            return;
        }
        if (this.active) {
            this.dx = (this.dx + (((::jint(point.getX_0() - this.x))).tofloat() * this.touchSpeed));
            this.dy = (this.dy + (((::jint(point.getY_0() - this.y))).tofloat() * this.touchSpeed));
        }
        this.x = point.getX_0();
        this.y = point.getY_0();
        this.sampled = true;
        if (ended) {
            this.contact = false;
            if (this.releaseWithContact) {
                this.exit_0();
            }
        }
    }
    

    function hover_2(mouseX, mouseY) {
        if (((!this.active || this.contact) || this.sampled)) {
            return;
        }
        this.dx = (this.dx + (::jint(mouseX - this.x)).tofloat());
        this.dy = (this.dy + (::jint(mouseY - this.y)).tofloat());
        this.x = mouseX;
        this.y = mouseY;
        this.sampled = true;
    }
    

    function finishFrame_0() {
        this.sampled = false;
        this.dx = 0.0;
        this.dy = 0.0;
    }
}


