// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Original dialog bounds and labels, shared settings by storage name. 
::GDSettingsDialog <- class(::JObject) {
    static jclassname = "GDSettingsDialog";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDSettingsDialog"];
    pause = false;
    freeze_ = false;
    save = false;
    closeOnEscape = false;
    title = null;
    storage = null;
    resetLabel = null;
    bounds = null;
    buttons = null;
    rows = null;
    categories = null;
    page = 0;
    selection = 0;
    first = 0;
    previousScale = 0.0;
    lastInput = 0;
    changed = 0;
    moved = 0;
    closed = 0;
    clicked = null;

    function initFields_GDSettingsDialog() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.rows = ::ArrayList().jinit_ArrayList_0();
        this.categories = ::ArrayList().jinit_ArrayList_0();
        ;
        ;
        ;
        this.previousScale = 1.0;
        this.lastInput = ::jint(-1);
        this.changed = ::jint(-1);
        this.moved = ::jint(-1);
        this.closed = ::jint(-1);
        this.clicked = "";
    }
    function staticGet_EMPTY() {
        if (::GDSettingsDialog.jclinitstate[0] != 3) {
            ::jclinit(::GDSettingsDialog);
            if (!("GDSettingsDialog.EMPTY" in ::jstatic)) {
                ::jstatic["GDSettingsDialog.EMPTY"] <- null;
                ::jstatic["GDSettingsDialog.EMPTY"] <- ::GDSettingsDialog().jinit_GDSettingsDialog_9(false, false, false, false, "", "", "", ::jnewarray(0, 0), ::jnewarray(0, null));
            }
        }
        return ::jstatic["GDSettingsDialog.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDSettingsDialog.jclinitstate[0] != 3) ::jclinit(::GDSettingsDialog);
        ::jstatic["GDSettingsDialog.EMPTY"] <- value;
        return value;
    };
    function staticGet_SLIDER() {
        if (!("GDSettingsDialog.SLIDER" in ::jstatic)) ::jstatic["GDSettingsDialog.SLIDER"] <- 0;
        return ::jstatic["GDSettingsDialog.SLIDER"];
    }
    function staticSet_SLIDER(value) {
        if (::GDSettingsDialog.jclinitstate[0] != 3) ::jclinit(::GDSettingsDialog);
        ::jstatic["GDSettingsDialog.SLIDER"] <- value;
        return value;
    };
    function staticGet_TOGGLE() {
        if (!("GDSettingsDialog.TOGGLE" in ::jstatic)) ::jstatic["GDSettingsDialog.TOGGLE"] <- 1;
        return ::jstatic["GDSettingsDialog.TOGGLE"];
    }
    function staticSet_TOGGLE(value) {
        if (::GDSettingsDialog.jclinitstate[0] != 3) ::jclinit(::GDSettingsDialog);
        ::jstatic["GDSettingsDialog.TOGGLE"] <- value;
        return value;
    };
    function staticGet_CHOICE() {
        if (!("GDSettingsDialog.CHOICE" in ::jstatic)) ::jstatic["GDSettingsDialog.CHOICE"] <- 2;
        return ::jstatic["GDSettingsDialog.CHOICE"];
    }
    function staticSet_CHOICE(value) {
        if (::GDSettingsDialog.jclinitstate[0] != 3) ::jclinit(::GDSettingsDialog);
        ::jstatic["GDSettingsDialog.CHOICE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDSettingsDialog, ["EMPTY", "SLIDER", "TOGGLE", "CHOICE"]);
    }
    

    function jinit_GDSettingsDialog_9(pause, freeze_, save, closeOnEscape, title, storage, resetLabel, bounds, buttons) {
        if (::GDSettingsDialog.jclinitstate[0] != 3) ::jclinit(::GDSettingsDialog);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDSettingsDialog();
        this.pause = pause;
        this.freeze_ = freeze_;
        this.save = save;
        this.closeOnEscape = closeOnEscape;
        this.title = title;
        this.storage = storage;
        this.resetLabel = resetLabel;
        this.bounds = bounds;
        this.buttons = buttons;
        return this;
    }
    

    function add_4(state, item, caption, category) {
        foreach (row in ::jforeach(this.rows)) {
            if (::jcall(row.item.id, "equals_1", item.id)) {
                return;
            }
        }
        local shared = state.dialogs.register_3(state, this, item);
        this.rows.add_1(::GDSettingsDialog_Row().jinit_GDSettingsDialog_Row_3(shared, caption, category));
        if (!::jcall(this.categories, "contains_1", category)) {
            this.categories.add_1(category);
        }
    }
    

    function slider_9(state, id, label, low, high, initial, step, suffix, group) {
        this.add_4(state, ::GDSettingsDialog_Item().jinit_GDSettingsDialog_Item_8(::GDSettingsDialog.staticGet_SLIDER(), id, low, high, step, initial, ::jnewarray(0, null), suffix), label, group);
    }
    

    function toggle_5(state, id, label, on, group) {
        this.add_4(state, ::GDSettingsDialog_Item().jinit_GDSettingsDialog_Item_8(::GDSettingsDialog.staticGet_TOGGLE(), id, 0, 1, 1, (on ? 1 : 0), ::jnewarray(0, null), ""), label, group);
    }
    

    function choice_6(state, id, label, values, initial, group) {
        local options = ::jcall(values, "split_1", ",");
        this.add_4(state, ::GDSettingsDialog_Item().jinit_GDSettingsDialog_Item_8(::GDSettingsDialog.staticGet_CHOICE(), id, 0, ::jint(options.len() - 1), 1, initial, options, ""), label, group);
    }
    

    function describe_2(id, text) {
        foreach (row in ::jforeach(this.rows)) {
            if (::jcall(row.item.id, "equals_1", id)) {
                row.description = text;
            }
        }
    }
    

    function reset_1(layer) {
        this.rows.clear_0();
        this.categories.clear_0();
        this.lastInput = ::jint(-1);
        this.closed = ::jint(-1);
        this.moved = ::jint(-1);
        this.changed = ::jint(-1);
        this.clicked = "";
        layer.setVisible_1(false);
    }
    

    function open_2(state, layer) {
        if ((!layer.isVisible_0() && this.freeze_)) {
            this.previousScale = state.timeScale;
            state.timeScale = 0.0;
        }
        if (!this.pause) {
            state.dialogs.active = this.storage;
        }
        this.page = 0;
        this.selection = 0;
        this.first = 0;
        this.lastInput = state.frameIndex_0();
        this.closed = ::jint(-1);
        this.clicked = "";
        layer.setVisible_1(true);
    }
    

    function close_2(state, layer) {
        if (this.freeze_) {
            state.timeScale = this.previousScale;
        }
        this.closed = state.frameIndex_0();
        layer.setVisible_1(false);
    }
    

    function page_0() {
        return this.page;
    }
    

    function rowCount_0() {
        return this.rows.size_0();
    }
    

    function wasClosed_1(frame) {
        return (this.closed == frame);
    }
    

    function moved_1(frame) {
        return (this.moved == frame);
    }
    

    function changed_1(frame) {
        return (this.changed == frame);
    }
    

    function clicked_1(name) {
        return (!::jcall(name, "isEmpty_0") && ::jcall(this.clicked, "equalsIgnoreCase_1", name));
    }
    

    function count_0() {
        if (this.pause) {
            return this.buttons.len();
        }
        if (::jcall(this.categories, "isEmpty_0")) {
            return 0;
        }
        local count = 0;
        local category = this.categories.get_1(this.page);
        foreach (row in ::jforeach(this.rows)) {
            if (::jcall(row.category, "equals_1", category)) {
                count += (count != 2147483647 ? 1 : -4294967295);
            }
        }
        return count;
    }
    

    function row_1(index) {
        local category = this.categories.get_1(this.page);
        local current = 0;
        foreach (row in ::jforeach(this.rows)) {
            if ((::jcall(row.category, "equals_1", category) && ((current++ == 2147483647 ? (current -= 4294967296) + 4294967295 : current - 1) == index))) {
                return row;
            }
        }
        throw ::IndexOutOfBoundsException().jinit_IndexOutOfBoundsException_1(("Settings row " + ::jstr(index)));
    }
    

    function capacity_0() {
        if (this.pause) {
            return this.buttons.len();
        }
        return ::Math.max_2(1, ::jint((::jint(this.bounds[22] + this.bounds[2])) / (::jint(this.bounds[6] + this.bounds[2]))));
    }
    

    function top_1(index) {
        return ::jint(this.bounds[4] + ::jint((::jint(index - this.first)) * (::jint(this.bounds[6] + this.bounds[2]))));
    }
    

    function contains_4(bounds, offset, x, y) {
        if (::GDSettingsDialog.jclinitstate[0] != 3) ::jclinit(::GDSettingsDialog);
        return ((((x >= bounds[offset]) && (y >= bounds[::jint(offset + 1)])) && (x < ::jint(bounds[offset] + bounds[::jint(offset + 2)]))) && (y < ::jint(bounds[::jint(offset + 1)] + bounds[::jint(offset + 3)])));
    }
    

    function adjust_3(state, item, desired) {
        local previous = item.value;
        item.assign_1(desired);
        if ((previous != item.value)) {
            this.changed = state.frameIndex_0();
            state.dialogs.write_3(state, this, item);
        }
    }
    

    function select_2(state, index) {
        if ((this.selection != index)) {
            this.moved = state.frameIndex_0();
        }
        this.selection = index;
        this.first = ::Math.max_2(0, ::Math.min_2(this.first, index));
        if ((index >= ::jint(this.first + this.capacity_0()))) {
            this.first = ::jint(::jint(index - this.capacity_0()) + 1);
        }
    }
    

    function input_2(state, layer) {
        local frame = state.frameIndex_0();
        if ((this.lastInput == frame)) {
            return;
        }
        this.lastInput = frame;
        this.clicked = "";
        if (!layer.isVisible_0()) {
            return;
        }
        local px = state.dialogCoordinate_2(layer, true);
        local py = state.dialogCoordinate_2(layer, false);
        if ((((this.closeOnEscape && state.justPressed_1("Escape"))) || ((!this.pause && ::GDSettingsDialog.contains_4(this.bounds, 11, px, py))))) {
            this.close_2(state, layer);
            return;
        }
        if (!this.pause) {
            if (::GDSettingsDialog.contains_4(this.bounds, 15, px, py)) {
                foreach (row in ::jforeach(this.rows)) {
                    this.adjust_3(state, row.item, row.item.initial);
                }
                return;
            }
            if (((((this.categories.size_0() > 1) && (py >= this.bounds[8])) && (py < ::jint(this.bounds[8] + this.bounds[10]))) && (px >= this.bounds[7]))) {
                local requested = ::jint((::jint(px - this.bounds[7])) / (::jint(this.bounds[9] + this.bounds[2])));
                if (((requested < this.categories.size_0()) && (requested != this.page))) {
                    this.page = requested;
                    this.first = 0;
                    this.selection = 0;
                    this.moved = frame;
                }
                return;
            }
        }
        local count = this.count_0();
        if ((count == 0)) {
            return;
        }
        if ((state.justPressed_1("Up") || state.justPressed_1("w"))) {
            this.select_2(state, ((::jint(::jint(this.selection + count) - 1)) % count));
        }
        if ((state.justPressed_1("Down") || state.justPressed_1("s"))) {
            this.select_2(state, ((::jint(this.selection + 1)) % count));
        }
        local left = this.bounds[3];
        local width = this.bounds[5];
        local hit = false;
        if (((px >= left) && (px < ::jint(left + width)))) {
            for (local i = this.first; (i < ::Math.min_2(count, ::jint(this.first + this.capacity_0()))); i++) {
                if (((py >= this.top_1(i)) && (py < ::jint(this.top_1(i) + this.bounds[6])))) {
                    this.select_2(state, i);
                    hit = true;
                    break;
                }
            }
        }
        local confirm = (state.justPressed_1("Return") || state.justPressed_1("Space"));
        if (this.pause) {
            if ((hit || confirm)) {
                this.clicked = this.buttons[this.selection];
                this.close_2(state, layer);
            }
            return;
        }
        local previous = (state.justPressed_1("Left") || state.justPressed_1("a"));
        local next = (state.justPressed_1("Right") || state.justPressed_1("d"));
        if ((((!hit && !previous) && !next) && !confirm)) {
            return;
        }
        local item = this.row_1(this.selection).item;
        if ((item.kind == ::GDSettingsDialog.staticGet_TOGGLE())) {
            this.adjust_3(state, item, ((item.value >= 0.5) ? 0 : 1));
        } else if ((item.kind == ::GDSettingsDialog.staticGet_CHOICE())) {
            local step = ((previous || (hit && (px < ::jint(left + (::jint(width * 3) / 5))))) ? ::jint(-1) : 1);
            local size = item.choices.len();
            if ((size > 0)) {
                this.adjust_3(state, item, ((::jint(::jint(::jint(item.value) + size) + step)) % size));
            }
        } else if (hit) {
            local sliderLeft = ::jint(left + (width / 2));
            local fraction = ::jfdiv((((::jint(px - sliderLeft))).tofloat()).tofloat(), (::Math.max_2(1, ::jint((width / 2) - 100))).tofloat());
            this.adjust_3(state, item, (item.low + (((item.high - item.low)) * ::Math.max_2(0, ::Math.min_2(1, fraction)))));
        } else if (!confirm) {
            this.adjust_3(state, item, (item.value + ((previous ? -item.step : item.step))));
        }
    }
    

    function box_6(g, left, top, w, h, color) {
        if (::GDSettingsDialog.jclinitstate[0] != 3) ::jclinit(::GDSettingsDialog);
        if (((w <= 0) || (h <= 0))) {
            return;
        }
        g.setColor_1((::jint(0xff000000) | color));
        if (((w < 12) || (h < 12))) {
            g.fillRect_4(left, top, w, h);
            return;
        }
        g.fillRect_4(left, ::jint(top + 4), w, ::jint(h - 8));
        g.fillRect_4(::jint(left + 1), ::jint(top + 2), ::jint(w - 2), 2);
        g.fillRect_4(::jint(left + 1), ::jint(::jint(top + h) - 4), ::jint(w - 2), 2);
        g.fillRect_4(::jint(left + 2), ::jint(top + 1), ::jint(w - 4), 1);
        g.fillRect_4(::jint(left + 2), ::jint(::jint(top + h) - 2), ::jint(w - 4), 1);
        g.fillRect_4(::jint(left + 4), top, ::jint(w - 8), 1);
        g.fillRect_4(::jint(left + 4), ::jint(::jint(top + h) - 1), ::jint(w - 8), 1);
    }
    

    function text_5(g, label, left, middle, color) {
        if (::GDSettingsDialog.jclinitstate[0] != 3) ::jclinit(::GDSettingsDialog);
        g.setColor_1((::jint(0xff000000) | color));
        g.drawString_4(label, left, ::jint(middle - (g.getFont_0().getHeight_0() / 2)), (::Graphics.staticGet_TOP() | ::Graphics.staticGet_LEFT()));
    }
    

    function center_4(g, label, x, middle) {
        if (::GDSettingsDialog.jclinitstate[0] != 3) ::jclinit(::GDSettingsDialog);
        ::GDSettingsDialog.text_5(g, label, (x - (g.getFont_0().stringWidth_1(label) / 2)), middle, 0xffffff);
    }
    

    function paint_3(graphics, x, y) {
        local original = graphics.getFont_0();
        local color = graphics.getColor_0();
        local width = this.bounds[0];
        local height = this.bounds[1];
        local accent = (this.pause ? 0x9959ba : 0x316eaf);
        local jthrown0 = null;
        try {
            try {
            ::GDSettingsDialog.box_6(graphics, ::jint(x + 16), ::jint(y + 16), ::jint(width - 32), ::jint(height - 32), 0x172640);
            graphics.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_BOLD(), 30));
            ::GDSettingsDialog.center_4(graphics, this.title, ::jint(x + (width / 2)), ::jint(y + 58));
            graphics.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_BOLD(), 22));
            if (!this.pause) {
                ::GDSettingsDialog.box_6(graphics, ::jint(x + this.bounds[11]), ::jint(y + this.bounds[12]), this.bounds[13], this.bounds[14], 0x953a64);
                ::GDSettingsDialog.center_4(graphics, "X", ::jint(::jint(x + this.bounds[11]) + (this.bounds[13] / 2)), ::jint(::jint(y + this.bounds[12]) + (this.bounds[14] / 2)));
                if ((this.categories.size_0() > 1)) {
                    for (local i = 0; (i < this.categories.size_0()); i++) {
                        local left = ::jint(::jint(x + this.bounds[7]) + ::jint(i * (::jint(this.bounds[9] + this.bounds[2]))));
                        ::GDSettingsDialog.box_6(graphics, left, ::jint(y + this.bounds[8]), this.bounds[9], this.bounds[10], ((i == this.page) ? accent : 0x324763));
                        ::GDSettingsDialog.center_4(graphics, this.categories.get_1(i), ::jint(left + (this.bounds[9] / 2)), ::jint(::jint(y + this.bounds[8]) + (this.bounds[10] / 2)));
                    }
                }
                ::GDSettingsDialog.box_6(graphics, ::jint(x + this.bounds[15]), ::jint(y + this.bounds[16]), this.bounds[17], this.bounds[18], 0x804666);
                ::GDSettingsDialog.center_4(graphics, this.resetLabel, ::jint(::jint(x + this.bounds[15]) + (this.bounds[17] / 2)), ::jint(::jint(y + this.bounds[16]) + (this.bounds[18] / 2)));
                if ((((this.count_0() > 0) && !::jcall(this.row_1(this.selection).description, "isEmpty_0")) && (width > 700))) {
                    graphics.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_PLAIN(), 18));
                    ::GDSettingsDialog.text_5(graphics, this.row_1(this.selection).description, ::jint(::jint(::jint(x + this.bounds[15]) + this.bounds[17]) + 14), ::jint(::jint(y + this.bounds[16]) + (this.bounds[18] / 2)), 0xbbcde4);
                    graphics.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_BOLD(), 22));
                }
            }
            local left = ::jint(x + this.bounds[3]);
            local w = this.bounds[5];
            local h = this.bounds[6];
            for (local i = this.first; (i < ::Math.min_2(this.count_0(), ::jint(this.first + this.capacity_0()))); i++) {
                local top = ::jint(y + this.top_1(i));
                local middle = ::jint(top + (h / 2));
                ::GDSettingsDialog.box_6(graphics, left, top, w, h, ((i == this.selection) ? accent : 0x2a415e));
                if (this.pause) {
                    ::GDSettingsDialog.center_4(graphics, this.buttons[i], ::jint(left + (w / 2)), middle);
                } else {
                    local row = this.row_1(i);
                    local item = row.item;
                    ::GDSettingsDialog.text_5(graphics, row.caption, ::jint(left + 16), middle, 0xffffff);
                    if ((item.kind == ::GDSettingsDialog.staticGet_SLIDER())) {
                        local track = ::jint(left + (w / 2));
                        local range = ::jint((w / 2) - 100);
                        local fill = ::jint(::Math.round_1(((range * ((item.value - item.low))) / ::Math.max_2(0.000001, (item.high - item.low)))));
                        ::GDSettingsDialog.box_6(graphics, track, ::jint(middle - 4), range, 8, 0x101c2b);
                        if ((fill > 0)) {
                            ::GDSettingsDialog.box_6(graphics, track, ::jint(middle - 4), fill, 8, 0x88d9ed);
                        }
                        graphics.setColor_1(::jint(0xffffffff));
                        graphics.fillArc_6(::jint(::jint(track + fill) - 8), ::jint(middle - 8), 16, 16, 0, 360);
                        ::GDSettingsDialog.center_4(graphics, item.label_0(), ::jint(::jint(left + w) - 51), middle);
                    } else if ((item.kind == ::GDSettingsDialog.staticGet_TOGGLE())) {
                        ::GDSettingsDialog.box_6(graphics, ::jint(::jint(left + w) - 108), ::jint(top + 14), 90, ::jint(h - 28), ((item.value >= 0.5) ? 0x267958 : 0x536079));
                        ::GDSettingsDialog.center_4(graphics, item.label_0(), ::jint(::jint(left + w) - 63), middle);
                    } else {
                        ::GDSettingsDialog.center_4(graphics, (("<  " + ::jstr(item.label_0())) + "  >"), ::jint(left + (::jint(3 * w) / 4)), middle);
                    }
                }
            }
        } catch (jcaught0) {
            throw jcaught0;
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            graphics.setFont_1(original);
            graphics.setColor_1(color);
        if (jthrown0 != null) throw jthrown0;
    }
}

