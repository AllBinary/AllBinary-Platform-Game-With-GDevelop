// Generated Code Do Not Modify
package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
using StringTools;
using jre.lang.JavaStringMethods;

// State transitions for built-in sprite button effects with a single idle frame. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDButtonEffect {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDButtonEffect();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDButtonEffect;
    private static function get_EMPTY() : GDButtonEffect { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDButtonEffect
    #else
    public static final EMPTY : GDButtonEffect = new GDButtonEffect()
    #end
    ;
    private var mode : String = "";
    private var state : String = "";
    private var targetField : String = "";
    private var easing : String = "";
    private var start : haxe.Int64 = haxe.Int64.ofInt(0);
    private var duration : haxe.Int64 = haxe.Int64.ofInt(0);
    private var from : Float = 0.0;
    private var to : Float = 0.0;
    private var valueField : Float = 0.0;
    private var colorField : Int = 0xffffff;
    private var fromColor : Int = 0;
    private var toColor : Int = 0;
    private var source : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var output : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var width : Int;
    private var height : Int;
    private var drawWidth : Int = 0;
    private var drawHeight : Int = 0;
    private var thickness : Int;
    private var edge : Int = 0;
    private var outlined : Bool = false;
    private var outline : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(GDButtonEffect);
        if (args.length == 0) {
            this._newGDButtonEffect0();
        }
        else if (args.length == 4) {
            final mode : String = args[0];
            final asset : String = args[1];
            final thickness : Int = args[2];
            final outline : String = args[3];
            this._newGDButtonEffect1(mode, asset, thickness, outline);
        }
    }

    private function _newGDButtonEffect0() : Void {
    }

    private function _newGDButtonEffect1(mode : String, asset : String, thickness : Int, outline : String) : Void {
        this.mode = mode;
        this.thickness = thickness;
        if (!(outline.length == 0)) {
            this.edge = GDRichText.rgb(outline);
        }
        if (StringTools.endsWith(mode, "ButtonAnimationName") || StringTools.endsWith(mode, "ButtonAngleTween")) {
            return;
        }
        final image : Image = GDWorldImage.load(asset);
        this.width = image.getWidth();
        this.height = image.getHeight();
        this.source = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.width * this.height) 0]);
        image.getRGB(this.source, 0, this.width, 0, 0, this.width, this.height);
    }

    public function target() : String {
        return this.targetField;
    }

    public function value() : Float {
        return this.valueField;
    }

    public function color() : Int {
        return this.colorField;
    }

    private function ease(t : Float) : Float {
        if (("easeOutQuad" == this.easing)) {
            return t * (2.0 - t);
        }
        if (("easeInOutQuad" == this.easing)) {
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        }
        if (("easeOutBounce" == this.easing)) {
            if (t < 1.0 / 2.75) {
                return 7.5625 * t * t;
            }
            final shift : Float = (t < 2.0 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625));
            final bump : Float = t - shift / 2.75;
            return 7.5625 * bump * bump + ((shift == 1.5 ? 0.75 : (shift == 2.25 ? 0.9375 : 0.984375)));
        }
        return t;
    }

    // throws Exception
    public function update(layer : GDGameLayer, next : String, requested : String, now : haxe.Int64, easing : String, millis : haxe.Int64) : Void {
        final changed : Bool = !(next == this.state);
        if (changed) {
            this.duration = ((this.state.length == 0) ? 0 : millis);
            this.state = next;
            this.start = now;
            this.easing = easing;
            this.targetField = requested;
            if (StringTools.endsWith(this.mode, "ButtonAnimationName")) {
                if (!(requested.length == 0) && layer.gdObject.setAnimation(layer.gdObject.getAnimation(requested))) {
                    layer.resetAnimation();
                }
                return;
            }
            if (StringTools.endsWith(this.mode, "ButtonColorTintTween")) {
                this.fromColor = this.colorField;
                this.toColor = GDRichText.rgb(requested);
            } else if (!StringTools.endsWith(this.mode, "ButtonObjectEffects")) {
                this.from = this.valueField;
                this.to = jre.lang.JavaNumber.toFloat(Std.parseFloat(requested));
            }
        } else if (this.duration == 0) {
            return;
        }
        final elapsed : haxe.Int64 = jre.lang.JavaMath.max(0, now - this.start);
        if (elapsed >= this.duration) {
            this.duration = 0;
        }
        final progress : Float = (this.duration == 0 ? 1 : this.ease(jre.lang.JavaNumber.toFloat(elapsed)/ jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(this.duration))));
        this.valueField = this.from + (this.to - this.from) * progress;
        if (StringTools.endsWith(this.mode, "ButtonAngleTween")) {
            layer.gdObject.setAngle(((((jre.lang.JavaMath.roundD(this.valueField)).low) << 16) >> 16), layer);
            return;
        }
        if (StringTools.endsWith(this.mode, "ButtonScaleTween")) {
            layer.gdObject.scaleX = this.valueField;
            layer.gdObject.scaleY = this.valueField;
        }
        if (StringTools.endsWith(this.mode, "ButtonColorTintTween")) {
            this.colorField = 0;
            {
                var shift : Int = 0;
                while (shift <= 16) {
                final a : Int = (this.fromColor >>> shift) & 255;
                final b : Int = (this.toColor >>> shift) & 255;
                this.colorField |= (jre.lang.JavaMath.roundD(a + (b - a) * progress)).low << shift;
                    shift += 8;
                }
            }
        }
        this.rasterize(layer);
    }

    private function rasterize(layer : GDGameLayer) : Void {
        if (this.source.length == 0) {
            return;
        }
        final scale : Bool = StringTools.endsWith(this.mode, "ButtonScaleTween");
        this.drawWidth = jre.lang.JavaMath.max(1, (scale ? (jre.lang.JavaMath.roundD(this.width * this.valueField)).low : layer.gdObject.width));
        this.drawHeight = jre.lang.JavaMath.max(1, (scale ? (jre.lang.JavaMath.roundD(this.height * this.valueField)).low : layer.gdObject.height));
        final count : Int = this.drawWidth * this.drawHeight;
        if (this.output.length < count) {
            this.output = haxe.ds.Vector.fromArrayCopy([for (index in 0...count) 0]);
        }
        final grey : Bool = ("BlackAndWhite" == this.targetField);
        final brightness : Float = (StringTools.endsWith(this.mode, "ButtonObjectEffectTween") ? this.valueField : 1);
        final red : Float = (this.colorField >> 16 & 255) * brightness / 255.0;
        final green : Float = (this.colorField >> 8 & 255) * brightness / 255.0;
        final blue : Float = (this.colorField & 255) * brightness / 255.0;
        for (y in 0...this.drawHeight) {
            final row : Int = (jre.lang.JavaMath.idiv(y * this.height, this.drawHeight)) * this.width;
            for (x in 0...this.drawWidth) {
                final px : Int = this.source[row + jre.lang.JavaMath.idiv(x * this.width, this.drawWidth)];
                final r : Int = jre.lang.JavaMath.imin(255, jre.lang.JavaMath.d2i(((px >> 16 & 255) * red)));
                final g : Int = jre.lang.JavaMath.imin(255, jre.lang.JavaMath.d2i(((px >> 8 & 255) * green)));
                final b : Int = jre.lang.JavaMath.imin(255, jre.lang.JavaMath.d2i(((px & 255) * blue)));
                final rgb : Int = (grey ? (Std.int((r * 299 + g * 587 + b * 114) / 1000)) * 0x010101 : r << 16 | g << 8 | b);
                this.output[y * this.drawWidth + x] = (px & 0xff000000) | rgb;
            }
        }
        this.outlined = ("Outline" == this.targetField);
        if (this.outlined) {
            if (this.outline.length != count) {
                this.outline = haxe.ds.Vector.fromArrayCopy([for (index in 0...count) 0]);
            }
            for (i in 0...count) {
                this.outline[i] = (this.output[i] & 0xff000000) | this.edge;
            }
        }
    }

    public function paint(graphics : Graphics, x : Int, y : Int) : Bool {
        if (this.output.length == 0) {
            return false;
        }
        if (this.outlined) {
            for (step in 0...16) {
                final dx : Int = (jre.lang.JavaMath.roundD(cast (this.thickness * Math.cos(jre.lang.JavaNumber.divide(step * Math.PI, 8))))).low;
                final dy : Int = (jre.lang.JavaMath.roundD(cast (this.thickness * Math.sin(jre.lang.JavaNumber.divide(step * Math.PI, 8))))).low;
                graphics.drawRGB(this.outline, 0, this.drawWidth, x + dx, y + dy, this.drawWidth, this.drawHeight, true);
            }
        }
        graphics.drawRGB(this.output, 0, this.drawWidth, x, y, this.drawWidth, this.drawHeight, true);
        return true;
    }

}

