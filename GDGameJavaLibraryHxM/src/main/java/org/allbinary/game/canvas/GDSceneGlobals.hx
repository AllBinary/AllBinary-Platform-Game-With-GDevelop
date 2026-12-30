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
package org.allbinary.game.canvas;

import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.canvas) class GDSceneGlobals {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_ACTIVE = new ThreadLocal();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_ACTIVE : ThreadLocal<GDSceneGlobals>;
    private static function get_ACTIVE() : ThreadLocal<GDSceneGlobals> { ensureJavaStaticFields(); return jvalue_ACTIVE; }
    private static var ACTIVE(get, never) : ThreadLocal<GDSceneGlobals>
    #else
    private static final ACTIVE : ThreadLocal<GDSceneGlobals> = new ThreadLocal()
    #end
    ;
    public static function hasCurrent() : Bool {
        return GDSceneGlobals.ACTIVE.get() != null;
    }

    public function deactivate() : Void {
        if (GDSceneGlobals.ACTIVE.get() == this) {
            GDSceneGlobals.ACTIVE.remove();
        }
    }

    public static function current() : GDSceneGlobals {
        final globals : GDSceneGlobals = GDSceneGlobals.ACTIVE.get();
        if (globals == null) {
            throw new IllegalStateException("No active GDevelop scene");
        }
        return globals;
    }

    public function activate() : Void {
        GDSceneGlobals.ACTIVE.set(this);
    }

    public final instructions : GDInstructionState = new GDInstructionState();
    public final anyKeyProcessorArray : haxe.ds.Vector<GameInputProcessor> = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) null]);
    public final inputProcessorArray : haxe.ds.Vector<GameInputProcessor> = haxe.ds.Vector.fromArrayCopy([for (index in 0...InputFactory.getInstance().MAX) null]);
    public final unmappedInputProcessorArray : haxe.ds.Vector<GameInputProcessor> = haxe.ds.Vector.fromArrayCopy([for (index in 0...InputFactory.getInstance().MAX) null]);
    public function new() {
    }
}

