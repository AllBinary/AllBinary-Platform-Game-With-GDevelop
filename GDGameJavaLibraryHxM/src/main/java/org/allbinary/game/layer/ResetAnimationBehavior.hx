/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
package org.allbinary.game.layer;

import org.allbinary.animation.IndexedAnimation;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.math.FrameUtil;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ResetAnimationBehavior {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ResetAnimationBehavior();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ResetAnimationBehavior;
    private static function get_instance() : ResetAnimationBehavior { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ResetAnimationBehavior
    #else
    private static final instance : ResetAnimationBehavior = new ResetAnimationBehavior()
    #end
    ;
    public static function getInstance() : ResetAnimationBehavior {
        return ResetAnimationBehavior.instance;
    }

    public function resetAnimation(indexedAnimationInterfaceArray : haxe.ds.Vector<IndexedAnimation>, animationIndex : Int) : Void {
        indexedAnimationInterfaceArray[animationIndex].setFrame(0);
    }

    public function new() {
    }
}

