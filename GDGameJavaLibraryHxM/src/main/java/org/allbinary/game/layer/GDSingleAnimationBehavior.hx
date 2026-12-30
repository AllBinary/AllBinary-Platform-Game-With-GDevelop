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
package org.allbinary.game.layer;

import org.allbinary.animation.IndexedAnimation;
import org.allbinary.game.layout.GDObject;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDSingleAnimationBehavior extends GDAnimationBehaviorBase {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDSingleAnimationBehavior();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDSingleAnimationBehavior;
    private static function get_instance() : GDSingleAnimationBehavior { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDSingleAnimationBehavior
    #else
    private static final instance : GDSingleAnimationBehavior = new GDSingleAnimationBehavior()
    #end
    ;
    public static function getInstance() : GDSingleAnimationBehavior {
        return GDSingleAnimationBehavior.instance;
    }

    private var elapsedTime : haxe.Int64;
    public override function animate(gdObject : GDObject, initIndexedAnimationInterfaceArray : haxe.ds.Vector<IndexedAnimation>, timeDelta : haxe.Int64) : Void {
        try {
            this.elapsedTime += timeDelta;
            if (this.elapsedTime > 200) {
                this.elapsedTime = this.elapsedTime - 200;
                initIndexedAnimationInterfaceArray[gdObject.animation].nextFrame();
            }
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e);
        }
    }

    public function new() {
        super();
        this.elapsedTime = 0;
    }
}

