// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.ArrayList;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

// Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.layer) class GDAbilityBar {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDAbilityBar();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDAbilityBar;
    private static function get_EMPTY() : GDAbilityBar { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDAbilityBar
    #else
    public static final EMPTY : GDAbilityBar = new GDAbilityBar()
    #end
    ;
    private var slots : ArrayList<GDAbilityBar_Slot> = new ArrayList();
    private var icons : ArrayList<String> = new ArrayList();
    private var startX : Int;
    private var startY : Int;
    private var stepX : Int;
    private var stepY : Int;
    private var size : Int;
    private var width : Int;
    private var height : Int;
    private var stride : Int;
    private var pixels : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var useKeys : Bool;
    private var time : haxe.Int64 = haxe.Int64.ofInt(0);
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(GDAbilityBar);
        if (args.length == 0) {
            this._newGDAbilityBar0();
        }
        else if (args.length == 10) {
            final atlas : String = args[0];
            final names : String = args[1];
            final width : Int = args[2];
            final height : Int = args[3];
            final x : Int = args[4];
            final y : Int = args[5];
            final size : Int = args[6];
            final spacing : Int = args[7];
            final vertical : Bool = args[8];
            final keys : Bool = args[9];
            this._newGDAbilityBar1(atlas, names, width, height, x, y, size, spacing, vertical, keys);
        }
    }

    private function _newGDAbilityBar0() : Void {
    }

    private function _newGDAbilityBar1(atlas : String, names : String, width : Int, height : Int, x : Int, y : Int, size : Int, spacing : Int, vertical : Bool, keys : Bool) : Void {
        this.width = width;
        this.height = height;
        this.startX = x;
        this.startY = y;
        this.size = size;
        this.stepX = (vertical ? 0 : size + spacing);
        this.stepY = (vertical ? size + spacing : 0);
        this.useKeys = keys;
        for (jforeachN67415 in jre.lang.JavaIterable.of(jre.lang.JavaString.split(names, ","))) {
            var icon : String = jforeachN67415;
            this.icons.add(icon);
        }
        final image : Image = GDWorldImage.load(atlas);
        this.stride = image.getWidth();
        this.pixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.stride * image.getHeight()) 0]);
        image.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, image.getHeight());
    }

    private function slot(id : String) : GDAbilityBar_Slot {
        for (jforeachN68005 in jre.lang.JavaIterable.of(this.slots)) {
            var slot : GDAbilityBar_Slot = jforeachN68005;
            if (jre.lang.JavaObject.equals(slot.id, id)) {
                return slot;
            }
        }
        throw new IllegalArgumentException("Unknown ability " + id);
    }

    public function add(id : String, name : String, icon : String, key : String, seconds : Float, maximum : Int) : Void {
        if (this == GDAbilityBar.EMPTY) {
            throw new IllegalStateException("Uninitialized ability bar");
        }
        var found : Bool = false;
        for (jforeachN68293 in jre.lang.JavaIterable.of(this.slots)) {
            var existing : GDAbilityBar_Slot = jforeachN68293;
            if (jre.lang.JavaObject.equals(existing.id, id)) {
                found = true;
                break;
            }
        }
        final slot : GDAbilityBar_Slot = (found ? this.slot(id) : new GDAbilityBar_Slot());
        slot.id = id;
        slot.name = name;
        slot.key = key;
        slot.icon = this.icons.indexOf(icon);
        if (slot.icon < 0) {
            throw new IllegalArgumentException("Missing ability icon " + icon);
        }
        slot.interval = jre.lang.JavaMath.max(haxe.Int64.ofInt(0), jre.lang.JavaMath.roundD(seconds * 1000.0));
        slot.maximum = jre.lang.JavaMath.imax(0, maximum);
        slot.reset();
        if (!found) {
            this.slots.add(slot);
        }
    }

    public function reset() : Void {
        for (jforeachN69103 in jre.lang.JavaIterable.of(this.slots)) {
            var item : GDAbilityBar_Slot = jforeachN69103;
            item.reset();
        }
    }

    public function lock(id : String, locked : Bool) : Void {
        this.slot(id).locked = locked;
    }

    public function highlight(id : String, active : Bool) : Void {
        this.slot(id).highlighted = active;
    }

    public function triggered(id : String) : Bool {
        return this.slot(id).triggered;
    }

    public function locked(id : String) : Bool {
        return this.slot(id).locked;
    }

    public function charges(id : String) : Int {
        return this.slot(id).charges;
    }

    public function count() : Int {
        return this.slots.size();
    }

    public function key(index : Int) : String {
        return this.slots.get(index).key;
    }

    public function keys() : Bool {
        return this.useKeys;
    }

    public function remaining(id : String) : haxe.Int64 {
        return jre.lang.JavaMath.max(0, this.slot(id).deadline - this.time);
    }

    public function begin(now : haxe.Int64) : Void {
        this.time = now;
        for (jforeachN70038 in jre.lang.JavaIterable.of(this.slots)) {
            var item : GDAbilityBar_Slot = jforeachN70038;
            item.advance(now);
        }
    }

    public function input(index : Int, held : Bool, pressed : Bool) : Void {
        final slot : GDAbilityBar_Slot = this.slots.get(index);
        if (pressed || (held && !slot.held)) {
            slot.trigger(this.time);
        }
        slot.held = held;
    }

    private function at(x : Int, y : Int) : Int {
        for (index in 0...this.slots.size()) {
            final dx : Int = x - this.startX - index * this.stepX;
            final dy : Int = y - this.startY - index * this.stepY;
            if (dx >= 0 && dx < this.size && dy >= 0 && dy < this.size) {
                return index;
            }
        }
        return -1;
    }

    public function click(x1 : Int, y1 : Int, x2 : Int, y2 : Int) : Void {
        final index : Int = this.at(x1, y1);
        if (index >= 0 && index == this.at(x2, y2)) {
            this.slots.get(index).trigger(this.time);
        }
    }

    private function draw(graphics : Graphics, index : Int, x : Int, y : Int, rows : Int) : Void {
        final start : Int = this.size - rows;
        if (rows > 0) {
            final offset : Int = (this.height + Std.int(index / 4) * this.size + start) * this.stride + index % 4 * this.size;
            graphics.drawRGB(this.pixels, offset, this.stride, x, y + start, this.size, rows, true);
        }
    }

    private function label(graphics : Graphics, value : String, kind : Int, x : Int, y : Int) : Void {
        final first : Int = this.height + this.size * (Std.int((this.icons.size() + 6) / 4));
        for (i in 0...value.length) {
            final glyph : Int = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ".indexOf(jre.lang.JavaString.text(String.fromCharCode(value.charCodeAt(i)).toUpperCase().charCodeAt(0)));
            if (glyph < 0) {
                continue;
            }
            final offset : Int = (first + (kind + Std.int(glyph / 10)) * 30) * this.stride + glyph % 10 * 28;
            graphics.drawRGB(this.pixels, offset, this.stride, x + i * 16, y, 28, 30, true);
        }
    }

    public function paint(graphics : Graphics, x : Int, y : Int) : Void {
        graphics.drawRGB(this.pixels, 0, this.stride, x, y, this.width, this.height, true);
        for (index in 0...this.slots.size()) {
            final slot : GDAbilityBar_Slot = this.slots.get(index);
            final left : Int = x + this.startX + index * this.stepX;
            final top : Int = y + this.startY + index * this.stepY;
            this.draw(graphics, slot.icon, left, top, this.size);
            if (slot.highlighted) {
                this.draw(graphics, this.icons.size() + 1, left, top, this.size);
            }
            if (slot.locked) {
                this.draw(graphics, this.icons.size(), left, top, this.size);
            }
            final remaining : haxe.Int64 = jre.lang.JavaMath.max(0, slot.deadline - this.time);
            if (remaining > 0 && slot.interval > 0) {
                this.draw(graphics, this.icons.size() + 2, left, top, jre.lang.JavaNumber.toInt(jre.lang.JavaMath.min(this.size, jre.lang.JavaMath.ldiv(remaining * haxe.Int64.ofInt(this.size), slot.interval))));
                this.label(graphics, Std.string((remaining + 999) / 1000), 5, left + Std.int(this.size / 2) - 14, top + Std.int(this.size / 2) - 12);
            }
            if (this.useKeys) {
                this.label(graphics, slot.key, 0, left, top - 3);
            }
            if (slot.maximum > 0) {
                this.label(graphics, Std.string(slot.charges), 4, left + this.size - 29, top + this.size - 31);
            }
        }
    }

}

