// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDWorldImage;
using StringTools;
using jre.lang.JavaStringMethods;

// CharacterSelector carousel. The selected item is distinct from the currently focused card. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.canvas) class GDCharacterSelector {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDCharacterSelector(haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]), haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]), new haxe.ds.Vector<haxe.ds.Vector<String>>(0));
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDCharacterSelector;
    private static function get_EMPTY() : GDCharacterSelector { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDCharacterSelector
    #else
    public static final EMPTY : GDCharacterSelector = new GDCharacterSelector(haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]), haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]), new haxe.ds.Vector<haxe.ds.Vector<String>>(0))
    #end
    ;
    private final cards : ArrayList<GDCharacterSelector_Card> = new ArrayList();
    private final labels : haxe.ds.Vector<String>;
    private final bounds : haxe.ds.Vector<Int>;
    private final animations : haxe.ds.Vector<haxe.ds.Vector<String>>;
    private var focusedField : Int = 0;
    private var selectedField : String = "";
    private var lockedChoiceField : String = "";
    private var selectedFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var lockedFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var inputFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    public function new(labels : haxe.ds.Vector<String>, bounds : haxe.ds.Vector<Int>, animations : haxe.ds.Vector<haxe.ds.Vector<String>>) {
        this.labels = labels;
        this.bounds = bounds;
        this.animations = animations;
    }

    public function reset() : Void {
        this.cards.clear();
        this.focusedField = 0;
        this.selectedField = "";
        this.lockedChoiceField = "";
        this.selectedFrame = haxe.Int64.ofInt(-1);
        this.lockedFrame = haxe.Int64.ofInt(-1);
        this.inputFrame = haxe.Int64.ofInt(-1);
    }

    private function find(id : String) : Int {
        for (index in 0...this.cards.size()) {
            if ((id == this.cards.get(index).id)) {
                return index;
            }
        }
        return -1;
    }

    // throws Exception
    private function add(state : GDInstructionState, card : GDCharacterSelector_Card) : Void {
        for (jforeachN67365 in jre.lang.JavaIterable.of(this.animations)) {
            var frames : haxe.ds.Vector<String> = jforeachN67365;
            if (frames.length > 1 && jre.lang.JavaObject.equals(frames[0], card.animation)) {
                card.images = haxe.ds.Vector.fromArrayCopy([for (index in 0...frames.length - 1) null]);
                for (i in 1...frames.length) {
                    card.images[i - 1] = state.worldImage(frames[i])[0];
                }
                break;
            }
        }
        final index : Int = this.find(card.id);
        if (index < 0) {
            this.cards.add(card);
        } else {
            this.cards.set(index, card);
        }
    }

    private function confirm(card : GDCharacterSelector_Card, frame : haxe.Int64) : Void {
        if (card.locked) {
            this.lockedChoiceField = card.id;
            this.lockedFrame = frame;
        } else {
            this.selectedField = card.id;
            this.selectedFrame = frame;
        }
    }

    private function input(state : GDInstructionState, layer : GDGameLayer) : Void {
        final frame : haxe.Int64 = state.frameIndex();
        if (this.inputFrame == frame || this.cards.isEmpty() || !layer.isVisible()) {
            return;
        }
        this.inputFrame = frame;
        final hit : Int = state.titleHit(layer, this.bounds);
        if (hit == 0 || state.justPressed("Left") || state.justPressed("a")) {
            this.focusedField = jre.lang.JavaMath.irem((this.focusedField + this.cards.size() - 1), this.cards.size());
        } else if (hit == 1 || state.justPressed("Right") || state.justPressed("d")) {
            this.focusedField = jre.lang.JavaMath.irem((this.focusedField + 1), this.cards.size());
        }
        if (hit == 2 || state.justPressed("Return") || state.justPressed("Space") || state.justPressed("NumpadReturn")) {
            this.confirm(this.cards.get(this.focusedField), frame);
        }
    }

    // throws Exception
    public function process(data : GDInstruction, layer : GDGameLayer, operation : String) : Bool {
        final frame : haxe.Int64 = data.state.frameIndex();
        if (("WasItemSelected" == operation) || ("WasLockedItemChosen" == operation)) {
            this.input(data.state, layer);
            return (("WasItemSelected" == operation) ? this.selectedFrame == frame : this.lockedFrame == frame);
        }
        final id : String = data.text(data.p(1));
        if (("AddItem" == operation)) {
            this.add(data.state, new GDCharacterSelector_Card(id, data.text(data.p(2)), data.text(data.p(3)), data.text(data.p(4))));
            return true;
        }
        final index : Int = this.find(id);
        if (index < 0) {
            return false;
        }
        final card : GDCharacterSelector_Card = this.cards.get(index);
        switch (operation) {
            case switchValue if (switchValue == "SetItemStats"):
                for (i in 0...card.stats.length) {
                    card.stats[i] = jre.lang.JavaMath.max(0, jre.lang.JavaMath.imin(100, jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(data.n(i + 2)))));
                }
                
            case switchValue if (switchValue == "LockItem"):
                card.locked = ("yes".toLowerCase() == data.p(2).toLowerCase()) || ("true".toLowerCase() == data.p(2).toLowerCase());
                card.price = jre.lang.JavaNumber.toInt(data.n(3));
                
            case switchValue if (switchValue == "SelectItem"):
                this.selectedField = id;
                this.focusedField = index;
                
            case switchValue if (switchValue == "FocusItem"):
                this.focusedField = index;
                
            case switchValue if (switchValue == "ChooseItem"):
                this.confirm(card, frame);
                
            case switchValue if (switchValue == "IsItemLocked"):
                return card.locked;
            default:
                return false;
        }
        return true;
    }

    public function selected() : String {
        return this.selectedField;
    }

    public function lockedChoice() : String {
        return this.lockedChoiceField;
    }

    public function focused() : String {
        return (this.cards.isEmpty() ? "" : this.cards.get(this.focusedField).id);
    }

    private static function button(g : Graphics, bounds : haxe.ds.Vector<Int>, index : Int, x : Int, y : Int, label : String) : Void {
        final start : Int = 2 + index * 4;
        final left : Int = x + bounds[start];
        final top : Int = y + bounds[start + 1];
        final width : Int = bounds[start + 2];
        final height : Int = bounds[start + 3];
        GDSettingsDialog.box(g, left, top, width, height, 0x3967a0);
        GDSettingsDialog.center(g, label, left + Std.int(width / 2), top + Std.int(height / 2));
    }

    public function paint(g : Graphics, x : Int, y : Int) : Void {
        if (this.cards.isEmpty()) {
            return;
        }
        final original : Font = g.getFont();
        final color : Int = g.getColor();
        var jfin_N71472 : Int = 0; var jfinExc_N71472 : Dynamic = null;
        do {
            try {
            {
            final center : Int = x + Std.int(this.bounds[0] / 2);
            GDSettingsDialog.box(g, x, y, this.bounds[0], this.bounds[1], 0x14263e);
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 32));
            GDSettingsDialog.center(g, this.labels[0], center, y + 66);
            for (delta in -1...1 + 1) {
                if (jre.lang.JavaMath.iabs(delta) >= this.cards.size()) {
                    continue;
                }
                final card : GDCharacterSelector_Card = this.cards.get(jre.lang.JavaMath.floorMod(this.focusedField + delta, this.cards.size())
            );
                final mid : Int = center + delta * 258;
                final top : Int = jre.lang.JavaNumber.toInt(y + 128 + 28 * jre.lang.JavaMath.iabs(delta));
                final width : Int = (delta == 0 ? 268 : 190);
                final height : Int = (delta == 0 ? 362 : 304);
                GDSettingsDialog.box(g, mid - Std.int(width / 2) - 3, top - 3, width + 6, height + 6, (delta == 0 ? 0xe9c064 : 0x344869));
                GDSettingsDialog.box(g, mid - Std.int(width / 2), top, width, height, 0x223957);
                if (card.images.length > 0) {
                    final image : GDWorldImage = card.images[((jre.lang.JavaMath.lrem((haxe.Int64.fromFloat(Date.now().getTime()) / 120), haxe.Int64.ofInt(card.images.length)))).low];
                    final size : Int = (delta == 0 ? 128 : 92);
                    final imageWidth : Int = image.getSource().getWidth();
                    final imageHeight : Int = image.getSource().getHeight();
                    final largest : Int = jre.lang.JavaMath.max(1, jre.lang.JavaMath.imax(imageWidth, imageHeight));
                    final w : Int = jre.lang.JavaMath.idiv(imageWidth * size, largest);
                    final h : Int = jre.lang.JavaMath.idiv(imageHeight * size, largest);
                    image.draw_Graphics_int_int_int_int_int(g, mid - Std.int(w / 2), top + 20 + Std.int((size - h) / 2), 0, w, h);
                }
                g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 21));
                GDSettingsDialog.center(g, card.name, mid, top + height - 176);
                g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 15));
                GDSettingsDialog.center(g, card.description, mid, top + height - 148);
                for (i in 0...card.stats.length) {
                    final row : Int = top + height - 112 + 27 * i;
                    final start : Int = mid - Std.int(width / 2) + 82;
                    GDSettingsDialog.center(g, this.labels[i + 1], mid - Std.int(width / 2) + 44, row);
                    GDSettingsDialog.box(g, start, row - 5, width - 100, 10, 0x14263e);
                    GDSettingsDialog.box(g, start, row - 5, jre.lang.JavaNumber.divide((width - 100) * card.stats[i], 100), 10, 0x50d6bc);
                }
                if (card.locked || (this.selectedField == card.id)) {
                    GDSettingsDialog.center(g, (card.locked ? this.labels[6] + " " + jre.lang.JavaField.text(card.price) : this.labels[5]), mid, top + height - 24);
                }
            }
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 23));
            GDCharacterSelector.button(g, this.bounds, 0, x, y, "<");
            GDCharacterSelector.button(g, this.bounds, 1, x, y, ">");
            GDCharacterSelector.button(g, this.bounds, 2, x, y, (this.cards.get(this.focusedField).locked ? this.labels[6] : this.labels[4]));
        }
            } catch (jfinx_N71472 : Dynamic) { jfin_N71472 = 1; jfinExc_N71472 = jfinx_N71472; }
        } while (false);
        {
            g.setFont(original);
            g.setColor(color);
        }
        if (jfin_N71472 == 1) throw jfinExc_N71472;
    }

}

