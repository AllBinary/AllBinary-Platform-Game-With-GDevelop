// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
::GDAbilityBar <- class(::JObject) {
    static jclassname = "GDAbilityBar";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDAbilityBar"];
    slots = null;
    icons = null;
    startX = 0;
    startY = 0;
    stepX = 0;
    stepY = 0;
    size = 0;
    width = 0;
    height = 0;
    stride = 0;
    pixels = null;
    useKeys = false;
    time = 0;

    function initFields_GDAbilityBar() {
        this.slots = ::ArrayList().jinit_ArrayList_0();
        this.icons = ::ArrayList().jinit_ArrayList_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.pixels = ::jnewarray(0, 0);
        ;
        ;
    }
    function staticGet_EMPTY() {
        if (::GDAbilityBar.jclinitstate[0] != 3) {
            ::jclinit(::GDAbilityBar);
            if (!("GDAbilityBar.EMPTY" in ::jstatic)) {
                ::jstatic["GDAbilityBar.EMPTY"] <- null;
                ::jstatic["GDAbilityBar.EMPTY"] <- ::GDAbilityBar().jinit_GDAbilityBar_0();
            }
        }
        return ::jstatic["GDAbilityBar.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDAbilityBar.jclinitstate[0] != 3) ::jclinit(::GDAbilityBar);
        ::jstatic["GDAbilityBar.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDAbilityBar, ["EMPTY"]);
    }
    

    function jinit_GDAbilityBar_0() {
        if (::GDAbilityBar.jclinitstate[0] != 3) ::jclinit(::GDAbilityBar);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDAbilityBar();
        return this;
    }
    

    function jinit_GDAbilityBar_10(atlas, names, width, height, x, y, size, spacing, vertical, keys) {
        if (::GDAbilityBar.jclinitstate[0] != 3) ::jclinit(::GDAbilityBar);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDAbilityBar();
        this.width = width;
        this.height = height;
        this.startX = x;
        this.startY = y;
        this.size = size;
        this.stepX = (vertical ? 0 : ::jint(size + spacing));
        this.stepY = (vertical ? ::jint(size + spacing) : 0);
        this.useKeys = keys;
        foreach (icon in ::jforeach(::jcall(names, "split_1", ","))) {
            this.icons.add_1(icon);
        }
        local image = ::GDWorldImage.load_1(atlas);
        this.stride = image.getWidth_0();
        this.pixels = ::jnewarray((this.stride * image.getHeight_0()), 0);
        image.getRGB_7(this.pixels, 0, this.stride, 0, 0, this.stride, image.getHeight_0());
        return this;
    }
    

    function slot_1(id) {
        foreach (slot in ::jforeach(this.slots)) {
            if (::jcall(slot.id, "equals_1", id)) {
                return slot;
            }
        }
        throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Unknown ability " + id));
    }
    

    function add_6(id, name, icon, key, seconds, maximum) {
        if ((this == ::GDAbilityBar.staticGet_EMPTY())) {
            throw ::IllegalStateException().jinit_IllegalStateException_1("Uninitialized ability bar");
        }
        local found = false;
        foreach (existing in ::jforeach(this.slots)) {
            if (::jcall(existing.id, "equals_1", id)) {
                found = true;
                break;
            }
        }
        local slot = (found ? this.slot_1(id) : ::GDAbilityBar_Slot().jinit_GDAbilityBar_Slot_0());
        slot.id = id;
        slot.name = name;
        slot.key = key;
        slot.icon = ::jcall(this.icons, "indexOf_1", icon);
        if ((slot.icon < 0)) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Missing ability icon " + icon));
        }
        slot.interval = ::Math.max_2(0, ::Math.round_1((seconds * 1000.0)));
        slot.maximum = ::Math.max_2(0, maximum);
        slot.reset_0();
        if (!found) {
            this.slots.add_1(slot);
        }
    }
    

    function reset_0() {
        foreach (item in ::jforeach(this.slots)) {
            item.reset_0();
        }
    }
    

    function lock_2(id, locked) {
        this.slot_1(id).locked = locked;
    }
    

    function highlight_2(id, active) {
        this.slot_1(id).highlighted = active;
    }
    

    function triggered_1(id) {
        return this.slot_1(id).triggered;
    }
    

    function locked_1(id) {
        return this.slot_1(id).locked;
    }
    

    function charges_1(id) {
        return this.slot_1(id).charges;
    }
    

    function count_0() {
        return this.slots.size_0();
    }
    

    function key_1(index) {
        return this.slots.get_1(index).key;
    }
    

    function keys_0() {
        return this.useKeys;
    }
    

    function remaining_1(id) {
        return ::Math.max_2(0, (this.slot_1(id).deadline - this.time));
    }
    

    function begin_1(now) {
        this.time = now;
        foreach (item in ::jforeach(this.slots)) {
            item.advance_1(now);
        }
    }
    

    function input_3(index, held, pressed) {
        local slot = this.slots.get_1(index);
        if ((pressed || ((held && !slot.held)))) {
            slot.trigger_1(this.time);
        }
        slot.held = held;
    }
    

    function at_2(x, y) {
        for (local index = 0; (index < this.slots.size_0()); index++) {
            local dx = ::jint(::jint(x - this.startX) - ::jint(index * this.stepX));
            local dy = ::jint(::jint(y - this.startY) - ::jint(index * this.stepY));
            if (((((dx >= 0) && (dx < this.size)) && (dy >= 0)) && (dy < this.size))) {
                return index;
            }
        }
        return ::jint(-1);
    }
    

    function click_4(x1, y1, x2, y2) {
        local index = this.at_2(x1, y1);
        if (((index >= 0) && (index == this.at_2(x2, y2)))) {
            this.slots.get_1(index).trigger_1(this.time);
        }
    }
    

    function draw_5(graphics, index, x, y, rows) {
        local start = ::jint(this.size - rows);
        if ((rows > 0)) {
            local offset = ::jint(::jint((::jint(::jint(this.height + ::jint((index / 4) * this.size)) + start)) * this.stride) + ::jint((index % 4) * this.size));
            graphics.drawRGB_8(this.pixels, offset, this.stride, x, ::jint(y + start), this.size, rows, true);
        }
    }
    

    function label_5(graphics, value, kind, x, y) {
        local first = ::jint(this.height + ::jint(this.size * (((::jint(this.icons.size_0() + 6)) / 4))));
        for (local i = 0; (i < ::jcall(value, "length_0")); i++) {
            local glyph = ::jcall("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", "indexOf_1", ::Character.toUpperCase_1(::jcall(value, "charAt_1", i)));
            if ((glyph < 0)) {
                continue;
            }
            local offset = ::jint(::jint((::jint(first + ::jint((::jint(kind + (glyph / 10))) * 30))) * this.stride) + ::jint((glyph % 10) * 28));
            graphics.drawRGB_8(this.pixels, offset, this.stride, ::jint(x + ::jint(i * 16)), y, 28, 30, true);
        }
    }
    

    function paint_3(graphics, x, y) {
        graphics.drawRGB_8(this.pixels, 0, this.stride, x, y, this.width, this.height, true);
        for (local index = 0; (index < this.slots.size_0()); index++) {
            local slot = this.slots.get_1(index);
            local left = ::jint(::jint(x + this.startX) + ::jint(index * this.stepX));
            local top = ::jint(::jint(y + this.startY) + ::jint(index * this.stepY));
            this.draw_5(graphics, slot.icon, left, top, this.size);
            if (slot.highlighted) {
                this.draw_5(graphics, ::jint(this.icons.size_0() + 1), left, top, this.size);
            }
            if (slot.locked) {
                this.draw_5(graphics, this.icons.size_0(), left, top, this.size);
            }
            local remaining = ::Math.max_2(0, (slot.deadline - this.time));
            if (((remaining > 0) && (slot.interval > 0))) {
                this.draw_5(graphics, ::jint(this.icons.size_0() + 2), left, top, ::jint(::Math.min_2(this.size, ((remaining * this.size) / slot.interval))));
                this.label_5(graphics, ::Long.toString_1((((remaining + 999)) / 1000)), 5, ::jint(::jint(left + (this.size / 2)) - 14), ::jint(::jint(top + (this.size / 2)) - 12));
            }
            if (this.useKeys) {
                this.label_5(graphics, slot.key, 0, left, ::jint(top - 3));
            }
            if ((slot.maximum > 0)) {
                this.label_5(graphics, ::Integer.toString_1(slot.charges), 4, ::jint(::jint(left + this.size) - 29), ::jint(::jint(top + this.size) - 31));
            }
        }
    }
}

::GDAbilityBar_Slot <- class(::JObject) {
    static jclassname = "GDAbilityBar_Slot";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    id = null;
    name = null;
    key = null;
    icon = 0;
    interval = 0;
    deadline = 0;
    maximum = 0;
    charges = 0;
    locked = false;
    highlighted = false;
    triggered = false;
    held = false;

    function initFields_GDAbilityBar_Slot() {
            this.id = "";
            this.name = "";
            this.key = "";
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
    }

    function jinit_GDAbilityBar_Slot_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDAbilityBar_Slot();
        return this;
    }
        

        function reset_0() {
            this.deadline = 0;
            this.charges = this.maximum;
        }
        

        function advance_1(now) {
            this.triggered = false;
            if (((this.deadline == 0) || (this.deadline > now))) {
                return;
            }
            if (((this.maximum > 0) && (this.charges < this.maximum))) {
                this.charges += (this.charges != 2147483647 ? 1 : -4294967295);
            }
            this.deadline = ((this.charges < this.maximum) ? (now + this.interval) : 0);
        }
        

        function trigger_1(now) {
            if (((this.locked || this.triggered) || (((this.maximum == 0) ? (this.deadline > now) : (this.charges == 0))))) {
                return;
            }
            if ((this.maximum > 0)) {
                this.charges -= (this.charges != -2147483648 ? 1 : -4294967295);
            }
            if (((this.interval > 0) && (this.deadline == 0))) {
                this.deadline = (now + this.interval);
            }
            this.triggered = true;
        }
}


