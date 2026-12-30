// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.Arrays;
import javax.microedition.lcdui.Graphics;
using StringTools;
using jre.lang.JavaStringMethods;

// Screen controls and outline for a primitive drawing object. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDViewControl {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDViewControl();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDViewControl;
    private static function get_EMPTY() : GDViewControl { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDViewControl
    #else
    public static final EMPTY : GDViewControl = new GDViewControl()
    #end
    ;
    private var width : Int = 0;
    private var size : Int = 0;
    private var color : Int = 0;
    private var trackHeight : Int = 0;
    private var low : Float = 0.0;
    private var high : Float = 0.0;
    private var spacing : Float = 0.0;
    private var valueField : Float = 0.0;
    private var checkboxField : Bool = false;
    private var checkedField : Bool = false;
    private var readOnly : Bool = false;
    private var topAligned : Bool = false;
    public function meter(width : Int, height : Int, maximum : Float, value : Float) : Void {
        if (width < 1 || height < 1 || width > 4096 || height > 4096 || width * height > 4194304) {
            throw new IllegalArgumentException("Invalid continuous bar dimensions");
        }
        this.slider(width, height, 1, 0x1877d3, 0, maximum, 0, value);
        this.readOnly = true;
        this.topAligned = true;
    }

    public function maximum() : Float {
        return this.high;
    }

    public function isMeter() : Bool {
        return this.topAligned;
    }

    private var border : Bool = false;
    private var left : Int = 0;
    private var top : Int = 0;
    private var right : Int = 0;
    private var bottom : Int = 0;
    public var outline : Int = 0;
    public var thickness : Int = 1;
    private var drawBorder : Bool = false;
    public function parseColor(tint : String) : Int {
        return GDRichText.rgb(StringTools.replace(tint, " ", ""));
    }

    public function slider(length : Int, height : Int, thumb : Int, tint : Int, minimum : Float, maximum : Float, interval : Float, initial : Float) : Void {
        this.width = jre.lang.JavaMath.imax(1, length);
        this.trackHeight = jre.lang.JavaMath.imax(1, height);
        this.size = jre.lang.JavaMath.imax(1, thumb);
        this.color = tint;
        this.low = minimum;
        this.high = maximum;
        this.spacing = interval;
        this.setValue(initial);
    }

    public function checkbox(side : Int, tint : Int, initial : Bool) : Void {
        this.checkboxField = true;
        this.color = tint;
        this.size = side;
        this.checkedField = initial;
    }

    public function setChecked(value : Bool) : Void {
        this.checkedField = value;
    }

    public function setReadOnly(readOnly : Bool) : Void {
        this.readOnly = readOnly;
    }

    public function checked() : Bool {
        return this.checkedField;
    }

    public function setValue(next : Float) : Void {
        this.valueField = jre.lang.JavaMath.dmin(this.high, jre.lang.JavaMath.dmax(this.low, next));
    }

    public function setMaximum(maximum : Float) : Void {
        this.high = jre.lang.JavaMath.dmax(this.low, maximum);
        this.setValue(this.valueField);
    }

    public function value() : Float {
        return this.valueField;
    }

    public function contains(x : Int, y : Int) : Bool {
        if (this.readOnly) {
            return false;
        }
        if (this.checkboxField) {
            return x >= 0 && y >= 0 && x < this.size && y < this.size;
        }
        return !this.border && x >= Std.int(-this.size / 2) && x <= this.width + Std.int(this.size / 2) && jre.lang.JavaMath.iabs(y) <= this.size;
    }

    public function input(x : Int, press : Bool) : Void {
        if (this.readOnly) {
            return;
        }
        if (this.checkboxField) {
            if (press) {
                this.checkedField = !this.checkedField;
            }
            return;
        }
        final offset : Float = x * (this.high - this.low) / this.width;
        if (this.spacing > 0.0) {
            final ticks : haxe.Int64 = jre.lang.JavaMath.roundD(offset / this.spacing);
            final inverse : Float = 1.0 / this.spacing;
            this.setValue(this.low + ((inverse == jre.lang.JavaMath.rint(inverse) ? jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(ticks)) /inverse : jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(ticks)) *this.spacing)));
        } else {
            this.setValue(this.low + offset);
        }
    }

    public function rectangle(x1 : Int, y1 : Int, x2 : Int, y2 : Int, tint : Int) : Void {
        this.border = true;
        this.drawBorder = true;
        this.left = x1;
        this.top = y1;
        this.right = x2;
        this.bottom = y2;
        this.color = tint;
    }

    public function beginFrame() : Void {
        this.drawBorder = false;
    }

    private var pixels : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var lineColor : Int = 0;
    private var filledWidth : Int = -1;
    private function paintMeter(graphics : Graphics, x : Int, y : Int) : Void {
        final filled : Int = (this.high > this.low ? (jre.lang.JavaMath.roundD(this.width * (this.valueField - this.low) / (this.high - this.low))).low : 0);
        final length : Int = this.width * this.trackHeight;
        if (length != this.pixels.length || filled != this.filledWidth || this.lineColor != this.color) {
            if (this.pixels.length != length) {
                this.pixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...length) 0]);
            }
            this.lineColor = this.color;
            this.filledWidth = filled;
            final paint : Int = 0xff000000 | this.color;
            for (column in 0...this.width) {
                this.pixels[column] = (column < filled ? paint : 0x609ba9b8);
            }
            {
                var offset : Int = this.width;
                while (offset < length) {
                haxe.ds.Vector.blit(this.pixels, 0, this.pixels, offset, this.width);
                    offset += this.width;
                }
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width, x, (this.topAligned ? y : y - Std.int(this.trackHeight / 2)), this.width, this.trackHeight, true);
    }

    private function edge(graphics : Graphics, x : Int, y : Int, width : Int, height : Int) : Void {
        final left : Int = jre.lang.JavaMath.max(x, graphics.getClipX());
        final top : Int = jre.lang.JavaMath.max(y, graphics.getClipY());
        final right : Int = jre.lang.JavaMath.min(x + width, graphics.getClipX() + graphics.getClipWidth());
        final bottom : Int = jre.lang.JavaMath.min(y + height, graphics.getClipY() + graphics.getClipHeight());
        if (left >= right || top >= bottom) {
            return;
        }
        final length : Int = (right - left) * (bottom - top);
        if (length > this.pixels.length || this.lineColor != this.color) {
            this.pixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...length) 0]);
            this.lineColor = this.color;
            Arrays.fill(this.pixels, 0xff000000 | this.color);
        }
        graphics.drawRGB(this.pixels, 0, right - left, left, top, right - left, bottom - top, true);
    }

    public function paint(graphics : Graphics, x : Int, y : Int) : Void {
        if (this.border) {
            if (this.drawBorder) {
                final width : Int = this.right - this.left;
                final height : Int = this.bottom - this.top;
                this.edge(graphics, x + this.left, y + this.top, width, this.thickness);
                this.edge(graphics, x + this.left, y + this.bottom - this.thickness, width, this.thickness);
                this.edge(graphics, x + this.left, y + this.top, this.thickness, height);
                this.edge(graphics, x + this.right - this.thickness, y + this.top, this.thickness, height);
            }
            return;
        }
        if (this.readOnly && !this.checkboxField && (this.topAligned || this.trackHeight >= this.size)) {
            this.paintMeter(graphics, x, y);
            return;
        }
        final radius : Int = Std.int(this.size / 2);
        final width : Int = (this.checkboxField ? this.size : this.width + this.size);
        if (width <= 0 || this.size <= 0) {
            return;
        }
        if (this.pixels.length != width * this.size) {
            this.pixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...width * this.size) 0]);
        }
        final thumb : Int = radius + ((this.high > this.low ? (jre.lang.JavaMath.roundD(this.width * (this.valueField - this.low) / (this.high - this.low))).low : 0));
        final ink : Int = 0xff000000 | this.color;
        for (row in 0...this.size) {
            for (column in 0...width) {
                var pixel : Int = 0;
                if (this.checkboxField) {
                    final edge : Bool = row < 2 || column < 2 || row >= this.size - 2 || column >= this.size - 2;
                    final tick : Bool = jre.lang.JavaMath.abs(cast (row + jre.lang.JavaMath.iabs(column - Std.int(this.size / 3)) - Std.int(this.size * 2 / 3))) <= 1 && column >= Std.int(this.size / 6) && column < Std.int(this.size * 5 / 6);
                    pixel = (edge || (this.checkedField && !tick) ? ink : 0xffffffff);
                } else {
                    final dx : Int = column - thumb;
                    final dy : Int = row - radius;
                    if (dx * dx + dy * dy <= radius * radius) {
                        pixel = ink;
                    } else if (column >= radius && column < width - radius && row >= radius - Std.int(this.trackHeight / 2) && row < radius - Std.int(this.trackHeight / 2) + this.trackHeight) {
                        pixel = (column < thumb ? ink : 0xff9ba9b8);
                    }
                }
                this.pixels[row * width + column] = pixel;
            }
        }
        graphics.drawRGB(this.pixels, 0, width, (this.checkboxField ? x : x - radius), (this.checkboxField ? y : y - radius), width, this.size, true);
    }

    public function new() {
    }
}

