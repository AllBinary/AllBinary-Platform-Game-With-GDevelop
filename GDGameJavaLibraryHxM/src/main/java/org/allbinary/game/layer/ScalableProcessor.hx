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

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ScalableProcessor extends ScalableBaseProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ScalableProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ScalableProcessor;
    private static function get_instance() : ScalableProcessor { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ScalableProcessor
    #else
    private static final instance : ScalableProcessor = new ScalableProcessor()
    #end
    ;
    public static function getInstance() : ScalableProcessor {
        return ScalableProcessor.instance;
    }

    public override function process(gameLayer : GDGameLayer, initIndexedAnimationInterface : IndexedAnimation) : Void {
        final gdObject : GDObject = gameLayer.gdObject;
        initIndexedAnimationInterface.setScale(gdObject.scaleX, gdObject.scaleY);
    }

    public function new() {
        super();
    }
}