::GDSettingsDialog_Values <- class(::JObject) {
    static jclassname = "GDSettingsDialog_Values";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    settings = null;
    active = null;
    client = null;

    function initFields_GDSettingsDialog_Values() {
            this.settings = ::HashMap().jinit_HashMap_0();
            this.active = "";
            ;
    }

    function jinit_GDSettingsDialog_Values_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDSettingsDialog_Values();
        return this;
    }
        

        function bind_1(client) {
            this.client = client;
        }
        

        function clear_0() {
            this.settings.clear_0();
            this.active = "";
        }
        

        function register_3(state, dialog, item) {
            this.active = dialog.storage;
            local key = ((this.active + "/") + ::jstr(item.id));
            if (this.settings.containsKey_1(key)) {
                return this.settings.get_1(key);
            }
            if ((dialog.save && !::jcall(this.active, "isEmpty_0"))) {
                local record = state.load_3(this.active, this.client, true);
                if (record.has_1(item.id)) {
                    local entry = record.get_1(item.id);
                    local number = (::jinstanceof(entry, "JSONObject") ? (entry).get_1("value") : entry);
                    item.assign_1(::Double.parseDouble_1(::jcall(number, "toString_0")));
                }
            }
            this.settings.put_2(key, item);
            return item;
        }
        

        function write_3(state, dialog, item) {
            this.active = dialog.storage;
            if ((dialog.save && !::jcall(this.active, "isEmpty_0"))) {
                state.storeValue_5(this.active, state.load_3(this.active, this.client, false), item.id, item.value, this.client);
            }
        }
        

        function number_1(id) {
            local key = ((this.active + "/") + id);
            return (this.settings.containsKey_1(key) ? this.settings.get_1(key).value : 0);
        }
        

        function label_1(id) {
            local key = ((this.active + "/") + id);
            return (this.settings.containsKey_1(key) ? this.settings.get_1(key).label_0() : "");
        }
}

