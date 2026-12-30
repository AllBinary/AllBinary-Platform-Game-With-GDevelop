// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.HashMap;
import javax.microedition.lcdui.Image;

// A single optional animation binding per live layer. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.layer) class GDSkeletalSprite {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDSkeletalSprite();
            jvalue_FACTORIES = new HashMap();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDSkeletalSprite;
    private static function get_EMPTY() : GDSkeletalSprite { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDSkeletalSprite
    #else
    public static final EMPTY : GDSkeletalSprite = new GDSkeletalSprite()
    #end
    ;
    #if cpp
    private static var jvalue_FACTORIES : HashMap<String, GDSkeletalSprite_Factory>;
    private static function get_FACTORIES() : HashMap<String, GDSkeletalSprite_Factory> { ensureJavaStaticFields(); return jvalue_FACTORIES; }
    private static var FACTORIES(get, never) : HashMap<String, GDSkeletalSprite_Factory>
    #else
    private static final FACTORIES : HashMap<String, GDSkeletalSprite_Factory> = new HashMap()
    #end
    ;
    private var fractionalMillis : Float = 0.0;
    public var horizontalAnchor : Float = 0.0;
    public var verticalAnchor : Float = 0.0;
    public function offsetX(width : Int) : Int {
        return jre.lang.JavaMath.roundF(width * this.horizontalAnchor);
    }

    public function offsetY(height : Int) : Int {
        return jre.lang.JavaMath.roundF(height * this.verticalAnchor);
    }

    public function scaledMillis(elapsed : haxe.Int64, speed : Float) : haxe.Int64 {
        if (elapsed <= 0 || speed == 0.0) {
            return 0;
        }
        final scaled : Float = this.fractionalMillis + jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(elapsed)) *jre.lang.JavaMath.dabs(jre.lang.JavaNumber.f2d(speed));
        final whole : haxe.Int64 = jre.lang.JavaMath.d2l(scaled);
        this.fractionalMillis = scaled- jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(whole));
        return whole;
    }

    public static function register(key : String, factory : GDSkeletalSprite_Factory) : Void {
        GDSkeletalSprite.FACTORIES.put(key, factory);
    }

    // throws Exception
    public static function update(layer : GDGameLayer, key : String, millis : haxe.Int64) : Void {
        if (layer.skeleton == GDSkeletalSprite.EMPTY) {
            final factory : GDSkeletalSprite_Factory = GDSkeletalSprite.FACTORIES.get(key);
            if (factory == null) {
                throw new IllegalStateException("Missing skeletal sprite factory " + key);
            }
            final width : Int = layer.gdObject.width;
            final height : Int = layer.gdObject.height;
            if (width <= 0 || height <= 0) {
                return;
            }
            layer.skeleton = factory.create(width, height);
        }
        final clip : String = layer.gdObject.getAnimationFromIndex(layer.gdObject.animation);
        layer.skeleton.setMixDuration(layer.gdObject.animationMixingDuration);
        final pixels : haxe.ds.Vector<Int> = layer.skeleton.advance(clip, (layer.animationPaused ? 0 : layer.skeleton.scaledMillis(millis, layer.gdObject.timeScale)));
        if (pixels.length != 0) {
            if (layer.worldImage.length == 0) {
                final first : Image = Image.createRGBImage(pixels, layer.gdObject.width, layer.gdObject.height, true);
                layer.worldImage = haxe.ds.Vector.fromArrayCopy(([new GDWorldImage(first)] : Array<GDWorldImage>));
            }
            layer.worldImage[0].setFrame(pixels);
        }
    }

    public function setMixDuration(seconds : Float) : Void {
    }

    // throws Exception
    public function advance(clip : String, millis : haxe.Int64) : haxe.ds.Vector<Int> {
        return haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    }

    public function new() {
    }
}

