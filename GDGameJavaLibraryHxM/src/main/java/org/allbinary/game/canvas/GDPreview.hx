// Generated Code Do Not Modify
package org.allbinary.game.canvas;


// Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDPreview {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_service = new GDPreview();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_service : GDPreview;
    private static function get_service() : GDPreview { ensureJavaStaticFields(); return jvalue_service; }
    private static function set_service(v : GDPreview) : GDPreview { ensureJavaStaticFields(); return jvalue_service = v; }
    private static var service(get, set) : GDPreview
    #else
    private static var service : GDPreview = new GDPreview()
    #end
    ;
    public static function install(service : GDPreview) : Void {
        GDPreview.service = service;
    }

    public static function getInstance() : GDPreview {
        return GDPreview.service;
    }

    public function load(path : String) : Void {
    }

    public function show(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            this.show_();
            return null;
        }
        if (args.length == 2) {
            this.show_String_String(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: show");
    }

    public function show_() : Void {
    }

    public function show_String_String(path : String, text : String) : Void {
    }

    public function new() {
    }
}

