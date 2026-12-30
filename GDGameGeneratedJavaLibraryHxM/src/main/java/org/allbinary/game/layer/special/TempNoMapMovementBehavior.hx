/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
package org.allbinary.game.layer.special;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class TempNoMapMovementBehavior extends TempMovementBehavior {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TempNoMapMovementBehavior();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : TempNoMapMovementBehavior;
    private static function get_instance() : TempNoMapMovementBehavior { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TempNoMapMovementBehavior
    #else
    private static final instance : TempNoMapMovementBehavior = new TempNoMapMovementBehavior()
    #end
    ;
    public static function getInstance() : TempNoMapMovementBehavior {
        return TempNoMapMovementBehavior.instance;
    }

    public function new() {
        super();
    }
}

