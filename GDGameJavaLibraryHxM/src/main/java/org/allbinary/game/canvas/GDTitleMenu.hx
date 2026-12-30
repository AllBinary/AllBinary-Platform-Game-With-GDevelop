// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
using StringTools;
using jre.lang.JavaStringMethods;

// Selection and hit areas for a sprite-backed GDevelop title menu. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDTitleMenu {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDTitleMenu(false, false, haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]), haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]));
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDTitleMenu;
    private static function get_EMPTY() : GDTitleMenu { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDTitleMenu
    #else
    public static final EMPTY : GDTitleMenu = new GDTitleMenu(false, false, haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]), haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]))
    #end
    ;
    private final horizontal : Bool;
    private final keyboard : Bool;
    private final names : haxe.ds.Vector<String>;
    private final disabled : haxe.ds.Vector<Bool>;
    private final bounds : haxe.ds.Vector<Int>;
    private var selected : Int = 0;
    private var clickedField : String = "";
    private var lastFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var focused : Bool = false;
    private var initialized : Bool = false;
    private var initialVisibility : Bool = false;
    public function new(horizontal : Bool, keyboard : Bool, names : haxe.ds.Vector<String>, bounds : haxe.ds.Vector<Int>) {
        this.horizontal = horizontal;
        this.keyboard = keyboard;
        this.names = names;
        this.disabled = haxe.ds.Vector.fromArrayCopy([for (index in 0...names.length) false]);
        this.bounds = bounds;
    }

    public function clicked() : String {
        return this.clickedField;
    }

    private function move(step : Int) : Void {
        for (i in 0...this.names.length) {
            this.selected = jre.lang.JavaMath.irem((this.selected + step + this.names.length), this.names.length);
            if (!this.disabled[this.selected]) {
                break;
            }
        }
    }

    public function enable(name : String, enabled : Bool) : Void {
        for (i in 0...this.names.length) {
            if (jre.lang.JavaObject.equals(this.names[i], name)) {
                this.disabled[i] = !enabled;
                if (!enabled && this.selected == i) {
                    this.move(1);
                }
            }
        }
    }

    public function show(layer : GDGameLayer, visible : Bool) : Void {
        if (!this.initialized) {
            this.initialVisibility = visible;
            this.initialized = true;
        }
        layer.setVisible(visible);
        this.clickedField = "";
        this.focused = false;
        this.selected = 0;
        if (this.disabled.length > 0 && this.disabled[0]) {
            this.move(1);
        }
    }

    public function reset(layer : GDGameLayer) : Void {
        this.lastFrame = haxe.Int64.ofInt(-1);
        for (i in 0...this.disabled.length) {
            this.disabled[i] = false;
        }
        this.show(layer, this.initialVisibility);
    }

    public function input(state : GDInstructionState, layer : GDGameLayer) : Bool {
        if (!layer.isVisible() || this.names.length == 0) {
            return false;
        }
        if (this.lastFrame == state.frameIndex()) {
            return !(this.clickedField.length == 0);
        }
        this.lastFrame = state.frameIndex();
        this.clickedField = "";
        final hit : Int = state.titleHit(layer, this.bounds);
        if (hit >= 0 && !this.disabled[hit]) {
            this.selected = hit;
            this.focused = true;
            this.clickedField = this.names[hit];
        } else if (this.keyboard) {
            final next : Bool = state.justPressed((this.horizontal ? "Right" : "Down")) || state.justPressed((this.horizontal ? "d" : "s"));
            final previous : Bool = state.justPressed((this.horizontal ? "Left" : "Up")) || state.justPressed((this.horizontal ? "a" : "w"));
            if (next || previous) {
                this.move((next ? 1 : -1));
                this.focused = true;
            }
            if (!this.disabled[this.selected] && (state.justPressed("Return") || state.justPressed("Space"))) {
                this.clickedField = this.names[this.selected];
            }
        }
        return !(this.clickedField.length == 0);
    }

    public function paint(graphics : Graphics, x : Int, y : Int) : Void {
        for (i in 0...this.names.length) {
            final index : Int = 2 + 4 * i;
            final left : Int = x + this.bounds[index];
            final top : Int = y + this.bounds[index + 1];
            final width : Int = this.bounds[index + 2];
            final height : Int = this.bounds[index + 3];
            if (this.disabled[i]) {
                graphics.setColor(0x393939);
                {
                    var row : Int = 0;
                    while (row < height) {
                    graphics.fillRect(left, top + row, width, 1);
                        row += 3;
                    }
                }
            } else if (this.focused && i == this.selected) {
                graphics.setColor(0xffffff);
                graphics.drawRect(left - 2, top - 2, width + 3, height + 3);
            }
        }
    }

}

