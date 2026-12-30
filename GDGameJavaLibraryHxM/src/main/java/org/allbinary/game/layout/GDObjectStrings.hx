/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
class GDObjectStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDObjectStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDObjectStrings;
    private static function get_instance() : GDObjectStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDObjectStrings
    #else
    private static final instance : GDObjectStrings = new GDObjectStrings()
    #end
    ;
    public static function getInstance() : GDObjectStrings {
        return GDObjectStrings.instance;
    }

    public final GDOBJECT : String = "GDObject";
    public final NAME : String = "name";
    public final GD_GAME_LAYER_WAS_NULL : String = "GDGameLayer was null";
    public final CALLING_GDNODE : String = " calling GDNode: ";
    public function new() {
    }
}

