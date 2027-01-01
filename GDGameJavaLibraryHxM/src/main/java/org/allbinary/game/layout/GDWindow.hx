// Generated Code Do Not Modify
package org.allbinary.game.layout;


// Host capability to ask before the window of the program closes. A host without it closes at once. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDWindow {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDWindow();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDWindow;
    private static function get_instance() : GDWindow { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : GDWindow) : GDWindow { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : GDWindow
    #else
    private static var instance : GDWindow = new GDWindow()
    #end
    ;
    public static function getInstance() : GDWindow {
        return GDWindow.instance;
    }

    public static function install(window : GDWindow) : Void {
        GDWindow.instance = window;
    }

    public function watchClose() : Void {
    }

    public function close() : Void {
    }

    public function new() {
    }
}

