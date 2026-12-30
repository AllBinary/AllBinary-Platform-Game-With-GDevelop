// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.Arrays;
import javax.microedition.lcdui.Graphics;

// Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDStrokeSurface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDStrokeSurface(0, 0);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDStrokeSurface;
    private static function get_EMPTY() : GDStrokeSurface { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDStrokeSurface
    #else
    public static final EMPTY : GDStrokeSurface = new GDStrokeSurface(0, 0)
    #end
    ;
    private final stride : Int;
    private final rows : Int;
    private final pixels : haxe.ds.Vector<Int>;
    private var leftField : Int;
    private var topField : Int;
    private var right : Int = 0;
    private var bottom : Int = 0;
    private var color : Int = 0xff000000;
    public function new(width : Int, height : Int) {
        this.stride = width;
        this.rows = height;
        this.pixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...width * height) 0]);
        this.leftField = width;
        this.topField = height;
    }

    public function width() : Int {
        return jre.lang.JavaMath.imax(0, this.right - this.leftField);
    }

    public function height() : Int {
        return jre.lang.JavaMath.imax(0, this.bottom - this.topField);
    }

    public function left() : Int {
        return this.leftField;
    }

    public function top() : Int {
        return this.topField;
    }

    public function setColor(rgb : Int) : Void {
        if (this != GDStrokeSurface.EMPTY) {
            this.color = 0xff000000 | rgb;
        }
    }

    public function clear() : Void {
        if (this.width() == 0) {
            return;
        }
        for (y in this.topField...this.bottom) {
            Arrays.fill(this.pixels, y * this.stride + this.leftField, y * this.stride + this.right, 0);
        }
        this.leftField = this.stride;
        this.right = 0;
        this.topField = this.rows;
        this.bottom = 0;
    }

    public function stroke(x1 : Float, y1 : Float, x2 : Float, y2 : Float, diameter : Float) : Void {
        if (diameter <= 0.0 || this == GDStrokeSurface.EMPTY) {
            return;
        }
        final radius : Float = jre.lang.JavaMath.dmax(0.5, diameter / 2.0);
        final minX : Int = jre.lang.JavaMath.imax(0, jre.lang.JavaMath.d2i(Math.ffloor(cast (jre.lang.JavaMath.dmin(x1, x2) - radius))));
        final minY : Int = jre.lang.JavaMath.imax(0, jre.lang.JavaMath.d2i(Math.ffloor(cast (jre.lang.JavaMath.dmin(y1, y2) - radius))));
        final maxX : Int = jre.lang.JavaMath.imin(this.stride - 1, jre.lang.JavaMath.d2i(Math.fceil(jre.lang.JavaMath.dmax(x1, x2) + radius)));
        final maxY : Int = jre.lang.JavaMath.imin(this.rows - 1, jre.lang.JavaMath.d2i(Math.fceil(jre.lang.JavaMath.dmax(y1, y2) + radius)));
        final dx : Float = x2 - x1;
        final dy : Float = y2 - y1;
        final squared : Float = dx * dx + dy * dy;
        for (y in minY...maxY + 1) {
            for (x in minX...maxX + 1) {
                final t : Float = (squared == 0.0 ? 0 : jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(1, ((x - x1) * dx + (y - y1) * dy) / squared)));
                final rx : Float = x - x1 - t * dx;
                final ry : Float = y - y1 - t * dy;
                if (rx * rx + ry * ry <= radius * radius) {
                    this.pixels[y * this.stride + x] = this.color;
                    this.leftField = jre.lang.JavaMath.imin(this.leftField, x);
                    this.topField = jre.lang.JavaMath.imin(this.topField, y);
                    this.right = jre.lang.JavaMath.imax(this.right, x + 1);
                    this.bottom = jre.lang.JavaMath.imax(this.bottom, y + 1);
                }
            }
        }
    }

    public function pixel(x : Int, y : Int) : Int {
        if (x < this.leftField || x >= this.right || y < this.topField || y >= this.bottom) {
            return 0;
        }
        return this.pixels[y * this.stride + x];
    }

    public function snapshot() : GDStrokeSurface {
        if (this.width() == 0) {
            return GDStrokeSurface.EMPTY;
        }
        final image : GDStrokeSurface = new GDStrokeSurface(this.width(), this.height());
        image.leftField = 0;
        image.topField = 0;
        image.right = image.stride;
        image.bottom = image.rows;
        for (row in 0...image.rows) {
            haxe.ds.Vector.blit(this.pixels, (row + this.topField) * this.stride + this.leftField, image.pixels, row * image.stride, image.stride);
        }
        return image;
    }

    public function paint(graphics : Graphics, x : Int, y : Int) : Void {
        if (this.width() > 0 && this.height() > 0) {
            graphics.drawRGB(this.pixels, this.topField * this.stride + this.leftField, this.stride, x + this.leftField, y + this.topField, this.width(), this.height(), true);
        }
    }

}

