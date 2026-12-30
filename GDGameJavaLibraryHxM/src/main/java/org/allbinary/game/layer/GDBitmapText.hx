// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.HashMap;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
using StringTools;
using jre.lang.JavaStringMethods;

// Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDBitmapText {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDBitmapText();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDBitmapText;
    private static function get_EMPTY() : GDBitmapText { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDBitmapText
    #else
    public static final EMPTY : GDBitmapText = new GDBitmapText()
    #end
    ;
    private var glyphs : HashMap<Null<Int>, haxe.ds.Vector<Int>> = new HashMap();
    private var lineHeight : Int;
    private var wrap : Int;
    private var atlasWidth : Int;
    private var scale : Float;
    private var atlas : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var pixels : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var mask : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var widthField : Int = 0;
    private var heightField : Int = 0;
    private var tintField : Int;
    private var textField : String = "";
    private var recolor : Bool = true;
    private var outlined : String = "";
    private var buttonThickness : Int = 0;
    private var buttonColor : Int = 0;
    private var buttonPixels : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    public function buttonOutline(thickness : Int, color : String) : Void {
        if (this == GDBitmapText.EMPTY) {
            return;
        }
        final edge : Int = (thickness > 0 && !(color.length == 0) ? GDRichText.rgb(color) : 0);
        if (this.buttonThickness == thickness && this.buttonColor == edge) {
            return;
        }
        this.buttonThickness = thickness;
        this.buttonColor = edge;
        this.recolor = true;
    }

    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(GDBitmapText);
        if (args.length == 0) {
            this._newGDBitmapText0();
        }
        else if (args.length == 6) {
            final asset : String = args[0];
            final metrics : String = args[1];
            final scale : Float = args[2];
            final wrap : Int = args[3];
            final tint : Int = args[4];
            final initial : String = args[5];
            this._newGDBitmapText1(asset, metrics, scale, wrap, tint, initial);
        }
    }

    private function _newGDBitmapText0() : Void {
    }

    private function _newGDBitmapText1(asset : String, metrics : String, scale : Float, wrap : Int, tint : Int, initial : String) : Void {
        final image : Image = GDWorldImage.load(asset);
        this.atlasWidth = image.getWidth();
        this.atlas = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.atlasWidth * image.getHeight()) 0]);
        image.getRGB(this.atlas, 0, this.atlasWidth, 0, 0, this.atlasWidth, image.getHeight());
        this.scale = scale;
        this.wrap = wrap;
        this.tintField = tint;
        final fields : haxe.ds.Vector<String> = jre.lang.JavaString.split(metrics, ",");
        this.lineHeight = jre.lang.Integer.parseInt(fields[0]);
        {
            var i : Int = 1;
            while (i + 7 < fields.length) {
            final glyph : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...7) 0]);
            for (k in 0...7) {
                glyph[k] = jre.lang.Integer.parseInt(fields[i + k + 1]);
            }
            this.glyphs.put(jre.lang.Integer.parseInt(fields[i]), glyph);
                i += 8;
            }
        }
        final value : jre.lang.StringBuilder = new jre.lang.StringBuilder();
        if (!(initial.length == 0)) {
            for (jforeachN67600 in jre.lang.JavaIterable.of(jre.lang.JavaString.split(initial, ","))) {
                var code : String = jforeachN67600;
                value.appendChar(((jre.lang.JavaNumber.toInt(jre.lang.Integer.parseInt(code))) & 0xFFFF));
            }
        }
        this.setText(Std.string(value));
    }

    public function text() : String {
        return this.textField;
    }

    public function tint() : Int {
        return this.tintField;
    }

    public function width() : Int {
        return this.widthField;
    }

    public function height() : Int {
        return this.heightField;
    }

    public function setTint(color : Int) : Void {
        if (this != GDBitmapText.EMPTY && this.tintField != color) {
            this.tintField = color;
            this.recolor = true;
        }
    }

    private function wordWidth(start : Int) : Int {
        var length : Int = 0;
        {
            var i : Int = start;
            while (i < this.textField.length && !StringTools.isSpace(String.fromCharCode(this.textField.charCodeAt(i)), 0)) {
            final glyph : haxe.ds.Vector<Int> = this.glyphs.get(this.textField.charCodeAt(i));
            if (glyph != null) {
                length += glyph[6];
            }
                i++;
            }
        }
        return length;
    }

    public function colorGlyphs(symbols : String, rgb : Int) : Void {
        this.outlined = ((rgb & 0xffffff) == 0xffffff ? symbols : "");
        for (i in 0...symbols.length) {
            final glyph : haxe.ds.Vector<Int> = this.glyphs.get(symbols.charCodeAt(i));
            if (glyph == null) {
                continue;
            }
            for (y in 0...glyph[3]) {
                final start : Int = (glyph[1] + y) * this.atlasWidth + glyph[0];
                for (x in 0...glyph[2]) {
                    this.atlas[start + x] = (this.atlas[start + x] & 0xff000000) | (rgb & 0xffffff);
                }
            }
        }
    }

    public function setText(value : String) : Void {
        if (this == GDBitmapText.EMPTY || (this.textField == value)) {
            return;
        }
        this.textField = value;
        var maxWidth : Int = 0;
        for (pass in 0...2) {
            var x : Int = 0;
            var y : Int = 0;
            for (i in 0...value.length) {
                final letter : Int = value.charCodeAt(i);
                if (letter == "\n".code) {
                    x = 0;
                    y += this.lineHeight;
                    continue;
                }
                final glyph : haxe.ds.Vector<Int> = this.glyphs.get(letter);
                if (glyph == null) {
                    continue;
                }
                if (this.wrap > 0 && x > 0 && i > 0 && StringTools.isSpace(String.fromCharCode(value.charCodeAt(i - 1)), 0) && (x + this.wordWidth(i)) * this.scale > this.wrap) {
                    x = 0;
                    y += this.lineHeight;
                }
                if (pass == 1) {
                    if (this.outlined.indexOf(String.fromCharCode(letter)) >= 0) {
                        this.outline(glyph, x + glyph[4], y + glyph[5]);
                    }
                    this.drawGlyph(glyph, x + glyph[4], y + glyph[5]);
                }
                maxWidth = jre.lang.JavaMath.imax(maxWidth, x + glyph[4] + glyph[2]);
                x += glyph[6];
            }
            if (pass == 0) {
                this.widthField = jre.lang.JavaMath.imax(1, jre.lang.JavaMath.d2i(Math.fceil(maxWidth * this.scale)));
                this.heightField = jre.lang.JavaMath.imax(1, jre.lang.JavaMath.d2i(Math.fceil((y + this.lineHeight) * this.scale)));
                this.mask = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.widthField * this.heightField) 0]);
                this.pixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.mask.length) 0]);
            }
        }
        this.recolor = true;
    }

    private function drawGlyph(glyph : haxe.ds.Vector<Int>, dx : Int, dy : Int) : Void {
        final left : Int = (jre.lang.JavaMath.roundD(dx * this.scale)).low;
        final top : Int = (jre.lang.JavaMath.roundD(dy * this.scale)).low;
        {
            var y : Int = 0;
            while (y < glyph[3] * this.scale && top + y < this.heightField) {
                // continue skips the update below
            if (top + y < 0) {
                { y++; continue; }
            }
            {
                var x : Int = 0;
                while (x < glyph[2] * this.scale && left + x < this.widthField) {
                    // continue skips the update below
                if (left + x < 0) {
                    { x++; continue; }
                }
                final pixel : Int = this.atlas[(glyph[1] + jre.lang.JavaMath.d2i((y / this.scale))) * this.atlasWidth + glyph[0] + jre.lang.JavaMath.d2i((x / this.scale))];
                if ((pixel >>> 24) != 0) {
                    this.mask[(top + y) * this.widthField + left + x] = pixel;
                }
                    x++;
                }
            }
                y++;
            }
        }
    }

    private function outline(glyph : haxe.ds.Vector<Int>, dx : Int, dy : Int) : Void {
        final left : Int = jre.lang.JavaMath.d2i((dx * this.scale));
        final top : Int = jre.lang.JavaMath.d2i((dy * this.scale));
        for (y in 0...Std.int(glyph[3] * this.scale)) {
            for (x in 0...Std.int(glyph[2] * this.scale)) {
                final pixel : Int = this.atlas[(glyph[1] + jre.lang.JavaMath.d2i((y / this.scale))) * this.atlasWidth + glyph[0] + jre.lang.JavaMath.d2i((x / this.scale))];
                if ((pixel >>> 24) < 128) {
                    continue;
                }
                for (row in jre.lang.JavaMath.imax(0, top + y - 1)...jre.lang.JavaMath.imin(this.heightField - 1, top + y + 1) + 1) {
                    for (col in jre.lang.JavaMath.imax(0, left + x - 1)...jre.lang.JavaMath.imin(this.widthField - 1, left + x + 1) + 1) {
                        final index : Int = row * this.widthField + col;
                        if (this.mask[index] == 0) {
                            this.mask[index] = 0xff202020;
                        }
                    }
                }
            }
        }
    }

    public function paint(graphics : Graphics, x : Int, y : Int) : Void {
        if (this.pixels.length == 0) {
            return;
        }
        if (this.recolor) {
            if (this.buttonThickness > 0 && this.buttonPixels.length != this.mask.length) {
                this.buttonPixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.mask.length) 0]);
            }
            for (i in 0...this.mask.length) {
                final pixel : Int = this.mask[i];
                if (this.buttonThickness > 0) {
                    this.buttonPixels[i] = (pixel & 0xff000000) | (this.buttonColor & 0xffffff);
                }
                final red : Int = Std.int(((pixel >>> 16) & 255) * ((this.tintField >>> 16) & 255) / 255);
                final green : Int = Std.int(((pixel >>> 8) & 255) * ((this.tintField >>> 8) & 255) / 255);
                final blue : Int = Std.int((pixel & 255) * (this.tintField & 255) / 255);
                this.pixels[i] = (pixel & 0xff000000) | (red << 16) | (green << 8) | blue;
            }
            this.recolor = false;
        }
        if (this.buttonThickness > 0) {
            for (step in 0...16) {
                final dx : Int = (jre.lang.JavaMath.roundD(cast (this.buttonThickness * Math.cos(jre.lang.JavaNumber.divide(step * Math.PI, 8))))).low;
                final dy : Int = (jre.lang.JavaMath.roundD(cast (this.buttonThickness * Math.sin(jre.lang.JavaNumber.divide(step * Math.PI, 8))))).low;
                graphics.drawRGB(this.buttonPixels, 0, this.widthField, x + dx, y + dy, this.widthField, this.heightField, true);
            }
        }
        graphics.drawRGB(this.pixels, 0, this.widthField, x, y, this.widthField, this.heightField, true);
    }

}

