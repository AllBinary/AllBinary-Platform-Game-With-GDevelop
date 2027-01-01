// Generated Code Do Not Modify
package org.allbinary.game.layout;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDPointer {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDPointer();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDPointer;
    private static function get_instance() : GDPointer { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : GDPointer) : GDPointer { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : GDPointer
    #else
    private static var instance : GDPointer = new GDPointer()
    #end
    ;
    private var visible : Bool = true;
    private var latestButtonField : Int = 1;
    private var rightPressesField : Int = 0;
    public function watchButtons() : Void {
    }

    public function recordButton(button : Int) : Void {
        if (button == 3) {
            this.rightPressesField = this.rightPressesField + 1;
        }
        this.latestButtonField = button;
    }

    public function rightPresses() : Int {
        return this.rightPressesField;
    }

    public function latestButton() : Int {
        return this.latestButtonField;
    }

    public static function getInstance() : GDPointer {
        return GDPointer.instance;
    }

    public static function install(pointer : GDPointer) : Void {
        GDPointer.instance = pointer;
    }

    public function setVisible(show : Bool) : Void {
        if (this.visible != show) {
            this.visible = show;
            this.updateCursor(show);
        }
    }

    public function updateCursor(show : Bool) : Void {
    }

    public function new() {
    }
}