::GDSettingsDialog_Item <- class(::JObject) {
    static jclassname = "GDSettingsDialog_Item";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    kind = 0;
    id = null;
    low = 0.0;
    high = 0.0;
    step = 0.0;
    initial = 0.0;
    choices = null;
    suffix = null;
    value = 0.0;

    function initFields_GDSettingsDialog_Item() {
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
        

        function jinit_GDSettingsDialog_Item_8(kind, id, low, high, step, initial, choices, suffix) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDSettingsDialog_Item();
            this.kind = kind;
            this.id = id;
            this.low = low;
            this.high = ::Math.max_2(low, high);
            this.step = ((step > 0.0) ? step : 1);
            this.initial = initial;
            this.choices = choices;
            this.suffix = suffix;
            this.assign_1(initial);
            return this;
        }
        

        function assign_1(requested) {
            local snapped = (this.low + (::Math.round_1((this.step != 0 ? ((requested - this.low)) / this.step : ::jfdiv(((requested - this.low)), this.step))) * this.step));
            this.value = ::Math.max_2(this.low, ::Math.min_2(this.high, (::Math.round_1((snapped * 1000000.0)) / 1000000.0)));
        }
        

        function label_0() {
            if ((this.kind == ::GDSettingsDialog.staticGet_TOGGLE())) {
                return ((this.value >= 0.5) ? "On" : "Off");
            }
            if (((this.kind == ::GDSettingsDialog.staticGet_CHOICE()) && (this.choices.len() > 0))) {
                return ::jcall(this.choices[::jd2i(this.value)], "trim_0");
            }
            return (::jstr((((this.value == (::jd2l(this.value)).tofloat()) ? ::Long.toString_1(::jd2l(this.value)) : ::Double.toString_1(this.value)))) + this.suffix);
        }
}

::GDSettingsDialog_Row <- class(::JObject) {
    static jclassname = "GDSettingsDialog_Row";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    item = null;
    caption = null;
    category = null;
    description = null;

    function initFields_GDSettingsDialog_Row() {
            ;
            ;
            ;
            this.description = "";
    }
        

        function jinit_GDSettingsDialog_Row_3(item, caption, category) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDSettingsDialog_Row();
            this.item = item;
            this.caption = caption;
            this.category = category;
            return this;
        }
}


