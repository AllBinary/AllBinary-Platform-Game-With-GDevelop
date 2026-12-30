// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
using StringTools;
using jre.lang.JavaStringMethods;

// Local weapon HUD. The firing behavior remains the source of ammunition counts. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.canvas) class GDWeaponHud {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDWeaponHud(0, 0, false);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDWeaponHud;
    private static function get_EMPTY() : GDWeaponHud { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDWeaponHud
    #else
    public static final EMPTY : GDWeaponHud = new GDWeaponHud(0, 0, false)
    #end
    ;
    private static final PANEL : Int = 0x142231;
    private static final TEXT : Int = 0xf3f6ff;
    private static final ACTIVE : Int = 0x52dcff;
    private static final LOW : Int = 0xff9455;
    private static final DISABLED : Int = 0x405063;
    private static final FLASH_MILLIS : Int = 120;
    private final slots : ArrayList<GDWeaponHud_Slot> = new ArrayList();
    private final hotkeys : Bool;
    private final width : Int;
    private final height : Int;
    private var bounds : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...2) 0]);
    private var selectedField : Int = 0;
    private var changedFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var lastInput : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var flashUntil : haxe.Int64 = haxe.Int64.ofInt(0);
    private var flashColor : Int = 0;
    private var remaining : Float = 0.0;
    private var duration : Float = 0.0;
    public function new(width : Int, height : Int, hotkeys : Bool) {
        this.width = width;
        this.height = height;
        this.hotkeys = hotkeys;
    }

    public function setSlot(index : Int, name : String, magazine : Int, capacity : Int, reserve : Int, locked : Bool) : Void {
        if (index < 1 || index > 64) {
            return;
        }
        while (this.slots.size() < index) {
            this.slots.add(new GDWeaponHud_Slot());
        }
        final slot : GDWeaponHud_Slot = this.slots.get(index - 1);
        slot.name = name;
        slot.locked = locked;
        GDWeaponHud.ammoStatic(slot, magazine, capacity, reserve);
        if (this.selectedField == 0 && !locked) {
            this.selectedField = index;
        }
        this.bounds = haxe.ds.Vector.fromArrayCopy([for (index in 0...2 + jre.lang.JavaNumber.toInt(this.slots.size() * 4)) 0]);
        final step : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.idiv(this.width, this.slots.size()));
        for (i in 0...this.slots.size()) {
            final at : Int = 2 + 4 * i;
            this.bounds[at] = step * i;
            this.bounds[at + 1] = Std.int(this.height * 2 / 3);
            this.bounds[at + 2] = step - 2;
            this.bounds[at + 3] = Std.int(this.height / 3);
        }
    }

    private static function ammoStatic(slot : GDWeaponHud_Slot, magazine : Int, capacity : Int, reserve : Int) : Void {
        slot.capacity = jre.lang.JavaMath.imax(1, capacity);
        slot.magazine = jre.lang.JavaMath.min(slot.capacity, magazine);
        slot.reserve = reserve;
    }

    public function select(index : Int, frame : haxe.Int64) : Void {
        if (index < 1 || index > this.slots.size() || this.selectedField == index || this.slots.get(index - 1).locked) {
            return;
        }
        this.selectedField = index;
        this.changedFrame = frame;
    }

    public function selected() : Int {
        return this.selectedField;
    }

    public function changed(state : GDInstructionState, layer : GDGameLayer) : Bool {
        final frame : haxe.Int64 = state.frameIndex();
        if (this.lastInput != frame && state.layerVisible(layer.gdObject.gdLayerName)) {
            this.lastInput = frame;
            final hit : Int = state.titleHit(layer, this.bounds);
            if (hit >= 0) {
                this.select(hit + 1, frame);
            } else if (this.hotkeys) {
                if (state.justPressed("q") && !this.slots.isEmpty()) {
                    this.select(jre.lang.JavaNumber.toInt(jre.lang.JavaMath.irem(this.selectedField, this.slots.size())) + 1, frame);
                }
                for (i in 1...this.slots.size() + 1) {
                    if (state.justPressed("Num" + i)) {
                        this.select(i, frame);
                    }
                }
            }
        }
        return jre.lang.JavaNumber.promoted(this.changedFrame == frame);
    }

    public function ammo(magazine : Int, capacity : Int, reserve : Int) : Void {
        if (this.selectedField > 0) {
            GDWeaponHud.ammoStatic(this.slots.get(this.selectedField - 1), magazine, capacity, reserve);
        }
    }

    public function reload(remaining : Float, duration : Float) : Void {
        this.remaining = jre.lang.JavaMath.dmax(0, remaining);
        this.duration = jre.lang.JavaMath.dmax(0, duration);
    }

    public function flash(now : haxe.Int64, empty : Bool) : Void {
        this.flashUntil = now + GDWeaponHud.FLASH_MILLIS;
        this.flashColor = (empty ? GDWeaponHud.LOW : GDWeaponHud.TEXT);
    }

    public function paint(graphics : Graphics, x : Int, y : Int, now : haxe.Int64) : Void {
        if (this.selectedField == 0) {
            return;
        }
        final slot : GDWeaponHud_Slot = this.slots.get(this.selectedField - 1);
        final color : Int = graphics.getColor();
        final accent : Int = (now < this.flashUntil ? this.flashColor : (jre.lang.JavaNumber.promoted(slot.magazine >= 0) && jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.promoted(slot.magazine * 4) <= slot.capacity) ? GDWeaponHud.LOW : GDWeaponHud.ACTIVE));
        GDSettingsDialog.box(graphics, x, y, this.width, this.height, GDWeaponHud.PANEL);
        final label : String = (slot.magazine < 0 ? "Unlimited" : jre.lang.JavaField.text(slot.magazine) + " / " + ((slot.reserve < 0 ? "Unlimited" : Std.string(slot.reserve))));
        GDSettingsDialog.text(graphics, slot.name, x + 8, y + Std.int(this.height / 6), GDWeaponHud.TEXT);
        GDSettingsDialog.text(graphics, label, x + 8, y + Std.int(this.height * 2 / 5), accent);
        final fill : Float = (this.remaining > 0.0 && this.duration > 0.0 ? jre.lang.JavaMath.dmax(0, 1.0 - this.remaining / this.duration) : (slot.magazine < 0 ? 1 : jre.lang.JavaNumber.toFloat(slot.magazine)/ jre.lang.JavaNumber.toFloat(slot.capacity)));
        graphics.setColor(0xff000000 | accent);
        graphics.fillRect(x + 8, y + Std.int(this.height * 11 / 20), jre.lang.JavaMath.d2i(((this.width - 16) * fill)), 4);
        for (i in 0...this.slots.size()) {
            final at : Int = 2 + 4 * i;
            final left : Int = x + this.bounds[at];
            final top : Int = y + this.bounds[at + 1];
            final w : Int = this.bounds[at + 2];
            final h : Int = this.bounds[at + 3];
            GDSettingsDialog.box(graphics, left, top, w, h, (this.selectedField == i + 1 ? accent : GDWeaponHud.DISABLED));
            GDSettingsDialog.text(graphics, (this.slots.get(i).locked ? "-" : Std.string(i + 1)), left + Std.int(w / 2) - 4, top + Std.int(h / 2), (this.selectedField == i + 1 ? GDWeaponHud.PANEL : GDWeaponHud.TEXT));
        }
        graphics.setColor(color);
    }

}

