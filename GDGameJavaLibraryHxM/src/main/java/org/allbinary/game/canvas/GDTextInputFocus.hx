// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.game.layer.GDGameLayer;

// Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDTextInputFocus {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_service = new GDTextInputFocus();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public static final KEY_NONE : Int = 0;
    public static final KEY_BACKSPACE : Int = 1;
    public static final KEY_DELETE : Int = 2;
    public static final KEY_LEFT : Int = 3;
    public static final KEY_RIGHT : Int = 4;
    public static final KEY_HOME : Int = 5;
    public static final KEY_END : Int = 6;
    public static final KEY_ENTER : Int = 7;
    public static final KEY_ESCAPE : Int = 8;
    #if cpp
    private static var jvalue_service : GDTextInputFocus;
    private static function get_service() : GDTextInputFocus { ensureJavaStaticFields(); return jvalue_service; }
    private static function set_service(v : GDTextInputFocus) : GDTextInputFocus { ensureJavaStaticFields(); return jvalue_service = v; }
    private static var service(get, set) : GDTextInputFocus
    #else
    private static var service : GDTextInputFocus = new GDTextInputFocus()
    #end
    ;
    public static function install(service : GDTextInputFocus) : Void {
        GDTextInputFocus.service = service;
    }

    public static function getInstance() : GDTextInputFocus {
        return GDTextInputFocus.service;
    }

    public function focus(layer : GDGameLayer) : Void {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(true);
    }

    public function click(layer : GDGameLayer, inside : Bool) : Void {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(inside);
    }

    public function submissions(layer : GDGameLayer) : Int {
        return 0;
    }

    public function press(layer : GDGameLayer, x : Int) : Void {
    }

    public function key(key : Int, character : Int, isShift : Bool, isControl : Bool) : Bool {
        return false;
    }

    public function copy(isCut : Bool) : String {
        return "";
    }

    public function paste(text : String) : Bool {
        return false;
    }

    public function new() {
    }
}

