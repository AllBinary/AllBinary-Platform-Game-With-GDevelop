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
package org.allbinary.game.gd.input;

import org.allbinary.game.input.GameKeyFactory;
import org.allbinary.game.input.mapping.GameInputMapping;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDGameGameInputMappingFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new GDGameGameInputMappingFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : GDGameGameInputMappingFactory;
    private static function get_SINGLETON() : GDGameGameInputMappingFactory { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : GDGameGameInputMappingFactory
    #else
    private static final SINGLETON : GDGameGameInputMappingFactory = new GDGameGameInputMappingFactory()
    #end
    ;
    public static function getInstance() : GDGameGameInputMappingFactory {
        return GDGameGameInputMappingFactory.SINGLETON;
    }

    private var gameInputMappingArray : haxe.ds.Vector<GameInputMapping> = haxe.ds.Vector.fromArrayCopy([for (index in 0...7) null]);
    public function new() {
        final gameKeyFactory : GameKeyFactory = GameKeyFactory.getInstance();
        this.gameInputMappingArray[0] = new GameInputMapping("Fire", gameKeyFactory.KEY_NUM1);
        this.gameInputMappingArray[1] = new GameInputMapping("Up", gameKeyFactory.UP);
        this.gameInputMappingArray[2] = new GameInputMapping("Left", gameKeyFactory.LEFT);
        this.gameInputMappingArray[3] = new GameInputMapping("Right", gameKeyFactory.RIGHT);
        this.gameInputMappingArray[4] = new GameInputMapping("Down", gameKeyFactory.DOWN);
        this.gameInputMappingArray[5] = new GameInputMapping("Zoom Out", gameKeyFactory.KEY_NUM3);
        this.gameInputMappingArray[6] = new GameInputMapping("Zoom In", gameKeyFactory.KEY_NUM0);
    }

    public function get() : haxe.ds.Vector<GameInputMapping> {
        return this.gameInputMappingArray;
    }

}

