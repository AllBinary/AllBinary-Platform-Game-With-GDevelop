// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashMap;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.json.me.JSONObject;
using StringTools;
using jre.lang.JavaStringMethods;

// Original dialog bounds and labels, shared settings by storage name. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.canvas) class GDSettingsDialog {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDSettingsDialog(false, false, false, false, "", "", "", haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]));
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDSettingsDialog;
    private static function get_EMPTY() : GDSettingsDialog { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDSettingsDialog
    #else
    public static final EMPTY : GDSettingsDialog = new GDSettingsDialog(false, false, false, false, "", "", "", haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]))
    #end
    ;
    private static final SLIDER : Int = 0;
    private static final TOGGLE : Int = 1;
    private static final CHOICE : Int = 2;
    private final pause : Bool;
    private final freeze : Bool;
    private final save : Bool;
    private final closeOnEscape : Bool;
    private final title : String;
    private final storage : String;
    private final resetLabel : String;
    private final bounds : haxe.ds.Vector<Int>;
    private final buttons : haxe.ds.Vector<String>;
    private final rows : ArrayList<GDSettingsDialog_Row> = new ArrayList();
    private final categories : ArrayList<String> = new ArrayList();
    private var pageField : Int = 0;
    private var selection : Int = 0;
    private var first : Int = 0;
    private var previousScale : Float = 1.0;
    private var lastInput : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var changedField : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var movedField : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var closed : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var clickedField : String = "";
    public function new(pause : Bool, freeze : Bool, save : Bool, closeOnEscape : Bool, title : String, storage : String, resetLabel : String, bounds : haxe.ds.Vector<Int>, buttons : haxe.ds.Vector<String>) {
        this.pause = pause;
        this.freeze = freeze;
        this.save = save;
        this.closeOnEscape = closeOnEscape;
        this.title = title;
        this.storage = storage;
        this.resetLabel = resetLabel;
        this.bounds = bounds;
        this.buttons = buttons;
    }

    // throws Exception
    private function add(state : GDInstructionState, item : GDSettingsDialog_Item, caption : String, category : String) : Void {
        for (jforeachN70718 in jre.lang.JavaIterable.of(this.rows)) {
            var row : GDSettingsDialog_Row = jforeachN70718;
            if (jre.lang.JavaObject.equals(row.item.id, item.id)) {
                return;
            }
        }
        final shared : GDSettingsDialog_Item = state.dialogs.register(state, this, item);
        this.rows.add(new GDSettingsDialog_Row(shared, caption, category));
        if (!this.categories.contains(category)) {
            this.categories.add(category);
        }
    }

    // throws Exception
    public function slider(state : GDInstructionState, id : String, label : String, low : Float, high : Float, initial : Float, step : Float, suffix : String, group : String) : Void {
        this.add(state, new GDSettingsDialog_Item(GDSettingsDialog.SLIDER, id, low, high, step, initial, haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]), suffix), label, group);
    }

    // throws Exception
    public function toggle(state : GDInstructionState, id : String, label : String, on : Bool, group : String) : Void {
        this.add(state, new GDSettingsDialog_Item(GDSettingsDialog.TOGGLE, id, 0, 1, 1, (on ? 1 : 0), haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]), ""), label, group);
    }

    // throws Exception
    public function choice(state : GDInstructionState, id : String, label : String, values : String, initial : Int, group : String) : Void {
        final options : haxe.ds.Vector<String> = jre.lang.JavaString.split(values, ",");
        this.add(state, new GDSettingsDialog_Item(GDSettingsDialog.CHOICE, id, 0, options.length - 1, 1, initial, options, ""), label, group);
    }

    public function describe(id : String, text : String) : Void {
        for (jforeachN72227 in jre.lang.JavaIterable.of(this.rows)) {
            var row : GDSettingsDialog_Row = jforeachN72227;
            if (jre.lang.JavaObject.equals(row.item.id, id)) {
                row.description = text;
            }
        }
    }

    public function reset(layer : GDGameLayer) : Void {
        this.rows.clear();
        this.categories.clear();
        this.lastInput = haxe.Int64.ofInt(-1);
        this.closed = haxe.Int64.ofInt(-1);
        this.movedField = haxe.Int64.ofInt(-1);
        this.changedField = haxe.Int64.ofInt(-1);
        this.clickedField = "";
        layer.setVisible(false);
    }

    public function open(state : GDInstructionState, layer : GDGameLayer) : Void {
        if (!layer.isVisible() && this.freeze) {
            this.previousScale = jre.lang.JavaNumber.toFloat(state.timeScale);
            state.timeScale = 0;
        }
        if (!this.pause) {
            state.dialogs.active = this.storage;
        }
        this.pageField = 0;
        this.selection = 0;
        this.first = 0;
        this.lastInput = state.frameIndex();
        this.closed = haxe.Int64.ofInt(-1);
        this.clickedField = "";
        layer.setVisible(true);
    }

    private function close(state : GDInstructionState, layer : GDGameLayer) : Void {
        if (this.freeze) {
            state.timeScale = this.previousScale;
        }
        this.closed = state.frameIndex();
        layer.setVisible(false);
    }

    public function page() : Int {
        return this.pageField;
    }

    public function rowCount() : Int {
        return this.rows.size();
    }

    public function wasClosed(frame : haxe.Int64) : Bool {
        return this.closed == frame;
    }

    public function moved(frame : haxe.Int64) : Bool {
        return this.movedField == frame;
    }

    public function changed(frame : haxe.Int64) : Bool {
        return this.changedField == frame;
    }

    public function clicked(name : String) : Bool {
        return !(name.length == 0) && (this.clickedField.toLowerCase() == name.toLowerCase());
    }

    private function count() : Int {
        if (this.pause) {
            return this.buttons.length;
        }
        if (this.categories.isEmpty()) {
            return 0;
        }
        var count : Int = 0;
        final category : String = this.categories.get(this.pageField);
        for (jforeachN73949 in jre.lang.JavaIterable.of(this.rows)) {
            var row : GDSettingsDialog_Row = jforeachN73949;
            if (jre.lang.JavaObject.equals(row.category, category)) {
                count++;
            }
        }
        return count;
    }

    private function row(index : Int) : GDSettingsDialog_Row {
        final category : String = this.categories.get(this.pageField);
        var current : Int = 0;
        for (jforeachN74196 in jre.lang.JavaIterable.of(this.rows)) {
            var row : GDSettingsDialog_Row = jforeachN74196;
            if (jre.lang.JavaObject.equals(row.category, category) && current++ == index) {
                return row;
            }
        }
        throw new IndexOutOfBoundsException("Settings row " + index);
    }

    private function capacity() : Int {
        if (this.pause) {
            return this.buttons.length;
        }
        return jre.lang.JavaMath.imax(1, jre.lang.JavaMath.idiv((this.bounds[22] + this.bounds[2]), (this.bounds[6] + this.bounds[2])));
    }

    private function top(index : Int) : Int {
        return this.bounds[4] + (index - this.first) * (this.bounds[6] + this.bounds[2]);
    }

    private static function contains(bounds : haxe.ds.Vector<Int>, offset : Int, x : Int, y : Int) : Bool {
        return x >= bounds[offset] && y >= bounds[offset + 1] && x < bounds[offset] + bounds[offset + 2] && y < bounds[offset + 1] + bounds[offset + 3];
    }

    // throws Exception
    private function adjust(state : GDInstructionState, item : GDSettingsDialog_Item, desired : Float) : Void {
        final previous : Float = jre.lang.JavaNumber.toFloat(item.value);
        item.assign(desired);
        if (previous != item.value) {
            this.changedField = state.frameIndex();
            state.dialogs.write(state, this, item);
        }
    }

    private function select(state : GDInstructionState, index : Int) : Void {
        if (this.selection != index) {
            this.movedField = state.frameIndex();
        }
        this.selection = index;
        this.first = jre.lang.JavaMath.max(0, jre.lang.JavaMath.imin(this.first, index));
        if (index >= this.first + this.capacity()) {
            this.first = index - this.capacity() + 1;
        }
    }

    // throws Exception
    public function input(state : GDInstructionState, layer : GDGameLayer) : Void {
        final frame : haxe.Int64 = state.frameIndex();
        if (this.lastInput == frame) {
            return;
        }
        this.lastInput = frame;
        this.clickedField = "";
        if (!layer.isVisible()) {
            return;
        }
        final px : Int = state.dialogCoordinate(layer, true);
        final py : Int = state.dialogCoordinate(layer, false);
        if ((this.closeOnEscape && state.justPressed("Escape")) || (!this.pause && GDSettingsDialog.contains(this.bounds, 11, px, py))) {
            this.close(state, layer);
            return;
        }
        if (!this.pause) {
            if (GDSettingsDialog.contains(this.bounds, 15, px, py)) {
                for (jforeachN76347 in jre.lang.JavaIterable.of(this.rows)) {
                    var row : GDSettingsDialog_Row = jforeachN76347;
                    this.adjust(state, row.item, row.item.initial);
                }
                return;
            }
            if (this.categories.size() > 1 && py >= this.bounds[8] && py < this.bounds[8] + this.bounds[10] && px >= this.bounds[7]) {
                final requested : Int = jre.lang.JavaMath.idiv((px - this.bounds[7]), (this.bounds[9] + this.bounds[2]));
                if (requested < this.categories.size() && requested != this.pageField) {
                    this.pageField = requested;
                    this.first = 0;
                    this.selection = 0;
                    this.movedField = frame;
                }
                return;
            }
        }
        final count : Int = this.count();
        if (count == 0) {
            return;
        }
        if (state.justPressed("Up") || state.justPressed("w")) {
            this.select(state, jre.lang.JavaMath.irem((this.selection + count - 1), count));
        }
        if (state.justPressed("Down") || state.justPressed("s")) {
            this.select(state, jre.lang.JavaMath.irem((this.selection + 1), count));
        }
        final left : Int = this.bounds[3];
        final width : Int = this.bounds[5];
        var hit : Bool = false;
        if (px >= left && px < left + width) {
            for (i in this.first...jre.lang.JavaMath.imin(count, this.first + this.capacity())) {
                if (py >= this.top(i) && py < this.top(i) + this.bounds[6]) {
                    this.select(state, i);
                    hit = true;
                    break;
                }
            }
        }
        final confirm : Bool = state.justPressed("Return") || state.justPressed("Space");
        if (this.pause) {
            if (hit || confirm) {
                this.clickedField = this.buttons[this.selection];
                this.close(state, layer);
            }
            return;
        }
        final previous : Bool = state.justPressed("Left") || state.justPressed("a");
        final next : Bool = state.justPressed("Right") || state.justPressed("d");
        if (!hit && !previous && !next && !confirm) {
            return;
        }
        final item : GDSettingsDialog_Item = this.row(this.selection).item;
        if (item.kind == GDSettingsDialog.TOGGLE) {
            this.adjust(state, item, (item.value >= 0.5 ? 0 : 1));
        } else if (item.kind == GDSettingsDialog.CHOICE) {
            final step : Int = (previous || hit && px < left + Std.int(width * 3 / 5) ? -1 : 1);
            final size : Int = item.choices.length;
            if (size > 0) {
                this.adjust(state, item, jre.lang.JavaMath.irem((jre.lang.JavaNumber.toInt(item.value) + size + step), size));
            }
        } else if (hit) {
            final sliderLeft : Int = left + Std.int(width / 2);
            final fraction : Float = (px - sliderLeft) / jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.imax(1, Std.int(width / 2) - 100));
            this.adjust(state, item, item.low + (item.high - item.low) * jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(1, fraction)));
        } else if (!confirm) {
            this.adjust(state, item, item.value + ((previous ? -item.step : item.step)));
        }
    }

    public static function box(g : Graphics, left : Int, top : Int, w : Int, h : Int, color : Int) : Void {
        if (w <= 0 || h <= 0) {
            return;
        }
        g.setColor(0xff000000 | color);
        if (w < 12 || h < 12) {
            g.fillRect(left, top, w, h);
            return;
        }
        g.fillRect(left, top + 4, w, h - 8);
        g.fillRect(left + 1, top + 2, w - 2, 2);
        g.fillRect(left + 1, top + h - 4, w - 2, 2);
        g.fillRect(left + 2, top + 1, w - 4, 1);
        g.fillRect(left + 2, top + h - 2, w - 4, 1);
        g.fillRect(left + 4, top, w - 8, 1);
        g.fillRect(left + 4, top + h - 1, w - 8, 1);
    }

    public static function text(g : Graphics, label : String, left : Int, middle : Int, color : Int) : Void {
        g.setColor(0xff000000 | color);
        g.drawString(label, left, cast (middle - jre.lang.JavaNumber.divide(g.getFont().getHeight(), 2)), Graphics.TOP | Graphics.LEFT);
    }

    public static function center(g : Graphics, label : String, x : Int, middle : Int) : Void {
        GDSettingsDialog.text(g, label, cast (x - jre.lang.JavaNumber.divide(g.getFont().stringWidth(label), 2)), middle, 0xffffff);
    }

    public function paint(graphics : Graphics, x : Int, y : Int) : Void {
        final original : Font = graphics.getFont();
        final color : Int = graphics.getColor();
        final width : Int = this.bounds[0];
        final height : Int = this.bounds[1];
        final accent : Int = (this.pause ? 0x9959ba : 0x316eaf);
        var jfin_N81041 : Int = 0; var jfinExc_N81041 : Dynamic = null;
        do {
            try {
            {
            GDSettingsDialog.box(graphics, x + 16, y + 16, width - 32, height - 32, 0x172640);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30));
            GDSettingsDialog.center(graphics, this.title, x + Std.int(width / 2), y + 58);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
            if (!this.pause) {
                GDSettingsDialog.box(graphics, x + this.bounds[11], y + this.bounds[12], this.bounds[13], this.bounds[14], 0x953a64);
                GDSettingsDialog.center(graphics, "X", x + this.bounds[11] + Std.int(this.bounds[13] / 2), y + this.bounds[12] + Std.int(this.bounds[14] / 2));
                if (this.categories.size() > 1) {
                    for (i in 0...this.categories.size()) {
                        final left : Int = x + this.bounds[7] + i * (this.bounds[9] + this.bounds[2]);
                        GDSettingsDialog.box(graphics, left, y + this.bounds[8], this.bounds[9], this.bounds[10], (i == this.pageField ? accent : 0x324763));
                        GDSettingsDialog.center(graphics, this.categories.get(i), left + Std.int(this.bounds[9] / 2), y + this.bounds[8] + Std.int(this.bounds[10] / 2));
                    }
                }
                GDSettingsDialog.box(graphics, x + this.bounds[15], y + this.bounds[16], this.bounds[17], this.bounds[18], 0x804666);
                GDSettingsDialog.center(graphics, this.resetLabel, x + this.bounds[15] + Std.int(this.bounds[17] / 2), y + this.bounds[16] + Std.int(this.bounds[18] / 2));
                if (this.count() > 0 && !this.row(this.selection).description.isEmpty() && width > 700) {
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 18));
                    GDSettingsDialog.text(graphics, this.row(this.selection).description, x + this.bounds[15] + this.bounds[17] + 14, y + this.bounds[16] + Std.int(this.bounds[18] / 2), 0xbbcde4);
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
                }
            }
            final left : Int = x + this.bounds[3];
            final w : Int = this.bounds[5];
            final h : Int = this.bounds[6];
            for (i in this.first...jre.lang.JavaMath.imin(this.count(), this.first + this.capacity())) {
                final top : Int = y + this.top(i);
                final middle : Int = top + Std.int(h / 2);
                GDSettingsDialog.box(graphics, left, top, w, h, (i == this.selection ? accent : 0x2a415e));
                if (this.pause) {
                    GDSettingsDialog.center(graphics, this.buttons[i], left + Std.int(w / 2), middle);
                } else {
                    final row : GDSettingsDialog_Row = this.row(i);
                    final item : GDSettingsDialog_Item = row.item;
                    GDSettingsDialog.text(graphics, row.caption, left + 16, middle, 0xffffff);
                    if (item.kind == GDSettingsDialog.SLIDER) {
                        final track : Int = left + Std.int(w / 2);
                        final range : Int = Std.int(w / 2) - 100;
                        final fill : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(jre.lang.JavaNumber.divide(range * (item.value - item.low), jre.lang.JavaMath.max(0.000001, item.high - item.low))));
                        GDSettingsDialog.box(graphics, track, middle - 4, range, 8, 0x101c2b);
                        if (fill > 0) {
                            GDSettingsDialog.box(graphics, track, middle - 4, fill, 8, 0x88d9ed);
                        }
                        graphics.setColor(0xffffffff);
                        graphics.fillArc(track + fill - 8, middle - 8, 16, 16, 0, 360);
                        GDSettingsDialog.center(graphics, item.label(), left + w - 51, middle);
                    } else if (item.kind == GDSettingsDialog.TOGGLE) {
                        GDSettingsDialog.box(graphics, left + w - 108, top + 14, 90, h - 28, (item.value >= 0.5 ? 0x267958 : 0x536079));
                        GDSettingsDialog.center(graphics, item.label(), left + w - 63, middle);
                    } else {
                        GDSettingsDialog.center(graphics, "<  " + item.label() + "  >", left + Std.int(3 * w / 4), middle);
                    }
                }
            }
        }
            } catch (jfinx_N81041 : Dynamic) { jfin_N81041 = 1; jfinExc_N81041 = jfinx_N81041; }
        } while (false);
        {
            graphics.setFont(original);
            graphics.setColor(color);
        }
        if (jfin_N81041 == 1) throw jfinExc_N81041;
    }

}

