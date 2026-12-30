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
package org.allbinary.game.init;

import org.allbinary.game.resource.ResourceInitialization;
import org.allbinary.game.resource.GDGameJ2MEEarlyResourceInitialization;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDGameStaticInitializerFactory extends BasicBuildGameInitializerFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_STATIC = new J2MEGDGameStaticInitializer(haxe.ds.Vector.fromArrayCopy(([new GDGameJ2MEEarlyResourceInitialization(), new GDGameResourceInitialization(), new GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(), new GDGameJ2MEAnimationInterfaceFactoryResourceInitialization()] : Array<ResourceInitialization>)), 15);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_STATIC : GameInitializationInterface;
    private static function get_STATIC() : GameInitializationInterface { ensureJavaStaticFields(); return jvalue_STATIC; }
    private static function set_STATIC(v : GameInitializationInterface) : GameInitializationInterface { ensureJavaStaticFields(); return jvalue_STATIC = v; }
    private static var STATIC(get, set) : GameInitializationInterface
    #else
    private static var STATIC : GameInitializationInterface = new J2MEGDGameStaticInitializer(haxe.ds.Vector.fromArrayCopy(([new GDGameJ2MEEarlyResourceInitialization(), new GDGameResourceInitialization(), new GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(), new GDGameJ2MEAnimationInterfaceFactoryResourceInitialization()] : Array<ResourceInitialization>)), 15)
    #end
    ;
    public override function getInstanceFor() : GameInitializationInterface {
        return GDGameStaticInitializerFactory.STATIC;
    }

    public function new() {
        super();
    }
}

