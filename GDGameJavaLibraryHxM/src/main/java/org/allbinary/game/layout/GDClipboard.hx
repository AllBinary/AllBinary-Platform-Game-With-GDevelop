// Generated Code Do Not Modify
package org.allbinary.game.layout;


// Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDClipboard {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDClipboard();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDClipboard;
    private static function get_instance() : GDClipboard { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : GDClipboard) : GDClipboard { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : GDClipboard
    #else
    private static var instance : GDClipboard = new GDClipboard()
    #end
    ;
    public static function getInstance() : GDClipboard {
        return GDClipboard.instance;
    }

    public static function install(clipboard : GDClipboard) : Void {
        GDClipboard.instance = clipboard;
    }

    public function watchPaste() : Void {
    }

    public function new() {
    }
}

