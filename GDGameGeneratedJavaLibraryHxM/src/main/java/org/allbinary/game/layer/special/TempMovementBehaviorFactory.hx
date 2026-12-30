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
class TempMovementBehaviorFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TempMovementBehaviorFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : TempMovementBehaviorFactory;
    private static function get_instance() : TempMovementBehaviorFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TempMovementBehaviorFactory
    #else
    private static final instance : TempMovementBehaviorFactory = new TempMovementBehaviorFactory()
    #end
    ;
    public static function getInstance() : TempMovementBehaviorFactory {
        return TempMovementBehaviorFactory.instance;
    }

    public var movementBehavior : TempMovementBehavior = TempMovementBehavior.NULL_TEMP_MOVEMENT_BEHAVIOR;
    public function new() {
    }
}

