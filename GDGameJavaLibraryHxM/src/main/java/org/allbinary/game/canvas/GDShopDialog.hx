// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashMap;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDWorldImage;
import org.json.me.JSONObject;
using StringTools;
using jre.lang.JavaStringMethods;

// An in-memory inventory and dialog for game tokens, with no payment or network API. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.canvas) class GDShopDialog {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDShopDialog("", false, false, haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]));
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDShopDialog;
    private static function get_EMPTY() : GDShopDialog { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDShopDialog
    #else
    public static final EMPTY : GDShopDialog = new GDShopDialog("", false, false, haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]))
    #end
    ;
    private final items : ArrayList<GDShopDialog_Item> = new ArrayList();
    private final groups : ArrayList<String> = new ArrayList();
    private final byId : HashMap<String, GDShopDialog_Item> = new HashMap();
    private final equippedField : HashMap<String, String> = new HashMap();
    private final balances : HashMap<String, Null<Int>> = new HashMap();
    private final icons : HashMap<String, haxe.ds.Vector<GDWorldImage>> = new HashMap();
    private final bounds : haxe.ds.Vector<Int>;
    private final title : String;
    private final counter : Bool;
    private final autoEquip : Bool;
    private var page : Int = 0;
    private var offset : Int = 0;
    private var amountField : Int = 0;
    private var last : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var closedField : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var boughtField : String = "";
    private var failureField : String = "";
    public function new(title : String, counter : Bool, autoEquip : Bool, bounds : haxe.ds.Vector<Int>) {
        this.title = title;
        this.counter = counter;
        this.autoEquip = autoEquip;
        this.bounds = bounds;
    }

    public function icon(key : String, texture : haxe.ds.Vector<GDWorldImage>) : Void {
        this.icons.put(key, texture);
    }

    public function money(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.money_String(args[0]);
        }
        if (args.length == 2) {
            this.money_String_int(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: money");
    }

    public function money_String(currency : String) : Int {
        return this.balances.getOrDefault(currency, 0);
    }

    public function amount(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.amount_();
        }
        if (args.length == 1) {
            this.amount_int(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: amount");
    }

    public function amount_() : Int {
        return this.amountField;
    }

    public function count() : Int {
        return this.items.size();
    }

    public function level(id : String) : Int {
        return (this.byId.containsKey(id) ? this.byId.get(id).level : 0);
    }

    public function image(id : String) : String {
        return (this.byId.containsKey(id) ? this.byId.get(id).icon : "");
    }

    public function equipped(group : String) : String {
        return this.equippedField.getOrDefault(group, "");
    }

    public function failure() : String {
        return this.failureField;
    }

    public function bought() : String {
        return this.boughtField;
    }

    public function closed(frame : haxe.Int64) : Bool {
        return this.closedField == frame;
    }

    public function known(id : String) : Bool {
        return this.byId.containsKey(id);
    }

    public function item(id : String) : GDShopDialog_Item {
        return this.byId.get(id);
    }

    public function money_String_int(currency : String, total : Int) : Void {
        this.balances.put(currency, jre.lang.JavaMath.imax(0, total));
    }

    public function amount_int(total : Int) : Void {
        this.amountField = jre.lang.JavaMath.imax(0, total);
    }

    public function reset(layer : GDGameLayer) : Void {
        this.items.clear();
        this.groups.clear();
        this.byId.clear();
        this.equippedField.clear();
        this.balances.clear();
        this.amountField = 0;
        this.closedField = haxe.Int64.ofInt(-1);
        this.last = haxe.Int64.ofInt(-1);
        this.boughtField = "";
        this.failureField = "";
        layer.setVisible(this.counter);
    }

    public function add(id : String, title : String, description : String, price : Int, icon : String, category : String) : Void {
        if ((id.length == 0) || this.byId.containsKey(id)) {
            return;
        }
        final item : GDShopDialog_Item = new GDShopDialog_Item(id, title, description, price, icon, category);
        this.items.add(item);
        this.byId.put(id, item);
        if (!this.groups.contains(category)) {
            this.groups.add(category);
        }
    }

    public function equip(item : GDShopDialog_Item) : Void {
        if (item.equip && item.level > 0) {
            this.equippedField.put(item.category, item.id);
        }
    }

    // throws Exception
    public function save() : String {
        final data : JSONObject = new JSONObject();
        for (jforeachN69969 in jre.lang.JavaIterable.of(this.items)) {
            var item : GDShopDialog_Item = jforeachN69969;
            if (item.level <= 0) {
                continue;
            }
            final state : JSONObject = new JSONObject();
            state.put("level", item.level);
            state.put("equipped", jre.lang.JavaObject.equals(item.id, this.equipped(item.category)));
            data.put(item.id, state);
        }
        return Std.string(data);
    }

    // throws Exception
    public function load(saved : String) : Void {
        if ((saved.length == 0)) {
            return;
        }
        final data : JSONObject = new JSONObject(saved);
        for (jforeachN70421 in jre.lang.JavaIterable.of(this.items)) {
            var item : GDShopDialog_Item = jforeachN70421;
            if (!data.has(item.id)) {
                continue;
            }
            final fields : JSONObject = data.getJSONObject(item.id);
            item.level = jre.lang.JavaMath.max(0, fields.getInt("level"));
            if (fields.getBoolean("equipped")) {
                this.equip(item);
            }
        }
    }

    public function open(layer : GDGameLayer, frame : haxe.Int64) : Void {
        this.page = 0;
        this.offset = 0;
        this.boughtField = "";
        this.failureField = "";
        this.last = frame;
        this.closedField = haxe.Int64.ofInt(-1);
        layer.setVisible(true);
    }

    private function spendTokens(item : GDShopDialog_Item) : Void {
        if (item.locked) {
            this.failureField = "Locked";
            return;
        }
        if (item.maxed()) {
            if (item.equip) {
                this.equip(item);
            } else {
                this.failureField = "MaxLevel";
            }
            return;
        }
        final funds : Int = this.money(item.currency);
        final price : Int = item.price();
        if (funds < price) {
            this.failureField = "NotEnoughMoney";
            return;
        }
        this.money(item.currency, funds - price);
        jre.lang.JavaField.op(item.level++);
        if (this.autoEquip) {
            this.equip(item);
        }
        this.boughtField = item.id;
    }

    private function current(item : GDShopDialog_Item) : Bool {
        return this.groups.isEmpty() || jre.lang.JavaObject.equals(this.groups.get(this.page), item.category);
    }

    private function columns() : Int {
        return jre.lang.JavaMath.imax(1, this.bounds[2]);
    }

    private function rowHeight() : Int {
        return (this.columns() > 1 ? jre.lang.JavaMath.imin(this.bounds[8], Std.int((this.bounds[20] - this.bounds[3]) / 2)) : this.bounds[8]);
    }

    private function capacity() : Int {
        return jre.lang.JavaNumber.toInt(this.columns() * jre.lang.JavaMath.imax(1, jre.lang.JavaMath.idiv((this.bounds[20] + this.bounds[3]), (this.rowHeight() + this.bounds[3]))));
    }

    private function left(index : Int) : Int {
        return this.bounds[5] + jre.lang.JavaMath.irem(index, this.columns()) * (this.bounds[7] + this.bounds[4]);
    }

    private function top(index : Int) : Int {
        return this.bounds[6] + jre.lang.JavaMath.idiv(index, this.columns()) * (this.rowHeight() + this.bounds[3]);
    }

    private function visibleCount() : Int {
        var size : Int = 0;
        for (jforeachN72442 in jre.lang.JavaIterable.of(this.items)) {
            var item : GDShopDialog_Item = jforeachN72442;
            if (this.current(item)) {
                size++;
            }
        }
        return size;
    }

    public function input(state : GDInstructionState, layer : GDGameLayer) : Void {
        if (this.counter || this.last == state.frameIndex()) {
            return;
        }
        this.last = state.frameIndex();
        this.boughtField = "";
        this.failureField = "";
        if (!layer.isVisible()) {
            return;
        }
        final x : Int = state.dialogCoordinate(layer, true);
        final y : Int = state.dialogCoordinate(layer, false);
        if (state.justPressed("Escape") || (x >= this.bounds[13] && x < this.bounds[13] + this.bounds[15] && y >= this.bounds[14] && y < this.bounds[14] + this.bounds[16])) {
            this.closedField = this.last;
            layer.setVisible(false);
            return;
        }
        if (this.groups.size() > 1 && x >= this.bounds[9] && y >= this.bounds[10] && y < this.bounds[10] + this.bounds[12]) {
            final tab : Int = jre.lang.JavaMath.idiv((x - this.bounds[9]), (this.bounds[11] + this.bounds[4]));
            if (tab < this.groups.size()) {
                this.page = tab;
                this.offset = 0;
            }
            return;
        }
        final size : Int = this.visibleCount();
        if (size > this.capacity()) {
            final edge : Bool = x >= this.bounds[0] - 66 && x < this.bounds[0] && y >= this.bounds[6];
            if (state.justPressed("Up") || (edge && y < Std.int(this.bounds[1] / 2))) {
                this.offset = jre.lang.JavaMath.imax(0, this.offset - this.columns());
                return;
            }
            if (state.justPressed("Down") || edge) {
                if (this.offset + this.capacity() < size) {
                    this.offset += this.columns();
                }
                return;
            }
        }
        if (x < 0 || y < 0) {
            return;
        }
        var available : Int = 0;
        for (jforeachN74173 in jre.lang.JavaIterable.of(this.items)) {
            var item : GDShopDialog_Item = jforeachN74173;
            if (!this.current(item)) {
                continue;
            }
            final index : Int = available++ - this.offset;
            if (index < 0) {
                continue;
            }
            if (index >= this.capacity()) {
                break;
            }
            final left : Int = this.left(index);
            final top : Int = this.top(index);
            if (x >= left && x < left + this.bounds[7] && y >= top && y < top + this.rowHeight()) {
                this.spendTokens(item);
                return;
            }
        }
    }

    private function glyph(g : Graphics, key : String, x : Int, y : Int, size : Int) : Void {
        if (this.icons.containsKey(key)) {
            this.icons.get(key)[0].draw(g, x, y, 0, size, size);
        }
    }

    private function paintRow(g : Graphics, item : GDShopDialog_Item, left : Int, top : Int) : Void {
        final w : Int = this.bounds[7];
        final h : Int = this.rowHeight();
        GDSettingsDialog.box(g, left, top, w, h, (item.locked ? 0x503b54 : 0x283f5e));
        final state : String = (item.locked ? item.lockReason : (item.maxed() ? ((jre.lang.JavaObject.equals(item.id, this.equipped(item.category)) ? "Equipped" : (item.equip ? "Equip" : "Owned"))) : item.price() + " " + jre.lang.JavaField.text(item.currency)));
        if (this.columns() == 1) {
            this.glyph(g, item.icon, left + 14, top + Std.int((h - 54) / 2), 54);
            GDSettingsDialog.text(g, item.title + ((item.max > 1 ? "   " + jre.lang.JavaField.text(item.level) + "/" + jre.lang.JavaField.text(item.max) : "")), left + 86, top + Std.int(h / 3), 0xffffff);
            GDSettingsDialog.text(g, item.description, left + 86, top + Std.int(2 * h / 3), 0x99c4ef);
            GDSettingsDialog.box(g, left + w - 177, top + 16, 158, h - 32, (item.locked ? 0x7e4863 : 0x1b7260));
            GDSettingsDialog.center(g, state, left + w - 98, top + Std.int(h / 2));
        } else {
            final center : Int = left + Std.int(w / 2);
            this.glyph(g, item.icon, center - 40, top + 22, 80);
            GDSettingsDialog.center(g, item.title, center, top + 122);
            GDSettingsDialog.box(g, left + 8, top + h - 63, w - 16, 50, 0x1b7260);
            GDSettingsDialog.center(g, state, center, top + h - 38);
        }
    }

    public static function paintNotice(g : Graphics, x : Int, y : Int, message : String) : Void {
        final font : Font = g.getFont();
        final color : Int = g.getColor();
        var jfin_N76710 : Int = 0; var jfinExc_N76710 : Dynamic = null;
        do {
            try {
            {
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 26));
            final w : Int = jre.lang.JavaNumber.toInt(g.getFont().stringWidth(message) + 22);
            GDSettingsDialog.box(g, x - Std.int(w / 2), y - 20, w, 40, 0x18354e);
            GDSettingsDialog.center(g, message, x, y);
        }
            } catch (jfinx_N76710 : Dynamic) { jfin_N76710 = 1; jfinExc_N76710 = jfinx_N76710; }
        } while (false);
        {
            g.setFont(font);
            g.setColor(color);
        }
        if (jfin_N76710 == 1) throw jfinExc_N76710;
    }

    public function paint(g : Graphics, x : Int, y : Int) : Void {
        final original : Font = g.getFont();
        final color : Int = g.getColor();
        final width : Int = this.bounds[0];
        final height : Int = this.bounds[1];
        var jfin_N77405 : Int = 0; var jfinExc_N77405 : Dynamic = null;
        do {
            try {
            {
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
            if (this.counter) {
                GDSettingsDialog.box(g, x + 5, y + 5, width - 10, height - 10, 0x162944);
                this.glyph(g, this.title, x + 13, y + 7, 32);
                GDSettingsDialog.text(g, Std.string(this.amountField), x + 51, y + Std.int(height / 2), 0xffffff);
                { jfin_N77405 = 2; break; }
            }
            GDSettingsDialog.box(g, x + 15, y + 15, width - 30, height - 30, 0x18263a);
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30));
            GDSettingsDialog.text(g, this.title, x + this.bounds[5], y + 64, 0xffffff);
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
            GDSettingsDialog.text(g, "Coins " + this.money_String("Coins") + "     Gems " + this.money_String("Gems"), x + Std.int(width / 2), y + 64, 0xfadb77);
            GDSettingsDialog.box(g, x + this.bounds[13], y + this.bounds[14], this.bounds[15], this.bounds[16], 0x9b4564);
            GDSettingsDialog.center(g, "X", x + this.bounds[13] + Std.int(this.bounds[15] / 2), y + this.bounds[14] + Std.int(this.bounds[16] / 2));
            if (this.groups.size() > 1) {
                for (i in 0...this.groups.size()) {
                    final tab : Int = x + this.bounds[9] + i * (this.bounds[11] + this.bounds[4]);
                    GDSettingsDialog.box(g, tab, y + this.bounds[10], this.bounds[11], this.bounds[12], (this.page == i ? 0x3574aa : 0x324763));
                    GDSettingsDialog.center(g, this.groups.get(i), tab + Std.int(this.bounds[11] / 2), y + this.bounds[10] + Std.int(this.bounds[12] / 2));
                }
            }
            var available : Int = 0;
            for (jforeachN79262 in jre.lang.JavaIterable.of(this.items)) {
                var item : GDShopDialog_Item = jforeachN79262;
                if (!this.current(item)) {
                    continue;
                }
                final index : Int = available++ - this.offset;
                if (index < 0) {
                    continue;
                }
                if (index >= this.capacity()) {
                    break;
                }
                this.paintRow(g, item, x + this.left(index), y + this.top(index));
            }
            final count : Int = this.visibleCount();
            if (count > this.capacity()) {
                final edge : Int = x + width - 61;
                GDSettingsDialog.box(g, edge, y + this.bounds[6], 39, 50, 0x316eaf);
                GDSettingsDialog.center(g, "^", edge + 20, y + this.bounds[6] + 25);
                GDSettingsDialog.box(g, edge, y + height - 89, 39, 50, 0x316eaf);
                GDSettingsDialog.center(g, "v", edge + 20, y + height - 64);
                GDSettingsDialog.text(g, (this.offset + 1) + " - " + jre.lang.JavaMath.imin(count, this.offset + this.capacity()) + " / " + count, x + this.bounds[5], y + 139, 0xb5deff);
            }
        }
            } catch (jfinx_N77405 : Dynamic) { jfin_N77405 = 1; jfinExc_N77405 = jfinx_N77405; }
        } while (false);
        {
            g.setFont(original);
            g.setColor(color);
        }
        if (jfin_N77405 == 1) throw jfinExc_N77405;
        if (jfin_N77405 == 2) return;
    }

}

