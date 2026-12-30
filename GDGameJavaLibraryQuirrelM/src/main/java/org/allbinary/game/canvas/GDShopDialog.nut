// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// An in-memory inventory and dialog for game tokens, with no payment or network API. 
::GDShopDialog <- class(::JObject) {
    static jclassname = "GDShopDialog";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDShopDialog"];
    items = null;
    groups = null;
    byId = null;
    equipped = null;
    balances = null;
    icons = null;
    bounds = null;
    title = null;
    counter = false;
    autoEquip = false;
    page = 0;
    offset = 0;
    amount = 0;
    last = 0;
    closed = 0;
    bought = null;
    failure = null;

    function initFields_GDShopDialog() {
        this.items = ::ArrayList().jinit_ArrayList_0();
        this.groups = ::ArrayList().jinit_ArrayList_0();
        this.byId = ::HashMap().jinit_HashMap_0();
        this.equipped = ::HashMap().jinit_HashMap_0();
        this.balances = ::HashMap().jinit_HashMap_0();
        this.icons = ::HashMap().jinit_HashMap_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.last = ::jint(-1);
        this.closed = ::jint(-1);
        this.bought = "";
        this.failure = "";
    }
    function staticGet_EMPTY() {
        if (::GDShopDialog.jclinitstate[0] != 3) {
            ::jclinit(::GDShopDialog);
            if (!("GDShopDialog.EMPTY" in ::jstatic)) {
                ::jstatic["GDShopDialog.EMPTY"] <- null;
                ::jstatic["GDShopDialog.EMPTY"] <- ::GDShopDialog().jinit_GDShopDialog_4("", false, false, ::jnewarray(0, 0));
            }
        }
        return ::jstatic["GDShopDialog.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDShopDialog.jclinitstate[0] != 3) ::jclinit(::GDShopDialog);
        ::jstatic["GDShopDialog.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDShopDialog, ["EMPTY"]);
    }
    

    function jinit_GDShopDialog_4(title, counter, autoEquip, bounds) {
        if (::GDShopDialog.jclinitstate[0] != 3) ::jclinit(::GDShopDialog);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDShopDialog();
        this.title = title;
        this.counter = counter;
        this.autoEquip = autoEquip;
        this.bounds = bounds;
        return this;
    }
    

    function icon_2(key, texture) {
        this.icons.put_2(key, texture);
    }
    

    function money_1(currency) {
        return this.balances.getOrDefault_2(currency, 0);
    }
    

    function amount_0() {
        return this.amount;
    }
    

    function count_0() {
        return this.items.size_0();
    }
    

    function level_1(id) {
        return (this.byId.containsKey_1(id) ? this.byId.get_1(id).level : 0);
    }
    

    function image_1(id) {
        return (this.byId.containsKey_1(id) ? this.byId.get_1(id).icon : "");
    }
    

    function equipped_1(group) {
        return this.equipped.getOrDefault_2(group, "");
    }
    

    function failure_0() {
        return this.failure;
    }
    

    function bought_0() {
        return this.bought;
    }
    

    function closed_1(frame) {
        return (this.closed == frame);
    }
    

    function known_1(id) {
        return this.byId.containsKey_1(id);
    }
    

    function item_1(id) {
        return this.byId.get_1(id);
    }
    

    function money_2(currency, total) {
        this.balances.put_2(currency, ::Math.max_2(0, total));
    }
    

    function amount_1(total) {
        this.amount = ::Math.max_2(0, total);
    }
    

    function reset_1(layer) {
        this.items.clear_0();
        this.groups.clear_0();
        this.byId.clear_0();
        this.equipped.clear_0();
        this.balances.clear_0();
        this.amount = 0;
        this.closed = ::jint(-1);
        this.last = ::jint(-1);
        this.bought = "";
        this.failure = "";
        layer.setVisible_1(this.counter);
    }
    

    function add_6(id, title, description, price, icon, category) {
        if ((::jcall(id, "isEmpty_0") || this.byId.containsKey_1(id))) {
            return;
        }
        local item = ::GDShopDialog_Item().jinit_GDShopDialog_Item_6(id, title, description, price, icon, category);
        this.items.add_1(item);
        this.byId.put_2(id, item);
        if (!::jcall(this.groups, "contains_1", category)) {
            this.groups.add_1(category);
        }
    }
    

    function equip_1(item) {
        if ((item.equip && (item.level > 0))) {
            this.equipped.put_2(item.category, item.id);
        }
    }
    

    function save_0() {
        local data = ::JSONObject().jinit_JSONObject_0();
        foreach (item in ::jforeach(this.items)) {
            if ((item.level <= 0)) {
                continue;
            }
            local state = ::JSONObject().jinit_JSONObject_0();
            state.put_2("level", item.level);
            state.put_2("equipped", ::jcall(item.id, "equals_1", this.equipped_1(item.category)));
            data.put_2(item.id, state);
        }
        return ::jcall(data, "toString_0");
    }
    

    function load_1(saved) {
        if (::jcall(saved, "isEmpty_0")) {
            return;
        }
        local data = ::JSONObject().jinit_JSONObject_1(saved);
        foreach (item in ::jforeach(this.items)) {
            if (!data.has_1(item.id)) {
                continue;
            }
            local fields = data.getJSONObject_1(item.id);
            item.level = ::Math.max_2(0, fields.getInt_1("level"));
            if (fields.getBoolean_1("equipped")) {
                this.equip_1(item);
            }
        }
    }
    

    function open_2(layer, frame) {
        this.page = 0;
        this.offset = 0;
        this.bought = "";
        this.failure = "";
        this.last = frame;
        this.closed = ::jint(-1);
        layer.setVisible_1(true);
    }
    

    function spendTokens_1(item) {
        if (item.locked) {
            this.failure = "Locked";
            return;
        }
        if (item.maxed_0()) {
            if (item.equip) {
                this.equip_1(item);
            } else {
                this.failure = "MaxLevel";
            }
            return;
        }
        local funds = this.money_1(item.currency);
        local price = item.price_0();
        if ((funds < price)) {
            this.failure = "NotEnoughMoney";
            return;
        }
        this.money_2(item.currency, ::jint(funds - price));
        item.level++;
        if (this.autoEquip) {
            this.equip_1(item);
        }
        this.bought = item.id;
    }
    

    function current_1(item) {
        return (::jcall(this.groups, "isEmpty_0") || ::jcall(this.groups.get_1(this.page), "equals_1", item.category));
    }
    

    function columns_0() {
        return ::Math.max_2(1, this.bounds[2]);
    }
    

    function rowHeight_0() {
        return ((this.columns_0() > 1) ? ::Math.min_2(this.bounds[8], ((::jint(this.bounds[20] - this.bounds[3])) / 2)) : this.bounds[8]);
    }
    

    function capacity_0() {
        return (this.columns_0() * ::Math.max_2(1, ::jint((::jint(this.bounds[20] + this.bounds[3])) / (::jint(this.rowHeight_0() + this.bounds[3])))));
    }
    

    function left_1(index) {
        return ::jint(this.bounds[5] + ::jint((index % this.columns_0()) * (::jint(this.bounds[7] + this.bounds[4]))));
    }
    

    function top_1(index) {
        return ::jint(this.bounds[6] + ::jint(::jint(index / this.columns_0()) * (::jint(this.rowHeight_0() + this.bounds[3]))));
    }
    

    function visibleCount_0() {
        local size = 0;
        foreach (item in ::jforeach(this.items)) {
            if (this.current_1(item)) {
                size += (size != 2147483647 ? 1 : -4294967295);
            }
        }
        return size;
    }
    

    function input_2(state, layer) {
        if ((this.counter || (this.last == state.frameIndex_0()))) {
            return;
        }
        this.last = state.frameIndex_0();
        this.bought = "";
        this.failure = "";
        if (!layer.isVisible_0()) {
            return;
        }
        local x = state.dialogCoordinate_2(layer, true);
        local y = state.dialogCoordinate_2(layer, false);
        if ((state.justPressed_1("Escape") || (((((x >= this.bounds[13]) && (x < ::jint(this.bounds[13] + this.bounds[15]))) && (y >= this.bounds[14])) && (y < ::jint(this.bounds[14] + this.bounds[16])))))) {
            this.closed = this.last;
            layer.setVisible_1(false);
            return;
        }
        if (((((this.groups.size_0() > 1) && (x >= this.bounds[9])) && (y >= this.bounds[10])) && (y < ::jint(this.bounds[10] + this.bounds[12])))) {
            local tab = ::jint((::jint(x - this.bounds[9])) / (::jint(this.bounds[11] + this.bounds[4])));
            if ((tab < this.groups.size_0())) {
                this.page = tab;
                this.offset = 0;
            }
            return;
        }
        local size = this.visibleCount_0();
        if ((size > this.capacity_0())) {
            local edge = (((x >= ::jint(this.bounds[0] - 66)) && (x < this.bounds[0])) && (y >= this.bounds[6]));
            if ((state.justPressed_1("Up") || ((edge && (y < (this.bounds[1] / 2)))))) {
                this.offset = ::Math.max_2(0, ::jint(this.offset - this.columns_0()));
                return;
            }
            if ((state.justPressed_1("Down") || edge)) {
                if ((::jint(this.offset + this.capacity_0()) < size)) {
                    this.offset = ::jint(this.offset + this.columns_0());
                }
                return;
            }
        }
        if (((x < 0) || (y < 0))) {
            return;
        }
        local available = 0;
        foreach (item in ::jforeach(this.items)) {
            if (!this.current_1(item)) {
                continue;
            }
            local index = ::jint((available++ == 2147483647 ? (available -= 4294967296) + 4294967295 : available - 1) - this.offset);
            if ((index < 0)) {
                continue;
            }
            if ((index >= this.capacity_0())) {
                break;
            }
            local left = this.left_1(index);
            local top = this.top_1(index);
            if (((((x >= left) && (x < ::jint(left + this.bounds[7]))) && (y >= top)) && (y < ::jint(top + this.rowHeight_0())))) {
                this.spendTokens_1(item);
                return;
            }
        }
    }
    

    function glyph_5(g, key, x, y, size) {
        if (this.icons.containsKey_1(key)) {
            this.icons.get_1(key)[0].draw_6(g, x, y, 0, size, size);
        }
    }
    

    function paintRow_4(g, item, left, top) {
        local w = this.bounds[7];
        local h = this.rowHeight_0();
        ::GDSettingsDialog.box_6(g, left, top, w, h, (item.locked ? 0x503b54 : 0x283f5e));
        local state = (item.locked ? item.lockReason : (item.maxed_0() ? ((::jcall(item.id, "equals_1", this.equipped_1(item.category)) ? "Equipped" : (item.equip ? "Equip" : "Owned"))) : ((::jstr(item.price_0()) + " ") + item.currency)));
        if ((this.columns_0() == 1)) {
            this.glyph_5(g, item.icon, ::jint(left + 14), ::jint(top + ((::jint(h - 54)) / 2)), 54);
            ::GDSettingsDialog.text_5(g, (item.title + ::jstr((((item.max > 1) ? ((("   " + ::jstr(item.level)) + "/") + ::jstr(item.max)) : "")))), ::jint(left + 86), ::jint(top + (h / 3)), 0xffffff);
            ::GDSettingsDialog.text_5(g, item.description, ::jint(left + 86), ::jint(top + (::jint(2 * h) / 3)), 0x99c4ef);
            ::GDSettingsDialog.box_6(g, ::jint(::jint(left + w) - 177), ::jint(top + 16), 158, ::jint(h - 32), (item.locked ? 0x7e4863 : 0x1b7260));
            ::GDSettingsDialog.center_4(g, state, ::jint(::jint(left + w) - 98), ::jint(top + (h / 2)));
        } else {
            local center = ::jint(left + (w / 2));
            this.glyph_5(g, item.icon, ::jint(center - 40), ::jint(top + 22), 80);
            ::GDSettingsDialog.center_4(g, item.title, center, ::jint(top + 122));
            ::GDSettingsDialog.box_6(g, ::jint(left + 8), ::jint(::jint(top + h) - 63), ::jint(w - 16), 50, 0x1b7260);
            ::GDSettingsDialog.center_4(g, state, center, ::jint(::jint(top + h) - 38));
        }
    }
    

    function paintNotice_4(g, x, y, message) {
        if (::GDShopDialog.jclinitstate[0] != 3) ::jclinit(::GDShopDialog);
        local font = g.getFont_0();
        local color = g.getColor_0();
        local jthrown0 = null;
        try {
            try {
            g.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_BOLD(), 26));
            local w = (g.getFont_0().stringWidth_1(message) + 22);
            ::GDSettingsDialog.box_6(g, ::jint(x - (w / 2)), ::jint(y - 20), w, 40, 0x18354e);
            ::GDSettingsDialog.center_4(g, message, x, y);
        } catch (jcaught0) {
            throw jcaught0;
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            g.setFont_1(font);
            g.setColor_1(color);
        if (jthrown0 != null) throw jthrown0;
    }
    

    function paint_3(g, x, y) {
        local original = g.getFont_0();
        local color = g.getColor_0();
        local width = this.bounds[0];
        local height = this.bounds[1];
        local jthrown1 = null; local jfin1 = null; local jret1 = null;
        try {
            try {
            g.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_BOLD(), 22));
            if (this.counter) {
                ::GDSettingsDialog.box_6(g, ::jint(x + 5), ::jint(y + 5), ::jint(width - 10), ::jint(height - 10), 0x162944);
                this.glyph_5(g, this.title, ::jint(x + 13), ::jint(y + 7), 32);
                ::GDSettingsDialog.text_5(g, ::Integer.toString_1(this.amount), ::jint(x + 51), ::jint(y + (height / 2)), 0xffffff);
                { jret1 = null; jfin1 = "r:"; throw ::jfinallyjump; }
            }
            ::GDSettingsDialog.box_6(g, ::jint(x + 15), ::jint(y + 15), ::jint(width - 30), ::jint(height - 30), 0x18263a);
            g.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_BOLD(), 30));
            ::GDSettingsDialog.text_5(g, this.title, ::jint(x + this.bounds[5]), ::jint(y + 64), 0xffffff);
            g.setFont_1(::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_BOLD(), 22));
            ::GDSettingsDialog.text_5(g, ((("Coins " + ::jstr(this.money_1("Coins"))) + "     Gems ") + ::jstr(this.money_1("Gems"))), ::jint(x + (width / 2)), ::jint(y + 64), 0xfadb77);
            ::GDSettingsDialog.box_6(g, ::jint(x + this.bounds[13]), ::jint(y + this.bounds[14]), this.bounds[15], this.bounds[16], 0x9b4564);
            ::GDSettingsDialog.center_4(g, "X", ::jint(::jint(x + this.bounds[13]) + (this.bounds[15] / 2)), ::jint(::jint(y + this.bounds[14]) + (this.bounds[16] / 2)));
            if ((this.groups.size_0() > 1)) {
                for (local i = 0; (i < this.groups.size_0()); i++) {
                    local tab = ::jint(::jint(x + this.bounds[9]) + ::jint(i * (::jint(this.bounds[11] + this.bounds[4]))));
                    ::GDSettingsDialog.box_6(g, tab, ::jint(y + this.bounds[10]), this.bounds[11], this.bounds[12], ((this.page == i) ? 0x3574aa : 0x324763));
                    ::GDSettingsDialog.center_4(g, this.groups.get_1(i), ::jint(tab + (this.bounds[11] / 2)), ::jint(::jint(y + this.bounds[10]) + (this.bounds[12] / 2)));
                }
            }
            local available = 0;
            foreach (item in ::jforeach(this.items)) {
                if (!this.current_1(item)) {
                    continue;
                }
                local index = ::jint((available++ == 2147483647 ? (available -= 4294967296) + 4294967295 : available - 1) - this.offset);
                if ((index < 0)) {
                    continue;
                }
                if ((index >= this.capacity_0())) {
                    break;
                }
                this.paintRow_4(g, item, ::jint(x + this.left_1(index)), ::jint(y + this.top_1(index)));
            }
            local count = this.visibleCount_0();
            if ((count > this.capacity_0())) {
                local edge = ::jint(::jint(x + width) - 61);
                ::GDSettingsDialog.box_6(g, edge, ::jint(y + this.bounds[6]), 39, 50, 0x316eaf);
                ::GDSettingsDialog.center_4(g, "^", ::jint(edge + 20), ::jint(::jint(y + this.bounds[6]) + 25));
                ::GDSettingsDialog.box_6(g, edge, ::jint(::jint(y + height) - 89), 39, 50, 0x316eaf);
                ::GDSettingsDialog.center_4(g, "v", ::jint(edge + 20), ::jint(::jint(y + height) - 64));
                ::GDSettingsDialog.text_5(g, ((((::jstr((::jint(this.offset + 1))) + " - ") + ::jstr(::Math.min_2(count, ::jint(this.offset + this.capacity_0())))) + " / ") + ::jstr(count)), ::jint(x + this.bounds[5]), ::jint(y + 139), 0xb5deff);
            }
        } catch (jcaught1) {
            throw jcaught1;
        }
        } catch (jfinally1) {
            if (jfinally1 != ::jfinallyjump) jthrown1 = jfinally1;
        }
            g.setFont_1(original);
            g.setColor_1(color);
        if (jthrown1 != null) throw jthrown1;
        if (jfin1 != null) {
            if (jfin1 == "r:") return jret1;
        }
    }
}

::GDShopDialog_Item <- class(::JObject) {
    static jclassname = "GDShopDialog_Item";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    id = null;
    title = null;
    description = null;
    icon = null;
    category = null;
    base_ = 0;
    currency = null;
    lockReason = null;
    multiplier = 0.0;
    level = 0;
    max = 0;
    equip = false;
    locked = false;

    function initFields_GDShopDialog_Item() {
            ;
            ;
            ;
            ;
            ;
            ;
            this.currency = "Coins";
            this.lockReason = "";
            this.multiplier = 1.0;
            ;
            this.max = 1;
            ;
            ;
    }
        

        function jinit_GDShopDialog_Item_6(id, title, description, price, icon, category) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDShopDialog_Item();
            this.id = id;
            this.title = title;
            this.description = description;
            this.base_ = ::Math.max_2(0, price);
            this.icon = icon;
            this.category = category;
            return this;
        }
        

        function price_0() {
            return ::jint(::Math.min_2(::Integer.staticGet_MAX_VALUE(), ::Math.round_1(((this.base_).tofloat() * ::Math.pow_2(this.multiplier, this.level)))));
        }
        

        function maxed_0() {
            return ((this.max > 0) && (this.level >= this.max));
        }
}


