// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.ArrayList;
import jre.util.Arrays;
import javax.microedition.lcdui.Graphics;
import org.allbinary.util.BasicArrayList;

// Projects live layer positions into a fixed map or a player-relative radar. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDMinimap {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NONE = new GDMinimap();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NONE : GDMinimap;
    private static function get_NONE() : GDMinimap { ensureJavaStaticFields(); return jvalue_NONE; }
    public static var NONE(get, never) : GDMinimap
    #else
    public static final NONE : GDMinimap = new GDMinimap()
    #end
    ;
    private final dots : ArrayList<haxe.ds.Vector<Int>> = new ArrayList();
    private var pixels : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var used : Int = 0;
    private var count : Int = 0;
    private var width : Int = 0;
    private var height : Int = 0;
    private var shiftX : Int = 0;
    private var shiftY : Int = 0;
    private var follow : Bool = false;
    private var round : Bool = false;
    private var rotate : Bool = false;
    private var sweep : Float = 0.0;
    private var speed : Float = 0.0;
    private var focusX : Float = 0.0;
    private var focusY : Float = 0.0;
    private var angle : Float = 0.0;
    private var radiusX : Float = 0.0;
    private var radiusY : Float = 0.0;
    private var scaleX : Float = 0.0;
    private var scaleY : Float = 0.0;
    public function begin(map : GDGameLayer, follow : Bool, round : Bool, rotate : Bool, padding : Float, range : Float, speed : Float, left : Float, top : Float, areaWidth : Float, areaHeight : Float, shiftX : Int, shiftY : Int, elapsed : haxe.Int64) : Void {
        this.used = 0;
        this.width = map.gdObject.width;
        this.height = map.gdObject.height;
        this.shiftX = shiftX;
        this.shiftY = shiftY;
        this.follow = follow;
        this.round = round;
        this.rotate = rotate;
        this.speed = speed;
        this.sweep = (this.sweep + jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(elapsed)) *speed * 0.001) % 360.0;
        this.focusX = left + areaWidth / 2.0;
        this.focusY = top + areaHeight / 2.0;
        this.angle = 0.0;
        this.radiusX = jre.lang.JavaMath.dmax(1, this.width / 2.0 - padding);
        this.radiusY = jre.lang.JavaMath.dmax(1, this.height / 2.0 - padding);
        this.scaleX = this.radiusX / jre.lang.JavaMath.dmax(1, (follow ? range : areaWidth / 2.0));
        this.scaleY = this.radiusY / jre.lang.JavaMath.dmax(1, (follow ? range : areaHeight / 2.0));
    }

    public function focus(candidates : BasicArrayList) : Void {
        if (!this.follow || candidates.size() == 0) {
            return;
        }
        final target : GDGameLayer = (cast candidates.get(0) : GDGameLayer);
        this.focusX = target.gdObject.CenterX() + this.shiftX - target.viewOriginX;
        this.focusY = target.gdObject.CenterY() + this.shiftY - target.viewOriginY;
        if (this.rotate) {
            this.angle = -target.gdObject.Angle();
        }
    }

    // throws Exception
    public function mark(layers : BasicArrayList, color : String, shape : String, size : Float, edge : Bool, rotateMarker : Bool) : Void {
        final rgb : Int = GDRichText.rgb(color);
        final cos : Float = Math.cos(((this.angle) * Math.PI / 180));
        final sin : Float = Math.sin(((this.angle) * Math.PI / 180));
        for (i in 0...layers.size()) {
            final layer : GDGameLayer = (cast layers.get(i) : GDGameLayer);
            if (layer.isDestroyed()) {
                continue;
            }
            final dx : Float = jre.lang.JavaNumber.toFloat(layer.gdObject.CenterX() + this.shiftX - layer.viewOriginX) -this.focusX;
            final dy : Float = jre.lang.JavaNumber.toFloat(layer.gdObject.CenterY() + this.shiftY - layer.viewOriginY) -this.focusY;
            var x : Float = (dx * cos - dy * sin) * this.scaleX;
            var y : Float = (dy * cos + dx * sin) * this.scaleY;
            final distance : Float = (this.round ? jre.lang.JavaMath.hypot(x / this.radiusX, y / this.radiusY)
             : jre.lang.JavaMath.dmax(jre.lang.JavaMath.dabs(x / this.radiusX), jre.lang.JavaMath.dabs(y / this.radiusY)));
            if (distance > 1.0) {
                if (!edge) {
                    continue;
                }
                x /= distance;
                y /= distance;
            }
            if (this.used == this.dots.size()) {
                this.dots.add(haxe.ds.Vector.fromArrayCopy([for (index in 0...6) 0]));
            }
            final dot : haxe.ds.Vector<Int> = this.dots.get(this.used++);
            dot[0] = (jre.lang.JavaMath.roundD(x)).low;
            dot[1] = (jre.lang.JavaMath.roundD(y)).low;
            dot[2] = rgb;
            dot[3] = jre.lang.JavaMath.imax(1, (jre.lang.JavaMath.roundD(size / 2.0)).low);
            dot[4] = (("Square" == shape) ? 4 : (("Triangle" == shape) ? 3 : (("Star" == shape) ? 10 : (("Diamond" == shape) ? 8 : 0))));
            dot[5] = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.d2i(this.angle) + ((rotateMarker ? layer.gdObject.Angle() : 0)));
        }
    }

    public function finish() : Void {
        this.count = this.used;
    }

    private function line(x1 : Int, y1 : Int, x2 : Int, y2 : Int, rgb : Int) : Void {
        final length : Int = jre.lang.JavaMath.max(1, jre.lang.JavaMath.max(jre.lang.JavaMath.iabs(x2 - x1), jre.lang.JavaMath.iabs(y2 - y1)));
        for (i in 0...length + 1) {
            final x : Int = x1 + jre.lang.JavaMath.roundF((x2 - x1) * i / length);
            final y : Int = y1 + jre.lang.JavaMath.roundF((y2 - y1) * i / length);
            if (x >= 0 && x < this.width && y >= 0 && y < this.height) {
                this.pixels[y * this.width + x] = 0xff000000 | rgb;
            }
        }
    }

    public function paint(graphics : Graphics, left : Int, top : Int) : Void {
        if (this.width <= 0 || this.height <= 0) {
            return;
        }
        if (this.pixels.length != this.width * this.height) {
            this.pixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.width * this.height) 0]);
        } else {
            Arrays.fill(this.pixels, 0);
        }
        final cx : Int = Std.int(this.width / 2);
        final cy : Int = Std.int(this.height / 2);
        if (this.speed != 0.0) {
            this.line(cx, cy, cx + jre.lang.JavaMath.d2i((this.radiusX * Math.cos(((this.sweep) * Math.PI / 180)))), cy + jre.lang.JavaMath.d2i((this.radiusY * Math.sin(((this.sweep) * Math.PI / 180)))), 0x55bb99);
        }
        for (i in 0...this.count) {
            final dot : haxe.ds.Vector<Int> = this.dots.get(i);
            final x : Int = cx + dot[0];
            final y : Int = cy + dot[1];
            final r : Int = dot[3];
            if (dot[4] == 0 || dot[4] == 4) {
                for (row in -r...r + 1) {
                    final extent : Int = (dot[4] == 4 ? r : jre.lang.JavaMath.d2i(Math.sqrt(r * r - row * row)));
                    this.line(x - extent, y + row, x + extent, y + row, dot[2]);
                }
            } else {
                final sides : Int = (dot[4] == 8 ? 4 : dot[4]);
                var previousX : Int = x;
                var previousY : Int = y;
                for (point in 0...sides + 1) {
                    final angle : Float = ((dot[5] + point * 360.0 / sides) * Math.PI / 180);
                    final radius : Int = (sides == 10 && point % 2 == 1 ? Std.int(r / 2) : r);
                    final nextX : Int = x + (jre.lang.JavaMath.roundD(radius * Math.cos(angle))).low;
                    final nextY : Int = y + (jre.lang.JavaMath.roundD(radius * Math.sin(angle))).low;
                    if (point > 0) {
                        this.line(previousX, previousY, nextX, nextY, dot[2]);
                    }
                    previousX = nextX;
                    previousY = nextY;
                }
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width, left, top, this.width, this.height, true);
    }

    public function new() {
    }
}

