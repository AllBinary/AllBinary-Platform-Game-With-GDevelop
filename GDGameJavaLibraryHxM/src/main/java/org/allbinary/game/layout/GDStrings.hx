/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
package org.allbinary.game.layout;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDStrings;
    private static function get_instance() : GDStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDStrings
    #else
    private static final instance : GDStrings = new GDStrings()
    #end
    ;
    public static function getInstance() : GDStrings {
        return GDStrings.instance;
    }

    public final CANVAS_NEW : String = "Canvas is to new to process this action: ";
    public final SCENE_NEW : String = "Scene is to new to process this action: ";
    public final LONG_RUNNING_WHILE_LOOP : String = " Long Running While Loop: ";
    public function new() {
    }
}

