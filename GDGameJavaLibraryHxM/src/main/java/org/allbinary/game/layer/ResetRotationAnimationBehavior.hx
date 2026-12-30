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
import org.allbinary.math.FrameUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ResetRotationAnimationBehavior extends ResetAnimationBehavior {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ResetRotationAnimationBehavior();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ResetRotationAnimationBehavior;
    private static function get_instance() : ResetRotationAnimationBehavior { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ResetRotationAnimationBehavior
    #else
    private static final instance : ResetRotationAnimationBehavior = new ResetRotationAnimationBehavior()
    #end
    ;
    public static function getInstance() : ResetRotationAnimationBehavior {
        return ResetRotationAnimationBehavior.instance;
    }

    private final frameUtil : FrameUtil;
    public override function resetAnimation(indexedAnimationInterfaceArray : haxe.ds.Vector<IndexedAnimation>, animationIndex : Int) : Void {
        indexedAnimationInterfaceArray[animationIndex].setFrame(this.frameUtil.getFrameForAngle(0, 1));
    }

    public function new() {
        super();
        this.frameUtil = FrameUtil.getInstance();
    }
}

