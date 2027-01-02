/*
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

/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import org.allbinary.animation.AnimationBehavior
import org.allbinary.string.CommonStrings
import org.allbinary.game.layout.GDObject
import org.allbinary.animation.IndexedAnimation
import org.allbinary.animation.IndexedAnimationBehavior

open class GDIndividualAnimationBehavior : GDAnimationBehaviorBase {
    companion object {
        private val instance: GDIndividualAnimationBehavior = GDIndividualAnimationBehavior()

        fun getInstance(): GDIndividualAnimationBehavior {
            return GDIndividualAnimationBehavior.instance
        }

        fun hasAnimationEnded(current: IndexedAnimation): Boolean {
            if (!current.isLastFrame() || !(current.getAnimationBehavior() is IndexedAnimationBehavior)) {
                return false
            }
            val behavior: IndexedAnimationBehavior = current.getAnimationBehavior() as IndexedAnimationBehavior
            return behavior.loopTotal >= 0 && behavior.elapsedTime >= behavior.frameDelayTime
        }

    }

    constructor() : super()

    public override fun animate(gdObject: GDObject, initIndexedAnimationInterfaceArray: Array<IndexedAnimation?>, timeDelta: Long) {
        try {
            if (timeDelta <= 0L || gdObject.timeScale == 0.0f) {
                return
            }
            val indexedAnimation: IndexedAnimation? = initIndexedAnimationInterfaceArray[gdObject.animation]
            val expected: Int = gdObject.animationFrameCount()
            if (expected > 0 && expected != indexedAnimation!!.getSize()) {
                return
            }
            val timing: IndexedAnimationBehavior = indexedAnimation!!.getAnimationBehavior() as IndexedAnimationBehavior
            val forward: Boolean = gdObject.timeScale > 0.0f
            val looping: Boolean = timing.loopTotal < 0
            val delay: Long = timing.frameDelayTime
            val scaledDelta: Long = Math.round(timeDelta.toDouble() * Math.abs(gdObject.timeScale.toDouble()))
            val elapsed: Long = Math.min(timing.elapsedTime, java.lang.Long.MAX_VALUE - scaledDelta) + scaledDelta
            var steps: Long = if (delay > 0L) elapsed / delay else 1L
            timing.elapsedTime = if (delay > 0L) elapsed % delay else 0L
            val size: Int = indexedAnimation!!.getSize()
            if (looping && size > 0) {
                steps %= size.toLong()
            } else {
                steps = Math.min(steps, Math.max(1, size).toLong())
            }
            while (steps > 0L) {
                if (!looping && forward && indexedAnimation!!.isLastFrame()) {
                    timing.elapsedTime = delay
                    break
                }
                if (forward) {
                    indexedAnimation!!.nextFrame()
                } else {
                    indexedAnimation!!.previousFrame()
                }
                steps--
            }
        } catch (e: Exception) {
            val commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e)
        }
    }

}


