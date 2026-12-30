// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
::GDUpgradePicker <- class(::JObject) {
    static jclassname = "GDUpgradePicker";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDUpgradePicker"];
    cards = null;
    originalTitle = null;
    originalSubtitle = null;
    originalRerollText = null;
    originalCount = 0;
    spacing = 0;
    pause = false;
    darken = false;
    escape = false;
    lastFrame = 0;
    pickedFrame = 0;
    rerollFrame = 0;
    picked = null;
    focused = 0;
    bounds = null;
    opened = false;
    previousScale = 0.0;
    title = null;
    subtitle = null;
    rerollText = null;
    rerolls = 0;

    function initFields_GDUpgradePicker() {
        this.cards = ::ArrayList().jinit_ArrayList_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.lastFrame = ::jint(-1);
        this.pickedFrame = ::jint(-1);
        this.rerollFrame = ::jint(-1);
        this.picked = "";
        ;
        this.bounds = ::jnewarray(0, 0);
        ;
        this.previousScale = 1.0;
        ;
        ;
        ;
        ;
    }
    function staticGet_EMPTY() {
        if (::GDUpgradePicker.jclinitstate[0] != 3) {
            ::jclinit(::GDUpgradePicker);
            if (!("GDUpgradePicker.EMPTY" in ::jstatic)) {
                ::jstatic["GDUpgradePicker.EMPTY"] <- null;
                ::jstatic["GDUpgradePicker.EMPTY"] <- ::GDUpgradePicker().jinit_GDUpgradePicker_8("", "", "", 0, 0, false, false, false);
            }
        }
        return ::jstatic["GDUpgradePicker.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDUpgradePicker.jclinitstate[0] != 3) ::jclinit(::GDUpgradePicker);
        ::jstatic["GDUpgradePicker.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDUpgradePicker, ["EMPTY"]);
    }
    

    function jinit_GDUpgradePicker_8(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape) {
        if (::GDUpgradePicker.jclinitstate[0] != 3) ::jclinit(::GDUpgradePicker);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDUpgradePicker();
        this.originalTitle = title;
        this.originalSubtitle = subtitle;
        this.originalRerollText = rerollText;
        this.originalCount = ::Math.max_2(0, rerolls);
        this.spacing = ::Math.max_2(0, spacing);
        this.pause = pause;
        this.darken = darken;
        this.escape = escape;
        this.reset_0();
        return this;
    }
    

    function reset_0() {
        this.clear_0();
        this.title = this.originalTitle;
        this.subtitle = this.originalSubtitle;
        this.rerollText = this.originalRerollText;
        this.rerolls = this.originalCount;
        this.opened = false;
        this.lastFrame = ::jint(-1);
        this.pickedFrame = ::jint(-1);
        this.rerollFrame = ::jint(-1);
        this.picked = "";
    }
    

    function clear_0() {
        this.cards.clear_0();
        this.focused = 0;
        this.bounds = ::jnewarray(0, 0);
    }
    

    function add_7(id, title, description, icon, rarity, badge, stat) {
        this.cards.add_1(::GDUpgradePicker_Card().jinit_GDUpgradePicker_Card_7(id, title, description, icon, rarity, badge, stat));
    }
    

    function count_0() {
        return this.cards.size_0();
    }
    

    function isOpen_0() {
        return this.opened;
    }
    

    function rerolled_1(frame) {
        return (this.rerollFrame == frame);
    }
    

    function wasPicked_1(frame) {
        return (this.pickedFrame == frame);
    }
    

    function picked_2(frame, id) {
        return (this.wasPicked_1(frame) && ::jcall(this.picked, "equals_1", id));
    }
    

    function open_1(state) {
        if ((!this.opened && this.pause)) {
            this.previousScale = state.timeScale;
            state.timeScale = 0.0;
        }
        this.opened = true;
        this.lastFrame = state.frameIndex_0();
        this.focused = 0;
    }
    

    function close_1(state) {
        if ((this.opened && this.pause)) {
            state.timeScale = this.previousScale;
        }
        this.opened = false;
    }
    

    function layout_2(width, height) {
        local count = this.cards.size_0();
        local length = ::jint(2 + ::jint(4 * (::jint(count + 1))));
        if ((((this.bounds.len() == length) && (this.bounds[0] == width)) && (this.bounds[1] == height))) {
            return;
        }
        this.bounds = ::jnewarray(length, 0);
        this.bounds[0] = width;
        this.bounds[1] = height;
        local gap = ::Math.min_2(this.spacing, ::jint(width / (::jint(3 * (::jint(count + 1))))));
        local cardWidth = ((::jint(width - ::jint((::jint(count + 1)) * gap))) / ::Math.max_2(1, count));
        for (local i = 0; (i < count); i++) {
            local start = ::jint(2 + ::jint(4 * i));
            this.bounds[start] = ::jint(gap + ::jint(i * (::jint(cardWidth + gap))));
            this.bounds[::jint(start + 1)] = (height / 5);
            this.bounds[::jint(start + 2)] = cardWidth;
            this.bounds[::jint(start + 3)] = (::jint(height * 3) / 5);
        }
        this.bounds[::jint(length - 4)] = (width / 3);
        this.bounds[::jint(length - 3)] = (::jint(height * 5) / 6);
        this.bounds[::jint(length - 2)] = (width / 3);
        this.bounds[::jint(length - 1)] = (height / 8);
    }
    

    function input_2(state, layer) {
        local frame = state.frameIndex_0();
        if ((((!this.opened || (this.lastFrame == frame)) || ::jcall(this.cards, "isEmpty_0")) || !layer.isVisible_0())) {
            return;
        }
        this.lastFrame = frame;
        this.layout_2(layer.gdObject.width, layer.gdObject.height);
        local hit = state.titleHit_2(layer, this.bounds);
        local count = this.cards.size_0();
        if ((this.escape && state.justPressed_1("Escape"))) {
            this.close_1(state);
            return;
        }
        local selection = hit;
        if ((selection < 0)) {
            for (local i = 0; (i < ::Math.min_2(4, count)); i++) {
                if (state.justPressed_1(("Num" + ::jstr((::jint(i + 1)))))) {
                    selection = i;
                    break;
                }
            }
        }
        if (((this.rerolls > 0) && (((hit == count) || (((selection < 0) && state.justPressed_1("r"))))))) {
            this.rerolls -= (this.rerolls != -2147483648 ? 1 : -4294967295);
            this.rerollFrame = frame;
            return;
        }
        if ((selection < 0)) {
            if ((state.justPressed_1("Right") || state.justPressed_1("d"))) {
                this.focused = ((::jint(this.focused + 1)) % count);
            } else if ((state.justPressed_1("Left") || state.justPressed_1("a"))) {
                this.focused = ((::jint(::jint(this.focused + count) - 1)) % count);
            }
            if ((state.justPressed_1("Space") || state.justPressed_1("Return"))) {
                selection = this.focused;
            }
        }
        if (((selection >= 0) && (selection < count))) {
            this.picked = this.cards.get_1(selection).id;
            this.pickedFrame = frame;
            this.close_1(state);
        }
    }
    

    function description_5(graphics, text, center, y, width) {
        if (::GDUpgradePicker.jclinitstate[0] != 3) ::jclinit(::GDUpgradePicker);
        local font = graphics.getFont_0();
        local start = 0;
        for (local row = 0; ((row < 3) && (start < ::jcall(text, "length_0"))); row++) {
            local end = ::jcall(text, "length_0");
            while (((end > ::jint(start + 1)) && (font.stringWidth_1(::jcall(text, "substring_2", start, end)) > width))) {
                end -= (end != -2147483648 ? 1 : -4294967295);
            }
            if ((end < ::jcall(text, "length_0"))) {
                local space = ::jcall(text, "lastIndexOf_2", ' ', end);
                if ((space > start)) {
                    end = space;
                }
            }
            ::GDSettingsDialog.center_4(graphics, ::jcall(text, "substring_2", start, end), center, ::jint(y + ::jint(row * font.getHeight_0())));
            start = end;
            while (((start < ::jcall(text, "length_0")) && (::jcall(text, "charAt_1", start) == ' '))) {
                start += (start != 2147483647 ? 1 : -4294967295);
            }
        }
    }
    

    function paint_5(graphics, x, y, width, height) {
        if (((!this.opened || (width <= 0)) || (height <= 0))) {
            return;
        }
        this.layout_2(width, height);
        local font = graphics.getFont_0();
        local color = graphics.getColor_0();
        local jthrown0 = null;
        try {
            try {
            if (this.darken) {
                ::GDSettingsDialog.box_6(graphics, x, y, width, height, 0x141a30);
            }
            graphics.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_BOLD(), ::Math.max_2(12, (height / 16))));
            ::GDSettingsDialog.center_4(graphics, this.title, ::jint(x + (width / 2)), ::jint(y + (height / 15)));
            local regular = ::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_PLAIN(), ::Math.max_2(10, (height / 30)));
            graphics.setFont_1(regular);
            ::GDSettingsDialog.center_4(graphics, this.subtitle, ::jint(x + (width / 2)), ::jint(y + (height / 7)));
            for (local i = 0; (i < this.cards.size_0()); i++) {
                local card = this.cards.get_1(i);
                local offset = ::jint(2 + ::jint(4 * i));
                local left = ::jint(x + this.bounds[offset]);
                local top = ::jint(y + this.bounds[::jint(offset + 1)]);
                local w = this.bounds[::jint(offset + 2)];
                local h = this.bounds[::jint(offset + 3)];
                local center = ::jint(left + (w / 2));
                ::GDSettingsDialog.box_6(graphics, left, top, w, h, ((i == this.focused) ? 0xffffff : card.color_0()));
                ::GDSettingsDialog.box_6(graphics, ::jint(left + 4), ::jint(top + 4), ::jint(w - 8), ::jint(h - 8), ((i == this.focused) ? 0x394575 : 0x283253));
                ::GDSettingsDialog.text_5(graphics, ((::jstr((::jint(i + 1))) + "  ") + ::jstr(card.rarity)), ::jint(left + 14), ::jint(top + (h / 10)), card.color_0());
                ::GDSettingsDialog.center_4(graphics, card.badge, center, ::jint(top + (h / 4)));
                graphics.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_BOLD(), ::Math.max_2(11, ::Math.min_2((w / 10), (h / 13)))));
                ::GDSettingsDialog.center_4(graphics, card.title, center, ::jint(top + (::jint(h * 2) / 5)));
                graphics.setFont_1(regular);
                ::GDUpgradePicker.description_5(graphics, card.description, center, ::jint(top + (::jint(h * 11) / 20)), ::jint(w - 26));
                ::GDSettingsDialog.center_4(graphics, card.stat, center, ::jint(top + (::jint(h * 7) / 8)));
            }
            local button = ::jint(this.bounds.len() - 4);
            ::GDSettingsDialog.box_6(graphics, ::jint(x + this.bounds[button]), ::jint(y + this.bounds[::jint(button + 1)]), this.bounds[::jint(button + 2)], this.bounds[::jint(button + 3)], ((this.rerolls > 0) ? 0x395d90 : 0x3e4353));
            ::GDSettingsDialog.center_4(graphics, (((this.rerollText + " (") + ::jstr(this.rerolls)) + ")"), ::jint(x + (width / 2)), ::jint(::jint(y + this.bounds[::jint(button + 1)]) + (this.bounds[::jint(button + 3)] / 2)));
        } catch (jcaught0) {
            throw jcaught0;
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            graphics.setFont_1(font);
            graphics.setColor_1(color);
        if (jthrown0 != null) throw jthrown0;
    }
}

::GDUpgradePicker_Card <- class(::JObject) {
    static jclassname = "GDUpgradePicker_Card";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    id = null;
    title = null;
    description = null;
    icon = null;
    rarity = null;
    badge = null;
    stat = null;

    function initFields_GDUpgradePicker_Card() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDUpgradePicker_Card_7(id, title, description, icon, rarity, badge, stat) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDUpgradePicker_Card();
            this.id = id;
            this.title = title;
            this.description = description;
            this.icon = icon;
            this.rarity = rarity;
            this.badge = badge;
            this.stat = stat;
            return this;
        }
        

        function color_0() {
            if (::jcall("Legendary", "equalsIgnoreCase_1", this.rarity)) {
                return 0xffbd42;
            }
            if (::jcall("Epic", "equalsIgnoreCase_1", this.rarity)) {
                return 0xc48aff;
            }
            if (::jcall("Rare", "equalsIgnoreCase_1", this.rarity)) {
                return 0x61c9ff;
            }
            return 0x7be3b2;
        }
}


