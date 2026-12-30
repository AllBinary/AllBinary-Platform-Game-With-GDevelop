// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Local weapon HUD. The firing behavior remains the source of ammunition counts. 
::GDWeaponHud <- class(::JObject) {
    static jclassname = "GDWeaponHud";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDWeaponHud"];
    slots = null;
    hotkeys = false;
    width = 0;
    height = 0;
    bounds = null;
    selected = 0;
    changedFrame = 0;
    lastInput = 0;
    flashUntil = 0;
    flashColor = 0;
    remaining = 0.0;
    duration = 0.0;

    function initFields_GDWeaponHud() {
        this.slots = ::ArrayList().jinit_ArrayList_0();
        ;
        ;
        ;
        this.bounds = ::jnewarray(2, 0);
        ;
        this.changedFrame = ::jint(-1);
        this.lastInput = ::jint(-1);
        ;
        ;
        ;
        ;
    }
    function staticGet_EMPTY() {
        if (::GDWeaponHud.jclinitstate[0] != 3) {
            ::jclinit(::GDWeaponHud);
            if (!("GDWeaponHud.EMPTY" in ::jstatic)) {
                ::jstatic["GDWeaponHud.EMPTY"] <- null;
                ::jstatic["GDWeaponHud.EMPTY"] <- ::GDWeaponHud().jinit_GDWeaponHud_3(0, 0, false);
            }
        }
        return ::jstatic["GDWeaponHud.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDWeaponHud.jclinitstate[0] != 3) ::jclinit(::GDWeaponHud);
        ::jstatic["GDWeaponHud.EMPTY"] <- value;
        return value;
    };
    function staticGet_PANEL() {
        if (!("GDWeaponHud.PANEL" in ::jstatic)) ::jstatic["GDWeaponHud.PANEL"] <- 0x142231;
        return ::jstatic["GDWeaponHud.PANEL"];
    }
    function staticSet_PANEL(value) {
        if (::GDWeaponHud.jclinitstate[0] != 3) ::jclinit(::GDWeaponHud);
        ::jstatic["GDWeaponHud.PANEL"] <- value;
        return value;
    };
    function staticGet_TEXT() {
        if (!("GDWeaponHud.TEXT" in ::jstatic)) ::jstatic["GDWeaponHud.TEXT"] <- 0xf3f6ff;
        return ::jstatic["GDWeaponHud.TEXT"];
    }
    function staticSet_TEXT(value) {
        if (::GDWeaponHud.jclinitstate[0] != 3) ::jclinit(::GDWeaponHud);
        ::jstatic["GDWeaponHud.TEXT"] <- value;
        return value;
    };
    function staticGet_ACTIVE() {
        if (!("GDWeaponHud.ACTIVE" in ::jstatic)) ::jstatic["GDWeaponHud.ACTIVE"] <- 0x52dcff;
        return ::jstatic["GDWeaponHud.ACTIVE"];
    }
    function staticSet_ACTIVE(value) {
        if (::GDWeaponHud.jclinitstate[0] != 3) ::jclinit(::GDWeaponHud);
        ::jstatic["GDWeaponHud.ACTIVE"] <- value;
        return value;
    };
    function staticGet_LOW() {
        if (!("GDWeaponHud.LOW" in ::jstatic)) ::jstatic["GDWeaponHud.LOW"] <- 0xff9455;
        return ::jstatic["GDWeaponHud.LOW"];
    }
    function staticSet_LOW(value) {
        if (::GDWeaponHud.jclinitstate[0] != 3) ::jclinit(::GDWeaponHud);
        ::jstatic["GDWeaponHud.LOW"] <- value;
        return value;
    };
    function staticGet_DISABLED() {
        if (!("GDWeaponHud.DISABLED" in ::jstatic)) ::jstatic["GDWeaponHud.DISABLED"] <- 0x405063;
        return ::jstatic["GDWeaponHud.DISABLED"];
    }
    function staticSet_DISABLED(value) {
        if (::GDWeaponHud.jclinitstate[0] != 3) ::jclinit(::GDWeaponHud);
        ::jstatic["GDWeaponHud.DISABLED"] <- value;
        return value;
    };
    function staticGet_FLASH_MILLIS() {
        if (!("GDWeaponHud.FLASH_MILLIS" in ::jstatic)) ::jstatic["GDWeaponHud.FLASH_MILLIS"] <- 120;
        return ::jstatic["GDWeaponHud.FLASH_MILLIS"];
    }
    function staticSet_FLASH_MILLIS(value) {
        if (::GDWeaponHud.jclinitstate[0] != 3) ::jclinit(::GDWeaponHud);
        ::jstatic["GDWeaponHud.FLASH_MILLIS"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDWeaponHud, ["EMPTY", "PANEL", "TEXT", "ACTIVE", "LOW", "DISABLED", "FLASH_MILLIS"]);
    }
    

    function jinit_GDWeaponHud_3(width, height, hotkeys) {
        if (::GDWeaponHud.jclinitstate[0] != 3) ::jclinit(::GDWeaponHud);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDWeaponHud();
        this.width = width;
        this.height = height;
        this.hotkeys = hotkeys;
        return this;
    }
    

    function setSlot_6(index, name, magazine, capacity, reserve, locked) {
        if (((index < 1) || (index > 64))) {
            return;
        }
        while ((this.slots.size_0() < index)) {
            this.slots.add_1(::GDWeaponHud_Slot().jinit_GDWeaponHud_Slot_0());
        }
        local slot = this.slots.get_1(::jint(index - 1));
        slot.name = name;
        slot.locked = locked;
        ::GDWeaponHud.ammo_4(slot, magazine, capacity, reserve);
        if (((this.selected == 0) && !locked)) {
            this.selected = index;
        }
        this.bounds = ::jnewarray(::jint(2 + ::jint(this.slots.size_0() * 4)), 0);
        local step = ::jint(this.width / this.slots.size_0());
        for (local i = 0; (i < this.slots.size_0()); i++) {
            local at = ::jint(2 + ::jint(4 * i));
            this.bounds[at] = ::jint(step * i);
            this.bounds[::jint(at + 1)] = (::jint(this.height * 2) / 3);
            this.bounds[::jint(at + 2)] = ::jint(step - 2);
            this.bounds[::jint(at + 3)] = (this.height / 3);
        }
    }
    

    function ammo_4(slot, magazine, capacity, reserve) {
        if (::GDWeaponHud.jclinitstate[0] != 3) ::jclinit(::GDWeaponHud);
        slot.capacity = ::Math.max_2(1, capacity);
        slot.magazine = ::Math.min_2(slot.capacity, magazine);
        slot.reserve = reserve;
    }
    

    function select_2(index, frame) {
        if (((((index < 1) || (index > this.slots.size_0())) || (this.selected == index)) || this.slots.get_1(::jint(index - 1)).locked)) {
            return;
        }
        this.selected = index;
        this.changedFrame = frame;
    }
    

    function selected_0() {
        return this.selected;
    }
    

    function changed_2(state, layer) {
        local frame = state.frameIndex_0();
        if (((this.lastInput != frame) && state.layerVisible_1(layer.gdObject.gdLayerName))) {
            this.lastInput = frame;
            local hit = state.titleHit_2(layer, this.bounds);
            if ((hit >= 0)) {
                this.select_2(::jint(hit + 1), frame);
            } else if (this.hotkeys) {
                if ((state.justPressed_1("q") && !::jcall(this.slots, "isEmpty_0"))) {
                    this.select_2(::jint((this.selected % this.slots.size_0()) + 1), frame);
                }
                for (local i = 1; (i <= this.slots.size_0()); i += (i != 2147483647 ? 1 : -4294967295)) {
                    if (state.justPressed_1(("Num" + ::jstr(i)))) {
                        this.select_2(i, frame);
                    }
                }
            }
        }
        return (this.changedFrame == frame);
    }
    

    function ammo_3(magazine, capacity, reserve) {
        if ((this.selected > 0)) {
            ::GDWeaponHud.ammo_4(this.slots.get_1(::jint(this.selected - 1)), magazine, capacity, reserve);
        }
    }
    

    function reload_2(remaining, duration) {
        this.remaining = ::Math.max_2(0, remaining);
        this.duration = ::Math.max_2(0, duration);
    }
    

    function flash_2(now, empty) {
        this.flashUntil = (now + ::GDWeaponHud.staticGet_FLASH_MILLIS());
        this.flashColor = (empty ? ::GDWeaponHud.staticGet_LOW() : ::GDWeaponHud.staticGet_TEXT());
    }
    

    function paint_4(graphics, x, y, now) {
        if ((this.selected == 0)) {
            return;
        }
        local slot = this.slots.get_1(::jint(this.selected - 1));
        local color = graphics.getColor_0();
        local accent = ((now < this.flashUntil) ? this.flashColor : (((slot.magazine >= 0) && ((slot.magazine * 4) <= slot.capacity)) ? ::GDWeaponHud.staticGet_LOW() : ::GDWeaponHud.staticGet_ACTIVE()));
        ::GDSettingsDialog.box_6(graphics, x, y, this.width, this.height, ::GDWeaponHud.staticGet_PANEL());
        local label = ((slot.magazine < 0) ? "Unlimited" : ((::jstr(slot.magazine) + " / ") + ::jstr((((slot.reserve < 0) ? "Unlimited" : slot.reserve)))));
        ::GDSettingsDialog.text_5(graphics, slot.name, ::jint(x + 8), ::jint(y + (this.height / 6)), ::GDWeaponHud.staticGet_TEXT());
        ::GDSettingsDialog.text_5(graphics, label, ::jint(x + 8), ::jint(y + (::jint(this.height * 2) / 5)), accent);
        local fill = (((this.remaining > 0.0) && (this.duration > 0.0)) ? ::Math.max_2(0, (1.0 - (this.duration != 0 ? this.remaining / this.duration : ::jfdiv(this.remaining, this.duration)))) : ((slot.magazine < 0) ? 1 : (slot.capacity != 0 ? (slot.magazine).tofloat() / slot.capacity : ::jfdiv((slot.magazine).tofloat(), slot.capacity))));
        graphics.setColor_1((::jint(0xff000000) | accent));
        graphics.fillRect_4(::jint(x + 8), ::jint(y + (::jint(this.height * 11) / 20)), ::jd2i(((((::jint(this.width - 16))).tofloat() * fill))), 4);
        for (local i = 0; (i < this.slots.size_0()); i++) {
            local at = ::jint(2 + ::jint(4 * i));
            local left = ::jint(x + this.bounds[at]);
            local top = ::jint(y + this.bounds[::jint(at + 1)]);
            local w = this.bounds[::jint(at + 2)];
            local h = this.bounds[::jint(at + 3)];
            ::GDSettingsDialog.box_6(graphics, left, top, w, h, ((this.selected == ::jint(i + 1)) ? accent : ::GDWeaponHud.staticGet_DISABLED()));
            ::GDSettingsDialog.text_5(graphics, (this.slots.get_1(i).locked ? "-" : ::Integer.toString_1(::jint(i + 1))), ::jint(::jint(left + (w / 2)) - 4), ::jint(top + (h / 2)), ((this.selected == ::jint(i + 1)) ? ::GDWeaponHud.staticGet_PANEL() : ::GDWeaponHud.staticGet_TEXT()));
        }
        graphics.setColor_1(color);
    }
}

::GDWeaponHud_Slot <- class(::JObject) {
    static jclassname = "GDWeaponHud_Slot";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    name = null;
    magazine = 0;
    capacity = 0;
    reserve = 0;
    locked = false;

    function initFields_GDWeaponHud_Slot() {
            this.name = "";
            ;
            ;
            ;
            ;
    }

    function jinit_GDWeaponHud_Slot_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDWeaponHud_Slot();
        return this;
    }
}


