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
import org.allbinary.animation.IndexedAnimationBehavior;
import org.allbinary.game.layout.GDObject;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDIndividualAnimationBehavior extends GDAnimationBehaviorBase {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDIndividualAnimationBehavior();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDIndividualAnimationBehavior;
    private static function get_instance() : GDIndividualAnimationBehavior { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDIndividualAnimationBehavior
    #else
    private static final instance : GDIndividualAnimationBehavior = new GDIndividualAnimationBehavior()
    #end
    ;
    public static function getInstance() : GDIndividualAnimationBehavior {
        return GDIndividualAnimationBehavior.instance;
    }

    public static function hasAnimationEnded(current : IndexedAnimation) : Bool {
        if (!current.isLastFrame() || !(Std.isOfType(current.getAnimationBehavior(), IndexedAnimationBehavior))) {
            return false;
        }
        final behavior : IndexedAnimationBehavior = (cast current.getAnimationBehavior() : IndexedAnimationBehavior);
        return behavior.loopTotal >= 0 && behavior.elapsedTime >= behavior.frameDelayTime;
    }

    public override function animate(gdObject : GDObject, initIndexedAnimationInterfaceArray : haxe.ds.Vector<IndexedAnimation>, timeDelta : haxe.Int64) : Void {
        try {
            if (timeDelta <= 0 || gdObject.timeScale == 0) {
                return;
            }
            final indexedAnimation : IndexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation];
            final expected : Int = gdObject.animationFrameCount();
            if (expected > 0 && expected != indexedAnimation.getSize()) {
                return;
            }
            final timing : IndexedAnimationBehavior = (cast indexedAnimation.getAnimationBehavior() : IndexedAnimationBehavior);
            final forward : Bool = gdObject.timeScale > 0;
            final looping : Bool = timing.loopTotal < 0;
            final delay : haxe.Int64 = timing.frameDelayTime;
            final scaledDelta : haxe.Int64 = jre.lang.JavaMath.roundD(cast (jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(timeDelta)) *jre.lang.JavaMath.dabs(jre.lang.JavaNumber.toFloat(gdObject.timeScale))));
            final elapsed : haxe.Int64 = jre.lang.JavaMath.min(timing.elapsedTime, Long.MAX_VALUE - scaledDelta) + scaledDelta;
            var steps : haxe.Int64 = (delay > 0 ? jre.lang.JavaMath.ldiv(elapsed, delay) : 1);
            timing.elapsedTime = (delay > 0 ? jre.lang.JavaMath.lrem(elapsed, delay) : 0);
            final size : Int = indexedAnimation.getSize();
            if (looping && size > 0) {
                steps = jre.lang.JavaMath.lrem(steps, size);
            } else {
                steps = jre.lang.JavaMath.min(steps, jre.lang.JavaMath.imax(1, size));
            }
            while (steps > 0) {
                if (!looping && forward && indexedAnimation.isLastFrame()) {
                    timing.elapsedTime = delay;
                    break;
                }
                if (forward) {
                    indexedAnimation.nextFrame();
                } else {
                    indexedAnimation.previousFrame();
                }
                steps--;
            }
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e);
        }
    }

    public function new() {
        super();
    }
}

