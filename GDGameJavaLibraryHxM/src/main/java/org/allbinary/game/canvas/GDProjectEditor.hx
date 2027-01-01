// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;

// Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDProjectEditor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_service = new GDProjectEditor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_service : GDProjectEditor;
    private static function get_service() : GDProjectEditor { ensureJavaStaticFields(); return jvalue_service; }
    private static function set_service(v : GDProjectEditor) : GDProjectEditor { ensureJavaStaticFields(); return jvalue_service = v; }
    private static var service(get, set) : GDProjectEditor
    #else
    private static var service : GDProjectEditor = new GDProjectEditor()
    #end
    ;
    public static function install(service : GDProjectEditor) : Void {
        GDProjectEditor.service = service;
    }

    public static function getInstance() : GDProjectEditor {
        return GDProjectEditor.service;
    }

    public function run(command : String, argument : String) : String {
        return "";
    }

    public function text(part : String, row : Int, key : String) : String {
        return "";
    }

    public function number(part : String, row : Int, key : String) : Int {
        return 0;
    }

    public function mayClose() : Bool {
        return true;
    }

    public function paintPart(graphics : Graphics, part : String, x : Int, y : Int, width : Int, height : Int) : Void {
    }

    public function new() {
    }
}

