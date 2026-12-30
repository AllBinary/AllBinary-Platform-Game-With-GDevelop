// Generated Code Do Not Modify
package org.allbinary.game.layout;

import jre.io.File;

// Capture the game's published frame through the current rendering backend. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDScreenshot {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_backend = new GDScreenshot();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_backend : GDScreenshot;
    private static function get_backend() : GDScreenshot { ensureJavaStaticFields(); return jvalue_backend; }
    private static function set_backend(v : GDScreenshot) : GDScreenshot { ensureJavaStaticFields(); return jvalue_backend = v; }
    private static var backend(get, set) : GDScreenshot
    #else
    private static var backend : GDScreenshot = new GDScreenshot()
    #end
    ;
    public static function install(service : GDScreenshot) : Void {
        GDScreenshot.backend = service;
    }

    public static function getInstance() : GDScreenshot {
        return GDScreenshot.backend;
    }

    public function desktopPath() : String {
        return new File(System.getProperty("user.home"), "Desktop").getPath();
    }

    // throws Exception
    public function save(filename : String) : Void {
        throw new UnsupportedOperationException("No screenshot backend installed");
    }

    public function new() {
    }
}

