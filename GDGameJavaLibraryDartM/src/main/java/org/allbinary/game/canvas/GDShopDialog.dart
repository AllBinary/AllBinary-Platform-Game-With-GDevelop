// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';
import 'package:allbinary/org/json/me/JSONObject.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSettingsDialog.dart' hide Item;

// An in-memory inventory and dialog for game tokens, with no payment or network API. 
class GDShopDialog {
    static final GDShopDialog EMPTY = GDShopDialog("", false, false, jTagJavaArray('INT', List<int>.filled(0, 0)));
    dynamic items;
    late ArrayList groups;
    late HashMap byId;
    late HashMap equipped_jfield;
    late HashMap balances;
    late HashMap icons;
    dynamic bounds;
    dynamic title;
    bool counter = false;
    bool autoEquip = false;
    int page = 0;
    int offset = 0;
    int amount_jfield = 0;
    int last = 0;
    int closed_jfield = 0;
    late String bought_jfield;
    late String failure_jfield;

    // Java field initializers run after the base constructor
    void initFieldsGDShopDialog() {
    this.items = ArrayList();
    this.groups = ArrayList();
    this.byId = HashMap();
    this.equipped_jfield = HashMap();
    this.balances = HashMap();
    this.icons = HashMap();
    
    
    
    
    this.page = 0;
    this.offset = 0;
    this.amount_jfield = 0;
    this.last = -1;
    this.closed_jfield = -1;
    this.bought_jfield = "";
    this.failure_jfield = "";
    }
    

    GDShopDialog(String title, bool counter, bool autoEquip, List<int> bounds) {
        this.initFieldsGDShopDialog();
        this.title = title;
        this.counter = counter;
        this.autoEquip = autoEquip;
        this.bounds = bounds;
    }
    

    void icon(String key, List<GDWorldImage?> texture) {
        this.icons.put(key, texture);
    }
    

