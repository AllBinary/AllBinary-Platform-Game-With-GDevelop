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

import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.IndexedAnimation;
import org.allbinary.game.layout.GDObject;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDAnimationBehaviorBase {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDAnimationBehaviorBase();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : GDAnimationBehaviorBase;
    private static function get_instance() : GDAnimationBehaviorBase { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDAnimationBehaviorBase
    #else
    private static final instance : GDAnimationBehaviorBase = new GDAnimationBehaviorBase()
    #end
    ;
    public static function getInstance() : GDAnimationBehaviorBase {
        return GDAnimationBehaviorBase.instance;
    }

    public function init(gdObject : GDObject, animationInterfaceFactoryInterfaceArray : haxe.ds.Vector<AnimationInterfaceFactoryInterface>) : haxe.ds.Vector<IndexedAnimation> {
        final size : Int = animationInterfaceFactoryInterfaceArray.length;
        final initIndexedAnimationInterfaceArray : haxe.ds.Vector<IndexedAnimation> = haxe.ds.Vector.fromArrayCopy([for (index in 0...size) null]);
        for (index in 0...size) {
            try {
                initIndexedAnimationInterfaceArray[index] = (cast animationInterfaceFactoryInterfaceArray[index].getInstanceFor(jre.lang.JavaObject.hashCode(gdObject)) : IndexedAnimation);
            } catch (e : haxe.Exception) {
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                this.logUtil.put(Std.string(new StringMaker().append(Std.string(animationInterfaceFactoryInterfaceArray[index])).append(" index: ").appendint(index)), this, commonStrings.CONSTRUCTOR, e);
                this.logUtil.put(Std.string(gdObject), this, commonStrings.CONSTRUCTOR, e);
            }
        }
        return initIndexedAnimationInterfaceArray;
    }

    public function setAnimationArray(rotationAnimationInterfaceArray : haxe.ds.Vector<IndexedAnimation>) : Void {
    }

    public function hasFocus() : Bool {
        return false;
    }

    public function setFocus(focused : Bool) : Void {
    }

    public function add(gameLayer : GDGameLayer) : Void {
    }

    // throws Exception
    public function set(gameLayer : GDGameLayer, gdObject : GDObject) : Void {
    }

    public function setRotation(gameLayer : GDGameLayer, angleAdjustment : Int) : Void {
    }

    public function animate(gdObject : GDObject, initIndexedAnimationInterfaceArray : haxe.ds.Vector<IndexedAnimation>, timeDelta : haxe.Int64) : Void {
    }

    public function toString(gdObject : GDObject, stringBuffer : StringMaker) : Void {
    }

    public function new() {
    }
}

