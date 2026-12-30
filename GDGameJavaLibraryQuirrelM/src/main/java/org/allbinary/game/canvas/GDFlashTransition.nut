// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
::GDFlashTransition <- class(::JObject) {
    static jclassname = "GDFlashTransition";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDFlashTransition"];
    clock = null;
    start = 0;
    duration = 0;
    color = 0;
    opacity = 0;
    type_ = null;
    direction = null;
    row = null;

    function initFields_GDFlashTransition() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.row = ::jnewarray(0, 0);
    }
    function staticGet_NONE() {
        if (::GDFlashTransition.jclinitstate[0] != 3) {
            ::jclinit(::GDFlashTransition);
            if (!("GDFlashTransition.NONE" in ::jstatic)) {
                ::jstatic["GDFlashTransition.NONE"] <- null;
                ::jstatic["GDFlashTransition.NONE"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["GDFlashTransition.NONE"];
    }
    function staticSet_NONE(value) {
        if (::GDFlashTransition.jclinitstate[0] != 3) ::jclinit(::GDFlashTransition);
        ::jstatic["GDFlashTransition.NONE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDFlashTransition, ["NONE"]);
    }
    

    function jinit_GDFlashTransition_6(clock, color, seconds, type_, direction, opacity) {
        if (::GDFlashTransition.jclinitstate[0] != 3) ::jclinit(::GDFlashTransition);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDFlashTransition();
        this.clock = clock;
        this.start = clock.sceneTime_0();
        this.duration = ::Math.max_2(0, ::Math.round_1((seconds * 1000.0)));
        this.color = (color & 0xffffff);
        this.opacity = ((opacity <= 0) ? 255 : ::Math.min_2(255, opacity));
        this.type_ = (::jcall(type_, "isEmpty_0") ? "Flash" : type_);
        this.direction = direction;
        return this;
    }
    

    function ended_0() {
        return ((this.clock.sceneTime_0() - this.start) >= this.duration);
    }
    

    function progress_0() {
        local elapsed = ::Math.max_2(0, (this.clock.sceneTime_0() - this.start));
        local t = ((this.duration == 0) ? 1 : ::Math.min_2(1.0, ::jfdiv((elapsed).tofloat(), ((this.duration).tofloat()).tofloat())));
        if (::jcall(this.direction, "equals_1", "Backward")) {
            return (1.0 - t);
        }
        if (::jcall(this.direction, "equals_1", "Both")) {
            return ::Math.min_2((2.0 * t), (2.0 * ((1.0 - t))));
        }
        return t;
    }
    

    function paint_1(graphics) {
        local progress = this.progress_0();
        if ((progress <= 0.0)) {
            return;
        }
        local left = graphics.getClipX_0();
        local top = graphics.getClipY_0();
        local width = graphics.getClipWidth_0();
        local height = graphics.getClipHeight_0();
        if (((width <= 0) || (height <= 0))) {
            return;
        }
        local alpha = (::jcall(this.type_, "equals_1", "Flash") ? ::jint(::Math.round_1((progress * (this.opacity).tofloat()))) : this.opacity);
        if ((alpha == 0)) {
            return;
        }
        local w = (::jcall(this.type_, "equals_1", "Horizontal") ? ::jint(::Math.round_1((progress * (width).tofloat()))) : width);
        local h = (::jcall(this.type_, "equals_1", "Vertical") ? ::jint(::Math.round_1((progress * (height).tofloat()))) : height);
        if (((w == 0) || (h == 0))) {
            return;
        }
        local circle = (::jcall(this.type_, "equals_1", "Circular") && (progress < 1.0));
        local radius = ::jd2i(::Math.ceil_1(((((::Math.hypot_2(width, height) * 0.5) + 1)) * progress)));
        if ((alpha == 255)) {
            local original = graphics.getColor_0();
            local jthrown0 = null;
            try {
                try {
                graphics.setColor_1((::jint(0xff000000) | this.color));
                if (circle) {
                    graphics.fillArc_6(::jint(::jint(left + (width / 2)) - radius), ::jint(::jint(top + (height / 2)) - radius), ::jint(radius * 2), ::jint(radius * 2), 0, 360);
                } else {
                    graphics.fillRect_4(left, top, w, h);
                }
            } catch (jcaught0) {
                throw jcaught0;
            }
            } catch (jfinally0) {
                jthrown0 = jfinally0;
            }
                graphics.setColor_1(original);
            if (jthrown0 != null) throw jthrown0;
            return;
        }
        if ((this.row.len() < w)) {
            this.row = ::jnewarray(w, 0);
        }
        ::Arrays.fill_2(this.row, ((::jint(alpha << (24 & 31))) | this.color));
        for (local y = 0; (y < h); y++) {
            local inset = 0;
            if (circle) {
                local dy = ::jint(y - (height / 2));
                if ((::Math.abs_1(dy) >= radius)) {
                    continue;
                }
                local half = ::jd2i(::Math.sqrt_1((((radius).tofloat() * (radius).tofloat()) - ((dy).tofloat() * (dy).tofloat()))));
                inset = ::Math.max_2(0, ::jint((width / 2) - half));
            }
            graphics.drawRGB_8(this.row, 0, w, ::jint(left + inset), ::jint(top + y), ::jint(w - ::jint(2 * inset)), 1, true);
        }
    }
}