    dynamic money([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<String>(p0)) {
            return this.money$1(p0);
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0) && p1 is int) {
            return this.money$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'money');
    }

    int money$1(dynamic currency) {
        return this.balances.getOrDefault(currency, 0);
    }
    

    dynamic amount([dynamic p0 = jnone]) {
        if (identical(p0, jnone)) {
            return this.amount$0();
        }
        if (!identical(p0, jnone) && p0 is int) {
            return this.amount$1(p0);
        }
        throw JException('NoSuchMethodError', 'amount');
    }

    int amount$0() {
        return this.amount_jfield;
    }
    

    int count() {
        return this.items.size();
    }
    

    int level(dynamic id) {
        return (this.byId.containsKey(id) ? this.byId.get(id).level : 0);
    }
    

    String image(dynamic id) {
        return (this.byId.containsKey(id) ? this.byId.get(id).icon : "");
    }
    

    String equipped(dynamic group) {
        return this.equipped_jfield.getOrDefault(group, "");
    }
    

    String failure() {
        return this.failure_jfield;
    }
    

    String bought() {
        return this.bought_jfield;
    }
    

    bool closed(int frame) {
        return this.closed_jfield == frame;
    }
    

    bool known(dynamic id) {
        return this.byId.containsKey(id);
    }
    

    Item item(dynamic id) {
        return this.byId.get(id);
    }
    

    void money$2(dynamic currency, int total) {
        this.balances.put(currency, (0 > total ? 0 : total));
    }
    

    void amount$1(int total) {
        this.amount_jfield = (0 > total ? 0 : total);
    }
    

    void reset(GDGameLayer layer) {
        this.items.clear();
        this.groups.clear();
        this.byId.clear();
        this.equipped_jfield.clear();
        this.balances.clear();
        this.amount_jfield = 0;
        this.closed_jfield = -1;
        this.last = -1;
        this.bought_jfield = "";
        this.failure_jfield = "";
        layer.setVisible(this.counter);
    }
    

    void add(dynamic id, dynamic title, dynamic description, int price, dynamic icon, dynamic category) {
        if (id.isEmpty || this.byId.containsKey(id)) {
            return;
        }
        final Item item = Item(id, title, description, price, icon, category);
        this.items.add(item);
        this.byId.put(id, item);
        if (!this.groups.contains(category)) {
            this.groups.add(category);
        }
    }
    

    void equip(Item item) {
        if (item.equip && item.level > 0) {
            this.equipped_jfield.put(item.category, item.id);
        }
    }
    

    String save() {
        final JSONObject data = JSONObject();
        for (Item item in jiterate<Item>(this.items)) {
            if (item.level <= 0) {
                continue;
            }
            final JSONObject state = JSONObject();
            state.put("level", item.level);
            state.put("equipped", (item.id == this.equipped(item.category)));
            data.put(item.id, state);
        }
        return jToString(data);
    }
    

    void load(dynamic saved) {
        if (saved.isEmpty) {
            return;
        }
        final JSONObject data = JSONObject.with1_3(saved);
        for (Item item in jiterate<Item>(this.items)) {
            if (!data.has(item.id)) {
                continue;
            }
            final JSONObject fields = data.getJSONObject(item.id);
            item.level = JMath.maxInt(0, fields.getInt("level"));
            if (fields.getBoolean("equipped")) {
                this.equip(item);
            }
        }
    }
    

    void open(GDGameLayer layer, int frame) {
        this.page = 0;
        this.offset = 0;
        this.bought_jfield = "";
        this.failure_jfield = "";
        this.last = frame;
        this.closed_jfield = -1;
        layer.setVisible(true);
    }
    

    void spendTokens(Item item) {
        if (item.locked) {
            this.failure_jfield = "Locked";
            return;
        }
        if (item.maxed()) {
            if (item.equip) {
                this.equip(item);
            } else {
                this.failure_jfield = "MaxLevel";
            }
            return;
        }
        final int funds = this.money(item.currency);
        final int price = item.price();
        if (funds < price) {
            this.failure_jfield = "NotEnoughMoney";
            return;
        }
        this.money(item.currency, jint(funds - price));
        item.level = jint(item.level + 1);
        if (this.autoEquip) {
            this.equip(item);
        }
        this.bought_jfield = item.id;
    }
    

    bool current(Item item) {
        return this.groups.isEmpty() || (this.groups.get(this.page) == item.category);
    }
    

    int columns() {
        return JMath.maxInt(1, this.bounds[2]);
    }
    

    int rowHeight() {
        return (this.columns() > 1 ? JMath.minInt(this.bounds[8], jint((this.bounds[20] - (this.bounds[3] as int))) ~/ 2) : this.bounds[8]);
    }
    

    int capacity() {
        return jint(this.columns() * (JMath.maxInt(1, jint(jint((this.bounds[20] + (this.bounds[3] as int))) ~/ jint((this.rowHeight() + (this.bounds[3] as int))))) as int));
    }
    

    int left(int index) {
        return jint(this.bounds[5] + (index).remainder((this.columns() as int)) * ((this.bounds[7] + (this.bounds[4] as int)) as int));
    }
    

    int top(int index) {
        return jint(this.bounds[6] + index ~/ this.columns() * ((this.rowHeight() + (this.bounds[3] as int)) as int));
    }
    

    int visibleCount() {
        int size = 0;
        for (Item item in jiterate<Item>(this.items)) {
            if (this.current(item)) {
                size = jint(size + 1);
            }
        }
        return size;
    }
    

    void input(dynamic state, GDGameLayer layer) {
        if (this.counter || this.last == state.frameIndex()) {
            return;
        }
        this.last = state.frameIndex();
        this.bought_jfield = "";
        this.failure_jfield = "";
        if (!layer.isVisible()) {
            return;
        }
        final int x = state.dialogCoordinate(layer, true);
        final int y = state.dialogCoordinate(layer, false);
        if (state.justPressed("Escape") || (x >= this.bounds[13] && x < jint(this.bounds[13] + (this.bounds[15] as int)) && y >= this.bounds[14] && y < jint(this.bounds[14] + (this.bounds[16] as int)))) {
            this.closed_jfield = this.last;
            layer.setVisible(false);
            return;
        }
        if (this.groups.size() > 1 && x >= this.bounds[9] && y >= this.bounds[10] && y < jint(this.bounds[10] + (this.bounds[12] as int))) {
            final int tab = jint(jint((x - (this.bounds[9] as int))) ~/ jint((this.bounds[11] + (this.bounds[4] as int))));
            if (tab < this.groups.size()) {
                this.page = tab;
                this.offset = 0;
            }
            return;
        }
        final int size = this.visibleCount();
        if (size > this.capacity()) {
            final bool edge = x >= jint(this.bounds[0] - 66) && x < this.bounds[0] && y >= this.bounds[6];
            if (state.justPressed("Up") || (edge && y < this.bounds[1] ~/ 2)) {
                this.offset = JMath.maxInt(0, jint(this.offset - (this.columns() as int)));
                return;
            }
            if (state.justPressed("Down") || edge) {
                if (jint(this.offset + (this.capacity() as int)) < size) {
                    this.offset = jint(this.offset + (this.columns() as int));
                }
                return;
            }
        }
        if (x < 0 || y < 0) {
            return;
        }
        int available = 0;
        for (Item item in jiterate<Item>(this.items)) {
            if (!this.current(item)) {
                continue;
            }
            final int index = jint(jold(available, available = jint(available + 1)) - this.offset);
            if (index < 0) {
                continue;
            }
            if (index >= this.capacity()) {
                break;
            }
            final int left = this.left(index);
            final int top = this.top(index);
            if (x >= left && x < jint(left + (this.bounds[7] as int)) && y >= top && y < jint(top + (this.rowHeight() as int))) {
                this.spendTokens(item);
                return;
            }
        }
    }
    

    void glyph(dynamic g, String key, int x, int y, int size) {
        if (this.icons.containsKey(key)) {
            this.icons.get(key)[0]!.draw(g, x, y, 0, size, size);
        }
    }
    

    void paintRow(dynamic g, Item item, int left, int top) {
        final int w = this.bounds[7];
        final int h = this.rowHeight();
        GDSettingsDialog.box(g, left, top, w, h, (item.locked ? 0x503b54 : 0x283f5e));
        final String state = (item.locked ? item.lockReason : (item.maxed() ? (((item.id == this.equipped(item.category)) ? "Equipped" : (item.equip ? "Equip" : "Owned"))) : jstr(item.price()) + " " + jfieldstr(() => item.currency)));
        if (this.columns() == 1) {
            this.glyph(g, item.icon, jint(left + 14), jint(top + jint((h - 54)) ~/ 2), 54);
            GDSettingsDialog.text(g, jfieldstr(() => item.title) + jstr(((item.max > 1 ? "   " + jstr(item.level) + "/" + jstr(item.max) : ""))), jint(left + 86), jint(top + h ~/ 3), 0xffffff);
            GDSettingsDialog.text(g, item.description, jint(left + 86), jint(top + jint(2 * h) ~/ 3), 0x99c4ef);
            GDSettingsDialog.box(g, jint(left + w - 177), jint(top + 16), 158, jint(h - 32), (item.locked ? 0x7e4863 : 0x1b7260));
            GDSettingsDialog.center(g, state, jint(left + w - 98), jint(top + h ~/ 2));
        } else {
            final int center = jint(left + w ~/ 2);
            this.glyph(g, item.icon, jint(center - 40), jint(top + 22), 80);
            GDSettingsDialog.center(g, item.title, center, jint(top + 122));
            GDSettingsDialog.box(g, jint(left + 8), jint(top + h - 63), jint(w - 16), 50, 0x1b7260);
            GDSettingsDialog.center(g, state, center, jint(top + h - 38));
        }
    }
    

    static void paintNotice(dynamic g, int x, int y, String message) {
        final dynamic font = g.getFont();
        final int color = g.getColor();
        try {
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 26));
            final int w = jint(g.getFont().stringWidth(message) + 22);
            GDSettingsDialog.box(g, jint(x - w ~/ 2), jint(y - 20), w, 40, 0x18354e);
            GDSettingsDialog.center(g, message, x, y);
        } finally {
            g.setFont(font);
            g.setColor(color);
        }
    }
    

    void paint(dynamic g, int x, int y) {
        final dynamic original = g.getFont();
        final int color = g.getColor();
        final int width = this.bounds[0];
        final int height = this.bounds[1];
        try {
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
            if (this.counter) {
                GDSettingsDialog.box(g, jint(x + 5), jint(y + 5), jint(width - 10), jint(height - 10), 0x162944);
                this.glyph(g, this.title, jint(x + 13), jint(y + 7), 32);
                GDSettingsDialog.text(g, jstr(this.amount_jfield), jint(x + 51), jint(y + height ~/ 2), 0xffffff);
                return;
            }
            GDSettingsDialog.box(g, jint(x + 15), jint(y + 15), jint(width - 30), jint(height - 30), 0x18263a);
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30));
            GDSettingsDialog.text(g, this.title, jint(x + (this.bounds[5] as int)), jint(y + 64), 0xffffff);
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
            GDSettingsDialog.text(g, "Coins " + jstr(this.money("Coins")) + "     Gems " + jstr(this.money("Gems")), jint(x + width ~/ 2), jint(y + 64), 0xfadb77);
            GDSettingsDialog.box(g, jint(x + (this.bounds[13] as int)), jint(y + (this.bounds[14] as int)), this.bounds[15], this.bounds[16], 0x9b4564);
            GDSettingsDialog.center(g, "X", jint(x + (this.bounds[13] as int) + (this.bounds[15] ~/ 2 as int)), jint(y + (this.bounds[14] as int) + (this.bounds[16] ~/ 2 as int)));
            if (this.groups.size() > 1) {
                for (int i = 0; i < this.groups.size(); i++) {
                    final int tab = jint(x + (this.bounds[9] as int) + i * ((this.bounds[11] + (this.bounds[4] as int)) as int));
                    GDSettingsDialog.box(g, tab, jint(y + (this.bounds[10] as int)), this.bounds[11], this.bounds[12], (this.page == i ? 0x3574aa : 0x324763));
                    GDSettingsDialog.center(g, this.groups.get(i), jint(tab + (this.bounds[11] ~/ 2 as int)), jint(y + (this.bounds[10] as int) + (this.bounds[12] ~/ 2 as int)));
                }
            }
            int available = 0;
            for (Item item in jiterate<Item>(this.items)) {
                if (!this.current(item)) {
                    continue;
                }
                final int index = jint(jold(available, available = jint(available + 1)) - this.offset);
                if (index < 0) {
                    continue;
                }
                if (index >= this.capacity()) {
                    break;
                }
                this.paintRow(g, item, jint(x + (this.left(index) as int)), jint(y + (this.top(index) as int)));
            }
            final int count = this.visibleCount();
            if (count > this.capacity()) {
                final int edge = jint(x + width - 61);
                GDSettingsDialog.box(g, edge, jint(y + (this.bounds[6] as int)), 39, 50, 0x316eaf);
                GDSettingsDialog.center(g, "^", jint(edge + 20), jint(y + (this.bounds[6] as int) + 25));
                GDSettingsDialog.box(g, edge, jint(y + height - 89), 39, 50, 0x316eaf);
                GDSettingsDialog.center(g, "v", jint(edge + 20), jint(y + height - 64));
                GDSettingsDialog.text(g, jstr(jint((this.offset + 1))) + " - " + jstr(JMath.minInt(count, jint(this.offset + (this.capacity() as int)))) + " / " + jstr(count), jint(x + (this.bounds[5] as int)), jint(y + 139), 0xb5deff);
            }
        } finally {
            g.setFont(original);
            g.setColor(color);
        }
    }
}

class Item {
    dynamic id;
    dynamic title;
    dynamic description;
    dynamic icon;
    dynamic category;
    int base = 0;
    dynamic currency;
    late String lockReason;
    double multiplier = 0.0;
    int level = 0;
    int max = 0;
    bool equip = false;
    bool locked = false;

    // Java field initializers run after the base constructor
    void initFieldsItem() {
        
        
        
        
        
        
        this.currency = "Coins";
        this.lockReason = "";
        this.multiplier = 1.0;
        this.level = 0;
        this.max = 1;
        this.equip = false;
        this.locked = false;
    }
        

        Item(dynamic id, dynamic title, dynamic description, int price, dynamic icon, dynamic category) {
            this.initFieldsItem();
            this.id = id;
            this.title = title;
            this.description = description;
            this.base = (0 > price ? 0 : price);
            this.icon = icon;
            this.category = category;
        }
        

        int price() {
            return jint(JMath.minInt(Integer.MAX_VALUE, JMath.round((this.base).toDouble() * JMath.pow(this.multiplier, (this.level).toDouble()))));
        }
        

        bool maxed() {
            return this.max > 0 && this.level >= this.max;
        }
}

