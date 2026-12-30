// Generated Code Do Not Modify
package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;
import org.allbinary.animation.IndexedAnimation;
import org.allbinary.util.BasicArrayList;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDCameraProjection {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDCameraProjection();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDCameraProjection;
    private static function get_instance() : GDCameraProjection { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : GDCameraProjection) : GDCameraProjection { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : GDCameraProjection
    #else
    private static var instance : GDCameraProjection = new GDCameraProjection()
    #end
    ;
    public static function getInstance() : GDCameraProjection {
        return GDCameraProjection.instance;
    }

    public static function install(projection : GDCameraProjection) : Void {
        GDCameraProjection.instance = projection;
    }

    public function prepareSprite(animation : IndexedAnimation) : Void {
    }

    public function beginOpacity(graphics : Graphics, fraction : Float) : Float {
        return 1.0;
    }

    public function endOpacity(graphics : Graphics, previous : Float) : Void {
    }

    // throws Exception
    public function textBackdrop(layer : GDGameLayer, resource : String) : Void {
    }

    public function labelButtons(buttons : BasicArrayList) : Void {
    }

    public function beginLighting(graphics : Graphics) : Graphics {
        return graphics;
    }

    public function finishLighting(screen : Graphics, scene : Graphics) : Void {
    }

    public function publishFrame(scene : Graphics) : Void {
    }

    public function readFrame(graphics : Graphics, pixels : haxe.ds.Vector<Int>, width : Int, height : Int) : Bool {
        return false;
    }

    public function clipViewport(graphics : Graphics, x : Int, y : Int, width : Int, height : Int) : Int {
        graphics.clipRect(x, y, width, height);
        return 0;
    }

    public function restoreViewport(graphics : Graphics, saved : Int, x : Int, y : Int, width : Int, height : Int) : Void {
        graphics.setClip(x, y, width, height);
    }

    public function viewport(graphics : Graphics, x : Int, y : Int, scaleX : Float, scaleY : Float) : Bool {
        return false;
    }

    public function supportsSliderRotation() : Bool {
        return false;
    }

    public function rotateSlider(graphics : Graphics, zoom : Float, angle : Int, centerX : Int, centerY : Int) : Void {
    }

    public function supportsWidthScale() : Bool {
        return false;
    }

    public function scaleWidth(graphics : Graphics, widthScale : Float, originX : Int) : Graphics {
        return graphics;
    }

    public function reflect(graphics : Graphics, zoom : Float, y : Int, height : Int) : Void {
        this.transform(graphics, zoom);
    }

    public function transform(graphics : Graphics, zoom : Float) : Void {
    }

    public function new() {
    }
}

