// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#allow-switch-statement

// CharacterSelector carousel. The selected item is distinct from the currently focused card. 
::GDCharacterSelector <- class(::JObject) {
    static jclassname = "GDCharacterSelector";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDCharacterSelector"];
    cards = null;
    labels = null;
    bounds = null;
    animations = null;
    focused = 0;
    selected = null;
    lockedChoice = null;
    selectedFrame = 0;
    lockedFrame = 0;
    inputFrame = 0;

    function initFields_GDCharacterSelector() {
        this.cards = ::ArrayList().jinit_ArrayList_0();
        ;
        ;
        ;
        ;
        this.selected = "";
        this.lockedChoice = "";
        this.selectedFrame = ::jint(-1);
        this.lockedFrame = ::jint(-1);
        this.inputFrame = ::jint(-1);
    }
    function staticGet_EMPTY() {
        if (::GDCharacterSelector.jclinitstate[0] != 3) {
            ::jclinit(::GDCharacterSelector);
            if (!("GDCharacterSelector.EMPTY" in ::jstatic)) {
                ::jstatic["GDCharacterSelector.EMPTY"] <- null;
                ::jstatic["GDCharacterSelector.EMPTY"] <- ::GDCharacterSelector().jinit_GDCharacterSelector_3(::jnewarray(0, null), ::jnewarray(0, 0), ::jnewarray(0, null));
            }
        }
        return ::jstatic["GDCharacterSelector.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDCharacterSelector.jclinitstate[0] != 3) ::jclinit(::GDCharacterSelector);
        ::jstatic["GDCharacterSelector.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDCharacterSelector, ["EMPTY"]);
    }
    

    function jinit_GDCharacterSelector_3(labels, bounds, animations) {
        if (::GDCharacterSelector.jclinitstate[0] != 3) ::jclinit(::GDCharacterSelector);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDCharacterSelector();
        this.labels = labels;
        this.bounds = bounds;
        this.animations = animations;
        return this;
    }
    

    function reset_0() {
        this.cards.clear_0();
        this.focused = 0;
        this.selected = "";
        this.lockedChoice = "";
        this.selectedFrame = ::jint(-1);
        this.lockedFrame = ::jint(-1);
        this.inputFrame = ::jint(-1);
    }
    

    function find_1(id) {
        for (local index = 0; (index < this.cards.size_0()); index++) {
            if (::jcall(id, "equals_1", this.cards.get_1(index).id)) {
                return index;
            }
        }
        return ::jint(-1);
    }
    

    function add_2(state, card) {
        foreach (frames in ::jforeach(this.animations)) {
            if (((frames.len() > 1) && ::jcall(frames[0], "equals_1", card.animation))) {
                card.images = ::jnewarray(::jint(frames.len() - 1), null);
                for (local i = 1; (i < frames.len()); i++) {
                    card.images[::jint(i - 1)] = state.worldImage_1(frames[i])[0];
                }
                break;
            }
        }
        local index = this.find_1(card.id);
        if ((index < 0)) {
            this.cards.add_1(card);
        } else {
            this.cards.set_2(index, card);
        }
    }
    

    function confirm_2(card, frame) {
        if (card.locked) {
            this.lockedChoice = card.id;
            this.lockedFrame = frame;
        } else {
            this.selected = card.id;
            this.selectedFrame = frame;
        }
    }
    

    function input_2(state, layer) {
        local frame = state.frameIndex_0();
        if ((((this.inputFrame == frame) || ::jcall(this.cards, "isEmpty_0")) || !layer.isVisible_0())) {
            return;
        }
        this.inputFrame = frame;
        local hit = state.titleHit_2(layer, this.bounds);
        if ((((hit == 0) || state.justPressed_1("Left")) || state.justPressed_1("a"))) {
            this.focused = ((::jint(::jint(this.focused + this.cards.size_0()) - 1)) % this.cards.size_0());
        } else if ((((hit == 1) || state.justPressed_1("Right")) || state.justPressed_1("d"))) {
            this.focused = ((::jint(this.focused + 1)) % this.cards.size_0());
        }
        if (((((hit == 2) || state.justPressed_1("Return")) || state.justPressed_1("Space")) || state.justPressed_1("NumpadReturn"))) {
            this.confirm_2(this.cards.get_1(this.focused), frame);
        }
    }
    

    function process_3(data, layer, operation) {
        local frame = data.state.frameIndex_0();
        if ((::jcall("WasItemSelected", "equals_1", operation) || ::jcall("WasLockedItemChosen", "equals_1", operation))) {
            this.input_2(data.state, layer);
            return (::jcall("WasItemSelected", "equals_1", operation) ? (this.selectedFrame == frame) : (this.lockedFrame == frame));
        }
        local id = data.text_1(data.p_1(1));
        if (::jcall("AddItem", "equals_1", operation)) {
            this.add_2(data.state, ::GDCharacterSelector_Card().jinit_GDCharacterSelector_Card_4(id, data.text_1(data.p_1(2)), data.text_1(data.p_1(3)), data.text_1(data.p_1(4))));
            return true;
        }
        local index = this.find_1(id);
        if ((index < 0)) {
            return false;
        }
        local card = this.cards.get_1(index);
        switch (operation) {
        case "SetItemStats":
                for (local i = 0; (i < card.stats.len()); i++) {
                    card.stats[i] = ::Math.max_2(0, ::Math.min_2(100, ::jint(::Math.round_1(data.n_1(::jint(i + 2))))));
                }
                break;
        case "LockItem":
                card.locked = (::jcall("yes", "equalsIgnoreCase_1", data.p_1(2)) || ::jcall("true", "equalsIgnoreCase_1", data.p_1(2)));
                card.price = ::jd2i(data.n_1(3));
                break;
        case "SelectItem":
                this.selected = id;
                this.focused = index;
                break;
        case "FocusItem":
                this.focused = index;
                break;
        case "ChooseItem":
                this.confirm_2(card, frame);
                break;
        case "IsItemLocked":
                return card.locked;
        default:
                return false;
        }
        return true;
    }
    

    function selected_0() {
        return this.selected;
    }
    

    function lockedChoice_0() {
        return this.lockedChoice;
    }
    

    function focused_0() {
        return (::jcall(this.cards, "isEmpty_0") ? "" : this.cards.get_1(this.focused).id);
    }
    

    function button_6(g, bounds, index, x, y, label) {
        if (::GDCharacterSelector.jclinitstate[0] != 3) ::jclinit(::GDCharacterSelector);
        local start = ::jint(2 + ::jint(index * 4));
        local left = ::jint(x + bounds[start]);
        local top = ::jint(y + bounds[::jint(start + 1)]);
        local width = bounds[::jint(start + 2)];
        local height = bounds[::jint(start + 3)];
        ::GDSettingsDialog.box_6(g, left, top, width, height, 0x3967a0);
        ::GDSettingsDialog.center_4(g, label, ::jint(left + (width / 2)), ::jint(top + (height / 2)));
    }
    

    function paint_3(g, x, y) {
        if (::jcall(this.cards, "isEmpty_0")) {
            return;
        }
        local original = g.getFont_0();
        local color = g.getColor_0();
        local jthrown0 = null;
        try {
            try {
            local center = ::jint(x + (this.bounds[0] / 2));
            ::GDSettingsDialog.box_6(g, x, y, this.bounds[0], this.bounds[1], 0x14263e);
            g.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_BOLD(), 32));
            ::GDSettingsDialog.center_4(g, this.labels[0], center, ::jint(y + 66));
            for (local delta = ::jint(-1); (delta <= 1); delta += (delta != 2147483647 ? 1 : -4294967295)) {
                if ((::Math.abs_1(delta) >= this.cards.size_0())) {
                    continue;
                }
                local card = this.cards.get_1(::Math.floorMod_2(::jint(this.focused + delta), this.cards.size_0()));
                local mid = ::jint(center + ::jint(delta * 258));
                local top = (::jint(y + 128) + (28 * ::Math.abs_1(delta)));
                local width = ((delta == 0) ? 268 : 190);
                local height = ((delta == 0) ? 362 : 304);
                ::GDSettingsDialog.box_6(g, ::jint(::jint(mid - (width / 2)) - 3), ::jint(top - 3), ::jint(width + 6), ::jint(height + 6), ((delta == 0) ? 0xe9c064 : 0x344869));
                ::GDSettingsDialog.box_6(g, ::jint(mid - (width / 2)), top, width, height, 0x223957);
                if ((card.images.len() > 0)) {
                    local image = card.images[::jint(((((::System.currentTimeMillis_0() / 120)) % card.images.len())))];
                    local size = ((delta == 0) ? 128 : 92);
                    local imageWidth = image.getSource_0().getWidth_0();
                    local imageHeight = image.getSource_0().getHeight_0();
                    local largest = ::Math.max_2(1, ::Math.max_2(imageWidth, imageHeight));
                    local w = ::jint(::jint(imageWidth * size) / largest);
                    local h = ::jint(::jint(imageHeight * size) / largest);
                    image.draw_6(g, ::jint(mid - (w / 2)), ::jint(::jint(top + 20) + ((::jint(size - h)) / 2)), 0, w, h);
                }
                g.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_BOLD(), 21));
                ::GDSettingsDialog.center_4(g, card.name, mid, ::jint(::jint(top + height) - 176));
                g.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_PLAIN(), 15));
                ::GDSettingsDialog.center_4(g, card.description, mid, ::jint(::jint(top + height) - 148));
                for (local i = 0; (i < card.stats.len()); i++) {
                    local row = ::jint(::jint(::jint(top + height) - 112) + ::jint(27 * i));
                    local start = ::jint(::jint(mid - (width / 2)) + 82);
                    ::GDSettingsDialog.center_4(g, this.labels[::jint(i + 1)], ::jint(::jint(mid - (width / 2)) + 44), row);
                    ::GDSettingsDialog.box_6(g, start, ::jint(row - 5), ::jint(width - 100), 10, 0x14263e);
                    ::GDSettingsDialog.box_6(g, start, ::jint(row - 5), (::jint((::jint(width - 100)) * card.stats[i]) / 100), 10, 0x50d6bc);
                }
                if ((card.locked || ::jcall(this.selected, "equals_1", card.id))) {
                    ::GDSettingsDialog.center_4(g, (card.locked ? ((this.labels[6] + " ") + ::jstr(card.price)) : this.labels[5]), mid, ::jint(::jint(top + height) - 24));
                }
            }
            g.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_BOLD(), 23));
            ::GDCharacterSelector.button_6(g, this.bounds, 0, x, y, "<");
            ::GDCharacterSelector.button_6(g, this.bounds, 1, x, y, ">");
            ::GDCharacterSelector.button_6(g, this.bounds, 2, x, y, (this.cards.get_1(this.focused).locked ? this.labels[6] : this.labels[4]));
        } catch (jcaught0) {
            throw jcaught0;
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            g.setFont_1(original);
            g.setColor_1(color);
        if (jthrown0 != null) throw jthrown0;
    }
}

::GDCharacterSelector_Card <- class(::JObject) {
    static jclassname = "GDCharacterSelector_Card";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    id = null;
    name = null;
    description = null;
    animation = null;
    stats = null;
    images = null;
    locked = false;
    price = 0;

    function initFields_GDCharacterSelector_Card() {
            ;
            ;
            ;
            ;
            this.stats = ::jnewarray(3, 0);
            this.images = ::jnewarray(0, null);
            ;
            ;
    }
        

        function jinit_GDCharacterSelector_Card_4(id, name, description, animation) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDCharacterSelector_Card();
            this.id = id;
            this.name = name;
            this.description = description;
            this.animation = animation;
            return this;
        }
}


