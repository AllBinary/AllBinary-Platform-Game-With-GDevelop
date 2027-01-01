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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GDAnimationBehaviorBase" for GDAnimationBehaviorBase

class GDIndividualAnimationBehavior is GDAnimationBehaviorBase {
  javaClassName { "org.allbinary.game.layer.GDIndividualAnimationBehavior" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDIndividualAnimationBehavior.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_GDIndividualAnimationBehavior() {
  }
  initFields_GDIndividualAnimationBehavior() {
  }

  construct new() {
    initZeroes_GDIndividualAnimationBehavior()
    super()
    initFields_GDIndividualAnimationBehavior()
  }
    

    static getInstance() {
        return GDIndividualAnimationBehavior.instance
    }
    

    static hasAnimationEnded(current) {
        if ((!current.isLastFrame() || !((current.getAnimationBehavior() is IndexedAnimationBehavior)))) {
            return false
        }
        var behavior = current.getAnimationBehavior()
        return ((behavior.loopTotal >= 0) && (behavior.elapsedTime >= behavior.frameDelayTime))
    }
    

    animate(gdObject, initIndexedAnimationInterfaceArray, timeDelta) {
        var jerror0 = Fiber.new {
            if (((timeDelta <= 0) || (gdObject.timeScale == 0))) {
                return JR.methodReturn(null)
            }
            var indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation]
            var expected = gdObject.animationFrameCount()
            if (((expected > 0) && (expected != indexedAnimation.getSize()))) {
                return JR.methodReturn(null)
            }
            var timing = indexedAnimation.getAnimationBehavior()
            var forward = (gdObject.timeScale > 0)
            var looping = (timing.loopTotal < 0)
            var delay = timing.frameDelayTime
            var scaledDelta = JR.round((timeDelta * (gdObject.timeScale).abs))
            var elapsed = JR.i64((timing.elapsedTime).min(JR.i64(Long.MAX_VALUE - scaledDelta)) + scaledDelta)
            var steps = ((delay > 0) ? JR.ldiv(elapsed, delay) : 1)
            timing.elapsedTime = ((delay > 0) ? JR.lrem(elapsed, delay) : 0)
            var size = indexedAnimation.getSize()
            if ((looping && (size > 0))) {
                steps = JR.lrem(steps, size)
            } else {
                steps = (steps).min((1).max(size))
            }
            while ((steps > 0)) {
                if (((!looping && forward) && indexedAnimation.isLastFrame())) {
                    timing.elapsedTime = delay
                    break
                }
                if (forward) {
                    indexedAnimation.nextFrame()
                } else {
                    indexedAnimation.previousFrame()
                }
                steps = JR.i64(steps - 1)
            }
        }.try()
        if (jerror0 != null && !JR.isMethodReturn(jerror0)) {
            var jcaught0 = JR.caught(jerror0)
            if (JR.isA(jcaught0, "Exception")) {
                var e = jcaught0
            var commonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e)
            } else {
                Fiber.abort(jcaught0)
            }
        }
        if (JR.isMethodReturn(jerror0)) return jerror0.value
    }
}

import "../../../../org/allbinary/animation/IndexedAnimationBehavior" for IndexedAnimationBehavior
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../java/lang/Long" for Long

