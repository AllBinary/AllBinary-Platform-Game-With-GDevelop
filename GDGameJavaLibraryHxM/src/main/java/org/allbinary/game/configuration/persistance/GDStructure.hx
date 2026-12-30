/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
package org.allbinary.game.configuration.persistance;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDStructure {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDStructure();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDStructure;
    private static function get_instance() : GDStructure { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDStructure
    #else
    private static final instance : GDStructure = new GDStructure()
    #end
    ;
    public static function getInstance() : GDStructure {
        return GDStructure.instance;
    }

    public var Size : Int = -1;
    public function getJSONType() : Int {
        throw new jre.lang.JavaException();
    }

    public function toJSONAsString() : String {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

