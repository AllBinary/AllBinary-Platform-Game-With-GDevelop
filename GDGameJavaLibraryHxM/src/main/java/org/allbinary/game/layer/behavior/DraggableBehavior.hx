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
package org.allbinary.game.layer.behavior;

import javax.microedition.lcdui.Graphics;
import org.allbinary.util.BasicArrayList;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class DraggableBehavior extends GDBehavior {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new DraggableBehavior();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : DraggableBehavior;
    private static function get_instance() : DraggableBehavior { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : DraggableBehavior
    #else
    private static final instance : DraggableBehavior = new DraggableBehavior()
    #end
    ;
    public static function getInstance() : DraggableBehavior {
        return DraggableBehavior.instance;
    }

    public function new() {
        super();
    }

    public override function process_BasicArrayList_int_Graphics(gameLayerList : BasicArrayList, index : Int, graphics : Graphics) : Bool {
        return false;
    }

}

