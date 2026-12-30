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

import org.allbinary.game.layer.CollidableCompositeLayer;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TempGameLayerUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TempGameLayerUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : TempGameLayerUtil;
    private static function get_instance() : TempGameLayerUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TempGameLayerUtil
    #else
    private static final instance : TempGameLayerUtil = new TempGameLayerUtil()
    #end
    ;
    public static function getInstance() : TempGameLayerUtil {
        return TempGameLayerUtil.instance;
    }

    public final gameLayerArray : haxe.ds.Vector<CollidableCompositeLayer> = haxe.ds.Vector.fromArrayCopy([for (index in 0...5) null]);
    public function clear() : Void {
        for (index in 0...5) {
            this.gameLayerArray[index] = null;
        }
    }

    public function clear2() : Void {
        this.clear();
    }

    public function new() {
    }
}

