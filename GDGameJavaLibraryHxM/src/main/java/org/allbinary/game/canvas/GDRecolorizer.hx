// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.HashMap;
import javax.microedition.lcdui.Image;
import org.allbinary.game.layer.GDWorldImage;

// Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.canvas) class GDRecolorizer {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDRecolorizer();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDRecolorizer;
    private static function get_EMPTY() : GDRecolorizer { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDRecolorizer
    #else
    public static final EMPTY : GDRecolorizer = new GDRecolorizer()
    #end
    ;
    private var rules : haxe.ds.Vector<GDRecolorizer_Rule>;
    private var sources : haxe.ds.Vector<haxe.ds.Vector<GDWorldImage>>;
    private var rendered : HashMap<GDWorldImage, GDWorldImage> = new HashMap();
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(GDRecolorizer);
        if (args.length == 0) {
            this._newGDRecolorizer0();
        }
        else if (args.length == 3) {
            final previous : GDRecolorizer = args[0];
            final sources : haxe.ds.Vector<haxe.ds.Vector<GDWorldImage>> = args[1];
            final rule : GDRecolorizer_Rule = args[2];
            this._newGDRecolorizer1(previous, sources, rule);
        }
    }

    private function _newGDRecolorizer0() : Void {
        this.rules = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.sources = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...0) null])]);
    }

    private function _newGDRecolorizer1(previous : GDRecolorizer, sources : haxe.ds.Vector<haxe.ds.Vector<GDWorldImage>>, rule : GDRecolorizer_Rule) : Void {
        this.sources = sources;
        this.rules = haxe.ds.Vector.fromArrayCopy([for (index in 0...previous.rules.length + 1) null]);
        haxe.ds.Vector.blit(previous.rules, 0, this.rules, 0, previous.rules.length);
        this.rules[previous.rules.length] = rule;
    }

    public static function apply(pixels : haxe.ds.Vector<Int>, rules : haxe.ds.Vector<GDRecolorizer_Rule>) : Void {
        final pixel : GDRecolorizer_Hsl = new GDRecolorizer_Hsl(0);
        for (i in 0...pixels.length) {
            final color : Int = pixels[i];
            if ((color >>> 24) == 0) {
                continue;
            }
            pixel.set(color);
            {
                var j : Int = rules.length - 1;
                while (j >= 0) {
                if (rules[j].matches(pixel)) {
                    pixels[i] = (color & 0xff000000) | rules[j].rgb(pixel);
                    break;
                }
                    j--;
                }
            }
        }
    }

    public function frame(animation : Int, frame : Int) : GDWorldImage {
        final frames : haxe.ds.Vector<GDWorldImage> = this.sources[jre.lang.JavaMath.max(0, jre.lang.JavaMath.imin(animation, this.sources.length - 1))];
        final source : GDWorldImage = frames[jre.lang.JavaMath.floorMod(frame, frames.length)
            ];
        if (!this.rendered.containsKey(source)) {
            final image : Image = source.getSource();
            final width : Int = image.getWidth();
            final height : Int = image.getHeight();
            final pixels : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...width * height) 0]);
            image.getRGB(pixels, 0, width, 0, 0, width, height);
            GDRecolorizer.apply(pixels, this.rules);
            final mapped : GDWorldImage = new GDWorldImage(image);
            mapped.setFrame(pixels);
            this.rendered.put(source, mapped);
        }
        return this.rendered.get(source);
    }

}

