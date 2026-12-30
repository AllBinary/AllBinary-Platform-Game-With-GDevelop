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
package org.allbinary.game.layer.form;

import org.allbinary.game.layer.GDAnimationBehaviorBase;
import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDSliderAnimationBehaviorFactory extends GDAnimationBehaviorBaseFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDSliderAnimationBehaviorFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDSliderAnimationBehaviorFactory;
    private static function get_instance() : GDSliderAnimationBehaviorFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDSliderAnimationBehaviorFactory
    #else
    private static final instance : GDSliderAnimationBehaviorFactory = new GDSliderAnimationBehaviorFactory()
    #end
    ;
    public static function getInstance() : GDSliderAnimationBehaviorFactory {
        return GDSliderAnimationBehaviorFactory.instance;
    }

    public override function create() : GDAnimationBehaviorBase {
        return new GDSliderAnimationBehavior();
    }

    public function new() {
        super();
    }
}

