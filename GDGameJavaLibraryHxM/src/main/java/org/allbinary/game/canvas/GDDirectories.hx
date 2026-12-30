// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.logic.io.file.FileSystem;

// Host capability for the synchronous, single-directory GDevelop action. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDDirectories {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_service = new GDDirectories();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public static final OK : String = "ok";
    public static final ERROR : String = "error";
    #if cpp
    private static var jvalue_service : GDDirectories;
    private static function get_service() : GDDirectories { ensureJavaStaticFields(); return jvalue_service; }
    private static function set_service(v : GDDirectories) : GDDirectories { ensureJavaStaticFields(); return jvalue_service = v; }
    private static var service(get, set) : GDDirectories
    #else
    private static var service : GDDirectories = new GDDirectories()
    #end
    ;
    public static function install(service : GDDirectories) : Void {
        GDDirectories.service = service;
    }

    public static function getInstance() : GDDirectories {
        return GDDirectories.service;
    }

    public function desktopPath() : String {
        return FileSystem.DesktopPath();
    }

    public function documentsPath() : String {
        return "";
    }

    public function makeDirectory(path : String) : Bool {
        return false;
    }

    public function new() {
    }
}

