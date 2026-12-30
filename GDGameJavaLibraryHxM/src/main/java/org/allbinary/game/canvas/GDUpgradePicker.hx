// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
using StringTools;
using jre.lang.JavaStringMethods;

// Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.canvas) class GDUpgradePicker {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDUpgradePicker("", "", "", 0, 0, false, false, false);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDUpgradePicker;
    private static function get_EMPTY() : GDUpgradePicker { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDUpgradePicker
    #else
    public static final EMPTY : GDUpgradePicker = new GDUpgradePicker("", "", "", 0, 0, false, false, false)
    #end
    ;
    private final cards : ArrayList<GDUpgradePicker_Card> = new ArrayList();
    private final originalTitle : String;
    private final originalSubtitle : String;
    private final originalRerollText : String;
    private final originalCount : Int;
    private final spacing : Int;
    private final pause : Bool;
    private final darken : Bool;
    private final escape : Bool;
    private var lastFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var pickedFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var rerollFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var pickedField : String = "";
    private var focused : Int = 0;
    private var bounds : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var opened : Bool = false;
    private var previousScale : Float = 1.0;
    public var title : String;
    public var subtitle : String = null;
    public var rerollText : String = null;
    public var rerolls : Int = 0;
    public function new(title : String, subtitle : String, rerollText : String, rerolls : Int, spacing : Int, pause : Bool, darken : Bool, escape : Bool) {
        this.originalTitle = title;
        this.originalSubtitle = subtitle;
        this.originalRerollText = rerollText;
        this.originalCount = jre.lang.JavaMath.imax(0, rerolls);
        this.spacing = jre.lang.JavaMath.imax(0, spacing);
        this.pause = pause;
        this.darken = darken;
        this.escape = escape;
        this.reset();
    }

    public function reset() : Void {
        this.clear();
        this.title = this.originalTitle;
        this.subtitle = this.originalSubtitle;
        this.rerollText = this.originalRerollText;
        this.rerolls = this.originalCount;
        this.opened = false;
        this.lastFrame = haxe.Int64.ofInt(-1);
        this.pickedFrame = haxe.Int64.ofInt(-1);
        this.rerollFrame = haxe.Int64.ofInt(-1);
        this.pickedField = "";
    }

    public function clear() : Void {
        this.cards.clear();
        this.focused = 0;
        this.bounds = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    }

    public function add(id : String, title : String, description : String, icon : String, rarity : String, badge : String, stat : String) : Void {
        this.cards.add(new GDUpgradePicker_Card(id, title, description, icon, rarity, badge, stat));
    }

    public function count() : Int {
        return this.cards.size();
    }

    public function isOpen() : Bool {
        return this.opened;
    }

    public function rerolled(frame : haxe.Int64) : Bool {
        return this.rerollFrame == frame;
    }

    public function wasPicked(frame : haxe.Int64) : Bool {
        return this.pickedFrame == frame;
    }

    public function picked(frame : haxe.Int64, id : String) : Bool {
        return this.wasPicked(frame) && (this.pickedField == id);
    }

    public function open(state : GDInstructionState) : Void {
        if (!this.opened && this.pause) {
            this.previousScale = jre.lang.JavaNumber.toFloat(state.timeScale);
            state.timeScale = 0;
        }
        this.opened = true;
        this.lastFrame = state.frameIndex();
        this.focused = 0;
    }

    public function close(state : GDInstructionState) : Void {
        if (this.opened && this.pause) {
            state.timeScale = this.previousScale;
        }
        this.opened = false;
    }

    private function layout(width : Int, height : Int) : Void {
        final count : Int = this.cards.size();
        final length : Int = 2 + 4 * (count + 1);
        if (this.bounds.length == length && this.bounds[0] == width && this.bounds[1] == height) {
            return;
        }
        this.bounds = haxe.ds.Vector.fromArrayCopy([for (index in 0...length) 0]);
        this.bounds[0] = width;
        this.bounds[1] = height;
        final gap : Int = jre.lang.JavaMath.imin(this.spacing, jre.lang.JavaMath.idiv(width, (3 * (count + 1))));
        final cardWidth : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.divide((width - (count + 1) * gap), jre.lang.JavaMath.imax(1, count)));
        for (i in 0...count) {
            final start : Int = 2 + 4 * i;
            this.bounds[start] = gap + i * (cardWidth + gap);
            this.bounds[start + 1] = Std.int(height / 5);
            this.bounds[start + 2] = cardWidth;
            this.bounds[start + 3] = Std.int(height * 3 / 5);
        }
        this.bounds[length - 4] = Std.int(width / 3);
        this.bounds[length - 3] = Std.int(height * 5 / 6);
        this.bounds[length - 2] = Std.int(width / 3);
        this.bounds[length - 1] = Std.int(height / 8);
    }

    public function input(state : GDInstructionState, layer : GDGameLayer) : Void {
        final frame : haxe.Int64 = state.frameIndex();
        if (!this.opened || this.lastFrame == frame || this.cards.isEmpty() || !layer.isVisible()) {
            return;
        }
        this.lastFrame = frame;
        this.layout(layer.gdObject.width, layer.gdObject.height);
        final hit : Int = state.titleHit(layer, this.bounds);
        final count : Int = this.cards.size();
        if (this.escape && state.justPressed("Escape")) {
            this.close(state);
            return;
        }
        var selection : Int = hit;
        if (selection < 0) {
            for (i in 0...jre.lang.JavaMath.imin(4, count)) {
                if (state.justPressed("Num" + (i + 1))) {
                    selection = i;
                    break;
                }
            }
        }
        if (this.rerolls > 0 && (hit == count || (selection < 0 && state.justPressed("r")))) {
            this.rerolls--;
            this.rerollFrame = frame;
            return;
        }
        if (selection < 0) {
            if (state.justPressed("Right") || state.justPressed("d")) {
                this.focused = jre.lang.JavaMath.irem((this.focused + 1), count);
            } else if (state.justPressed("Left") || state.justPressed("a")) {
                this.focused = jre.lang.JavaMath.irem((this.focused + count - 1), count);
            }
            if (state.justPressed("Space") || state.justPressed("Return")) {
                selection = this.focused;
            }
        }
        if (selection >= 0 && selection < count) {
            this.pickedField = this.cards.get(selection).id;
            this.pickedFrame = frame;
            this.close(state);
        }
    }

    private static function description(graphics : Graphics, text : String, center : Int, y : Int, width : Int) : Void {
        final font : Font = graphics.getFont();
        var start : Int = 0;
        {
            var row : Int = 0;
            while (row < 3 && start < text.length) {
            var end : Int = text.length;
            while (end > start + 1 && font.stringWidth(text.substring(start, end)) > width) {
                end--;
            }
            if (end < text.length) {
                final space : Int = text.lastIndexOf(String.fromCharCode(" ".code), end);
                if (space > start) {
                    end = space;
                }
            }
            GDSettingsDialog.center(graphics, text.substring(start, end), center, y + row * font.getHeight());
            start = end;
            while (start < text.length && text.charCodeAt(start) == " ".code) {
                start++;
            }
                row++;
            }
        }
    }

    public function paint(graphics : Graphics, x : Int, y : Int, width : Int, height : Int) : Void {
        if (!this.opened || width <= 0 || height <= 0) {
            return;
        }
        this.layout(width, height);
        final font : Font = graphics.getFont();
        final color : Int = graphics.getColor();
        var jfin_N72944 : Int = 0; var jfinExc_N72944 : Dynamic = null;
        do {
            try {
            {
            if (this.darken) {
                GDSettingsDialog.box(graphics, x, y, width, height, 0x141a30);
            }
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, jre.lang.JavaMath.imax(12, Std.int(height / 16))));
            GDSettingsDialog.center(graphics, this.title, x + Std.int(width / 2), y + Std.int(height / 15));
            final regular : Font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, jre.lang.JavaMath.imax(10, Std.int(height / 30)));
            graphics.setFont(regular);
            GDSettingsDialog.center(graphics, this.subtitle, x + Std.int(width / 2), y + Std.int(height / 7));
            for (i in 0...this.cards.size()) {
                final card : GDUpgradePicker_Card = this.cards.get(i);
                final offset : Int = 2 + 4 * i;
                final left : Int = x + this.bounds[offset];
                final top : Int = y + this.bounds[offset + 1];
                final w : Int = this.bounds[offset + 2];
                final h : Int = this.bounds[offset + 3];
                final center : Int = left + Std.int(w / 2);
                GDSettingsDialog.box(graphics, left, top, w, h, (i == this.focused ? 0xffffff : card.color()));
                GDSettingsDialog.box(graphics, left + 4, top + 4, w - 8, h - 8, (i == this.focused ? 0x394575 : 0x283253));
                GDSettingsDialog.text(graphics, (i + 1) + "  " + jre.lang.JavaField.text(card.rarity), left + 14, top + Std.int(h / 10), card.color());
                GDSettingsDialog.center(graphics, card.badge, center, top + Std.int(h / 4));
                graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, jre.lang.JavaMath.max(11, jre.lang.JavaMath.imin(Std.int(w / 10), Std.int(h / 13)))));
                GDSettingsDialog.center(graphics, card.title, center, top + Std.int(h * 2 / 5));
                graphics.setFont(regular);
                GDUpgradePicker.description(graphics, card.description, center, top + Std.int(h * 11 / 20), w - 26);
                GDSettingsDialog.center(graphics, card.stat, center, top + Std.int(h * 7 / 8));
            }
            final button : Int = this.bounds.length - 4;
            GDSettingsDialog.box(graphics, x + this.bounds[button], y + this.bounds[button + 1], this.bounds[button + 2], this.bounds[button + 3], (this.rerolls > 0 ? 0x395d90 : 0x3e4353));
            GDSettingsDialog.center(graphics, this.rerollText + " (" + this.rerolls + ")", x + Std.int(width / 2), y + this.bounds[button + 1] + Std.int(this.bounds[button + 3] / 2));
        }
            } catch (jfinx_N72944 : Dynamic) { jfin_N72944 = 1; jfinExc_N72944 = jfinx_N72944; }
        } while (false);
        {
            graphics.setFont(font);
            graphics.setColor(color);
        }
        if (jfin_N72944 == 1) throw jfinExc_N72944;
    }

}

