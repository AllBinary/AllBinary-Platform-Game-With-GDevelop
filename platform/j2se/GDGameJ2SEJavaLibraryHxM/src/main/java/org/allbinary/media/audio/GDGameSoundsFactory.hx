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
package org.allbinary.media.audio;

import org.allbinary.media.audio.SoundsFactoryInterface;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDGameSoundsFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_STATIC = new GDGameSounds();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_STATIC : SoundsFactoryInterface;
    private static function get_STATIC() : SoundsFactoryInterface { ensureJavaStaticFields(); return jvalue_STATIC; }
    private static function set_STATIC(v : SoundsFactoryInterface) : SoundsFactoryInterface { ensureJavaStaticFields(); return jvalue_STATIC = v; }
    private static var STATIC(get, set) : SoundsFactoryInterface
    #else
    private static var STATIC : SoundsFactoryInterface = new GDGameSounds()
    #end
    ;
    public static function getInstance() : SoundsFactoryInterface {
        return GDGameSoundsFactory.STATIC;
    }

    public function new() {
    }
}

