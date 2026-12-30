// Generated Code Do Not Modify
package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

// Grid and map buttons use the authored tile order, including snake layouts. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDLevelSelector {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NONE = new GDLevelSelector();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NONE : GDLevelSelector;
    private static function get_NONE() : GDLevelSelector { ensureJavaStaticFields(); return jvalue_NONE; }
    public static var NONE(get, never) : GDLevelSelector
    #else
    public static final NONE : GDLevelSelector = new GDLevelSelector()
    #end
    ;
    private var positions : haxe.ds.Vector<Int>;
    private var total : Int;
    private var slots : Int;
    private var atlas : haxe.ds.Vector<Image>;
    private var showStars : Bool;
    private var stars : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    public var unlocked : Int;
    public var chosen : Int = 0;
    public var page : Int = 0;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(GDLevelSelector);
        if (args.length == 0) {
            this._newGDLevelSelector0();
        }
        else if (args.length == 5) {
            final resource : String = args[0];
            final count : Int = args[1];
            final available : Int = args[2];
            final showStars : Bool = args[3];
            final positions : haxe.ds.Vector<Int> = args[4];
            this._newGDLevelSelector1(resource, count, available, showStars, positions);
        }
    }

    private function _newGDLevelSelector0() : Void {
        this.positions = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
        this.total = 0;
        this.slots = 0;
        this.atlas = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.showStars = false;
    }

    private function _newGDLevelSelector1(resource : String, count : Int, available : Int, showStars : Bool, positions : haxe.ds.Vector<Int>) : Void {
        this.positions = positions;
        this.total = count;
        this.unlocked = available;
        this.slots = Std.int(positions.length / 2) - 3;
        this.showStars = showStars;
        this.atlas = haxe.ds.Vector.fromArrayCopy(([GDWorldImage.load(resource)] : Array<Image>));
    }

    public function setStars(values : haxe.ds.Vector<Any>) : Void {
        this.stars = values;
    }

    public function goToLevel(level : Int) : Void {
        if (this.slots > 0) {
            this.page = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.divide(jre.lang.JavaMath.max(0, cast (jre.lang.JavaMath.imin(level, this.total) - 1)), this.slots));
        }
    }

    public function click(x : Int, y : Int) : Void {
        for (i in 0...Std.int(this.slots + 2)) {
            final dx : Int = x - this.positions[i * 2];
            final dy : Int = y - this.positions[i * 2 + 1];
            final size : Int = (i < this.slots ? 96 : 64);
            if (dx < 0 || dy < 0 || dx >= size || dy >= size) {
                continue;
            }
            if (i == this.slots) {
                this.page = jre.lang.JavaMath.imax(0, this.page - 1);
            } else if (i > this.slots) {
                if ((this.page + 1) * this.slots < this.total) {
                    this.page++;
                }
            } else {
                final level : Int = this.page * this.slots + i + 1;
                if (level <= this.unlocked && level <= this.total) {
                    this.chosen = level;
                }
            }
            return;
        }
    }

    private function region(graphics : Graphics, index : Int, width : Int, height : Int, x : Int, y : Int) : Void {
        graphics.drawRegion(this.atlas[0], index % 10 * 96, Std.int(index / 10) * 96, width, height, 0, x, y, Graphics.TOP | Graphics.LEFT);
    }

    public function paint(graphics : Graphics, x : Int, y : Int) : Void {
        for (i in 0...this.slots) {
            final level : Int = this.page * this.slots + i + 1;
            if (level > this.total) {
                break;
            }
            final left : Int = x + this.positions[2 * i];
            final top : Int = y + this.positions[2 * i + 1];
            this.region(graphics, (level <= this.unlocked ? level : 0), 96, 96, left, top);
            if (this.showStars) {
                final score : Int = (level <= this.stars.length && jre.lang.JavaObject.isNumber(this.stars[level - 1]) ? jre.lang.JavaObject.intValue(((cast this.stars[level - 1] : Dynamic))) : 0);
                this.region(graphics, this.total + 1 + jre.lang.JavaMath.max(0, jre.lang.JavaMath.imin(3, score)), 91, 35, left + 2, top + 98);
            }
        }
        if (this.total > this.slots) {
            this.region(graphics, this.total + 7 + this.page, 96, 40, x + this.positions[this.positions.length - 2], y + this.positions[this.positions.length - 1]);
            for (i in 0...2) {
                final offset : Int = 2 * (this.slots + i);
                this.region(graphics, this.total + 5 + i, 64, 64, x + this.positions[offset], y + this.positions[offset + 1]);
            }
        }
    }

}

