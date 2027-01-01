/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.animation.IndexedAnimation
import _root_.org.allbinary.animation.IndexedAnimationBehavior
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.string.CommonStrings

/**  *  * @author User  */
class GDIndividualAnimationBehavior extends GDAnimationBehaviorBase {
    import _root_.org.allbinary.game.layer.GDIndividualAnimationBehavior.{*}

    override def animate(gdObject : GDObject, initIndexedAnimationInterfaceArray : Array[IndexedAnimation], timeDelta : Long) : Unit = {
        try {
            if ((timeDelta <= 0) || (gdObject.timeScale == 0)) {
                return
            }
            val indexedAnimation : IndexedAnimation = initIndexedAnimationInterfaceArray(gdObject.animation)
            // an out-of-range frame into the real image once loading finishes.
            val expected : Int = gdObject.animationFrameCount()
            if ((expected > 0) && (expected != indexedAnimation.getSize())) {
                return
            }
            val timing : IndexedAnimationBehavior = indexedAnimation.getAnimationBehavior().asInstanceOf[IndexedAnimationBehavior]
            val forward : Boolean = gdObject.timeScale > 0
            val looping : Boolean = timing.loopTotal < 0
            val delay : Long = timing.frameDelayTime
            val scaledDelta : Long = Math.round(timeDelta * Math.abs(gdObject.timeScale.toDouble))
            val elapsed : Long = Math.min(timing.elapsedTime, _root_.java.lang.Long.MAX_VALUE - scaledDelta) + scaledDelta
            // A zero-delay animation advances once per update.
            var steps : Long = (if (delay > 0) elapsed / delay else 1)
            timing.elapsedTime = (if (delay > 0) elapsed % delay else 0)
            val size : Int = indexedAnimation.getSize()
            if (looping && (size > 0)) {
                steps %= size
            } else {
                steps = Math.min(steps, Math.max(1, size))
            }

            {
                scala.util.boundary { (break_N70898 : scala.util.boundary.Label[Unit]) ?=>
                    while (steps > 0) {
                        if ((!looping && forward) && indexedAnimation.isLastFrame()) {
                            // AnimationEnded2 waits until the entire last frame has elapsed.
                            timing.elapsedTime = delay
                            scala.util.boundary.break()(using break_N70898)
                        }
                        if (forward) {
                            indexedAnimation.nextFrame()
                        } else {
                            indexedAnimation.previousFrame()
                        }
                        steps -= 1
                    }
                }
            }
        } catch {
            case breakException: scala.util.boundary.Break[?] => throw breakException
            case e : Exception => {
                val commonStrings : CommonStrings = CommonStrings.getInstance()
                //logUtil.put(new StringMaker().append(this.getName()).append(" GDObject name: ").append(this.gdObject.name).toString(), this, "animate");
                this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e)
            }
        }
    }

}

object GDIndividualAnimationBehavior {
    export GDAnimationBehaviorBase.{instance as _, getInstance as _, *}
    private val instance : GDIndividualAnimationBehavior = new GDIndividualAnimationBehavior()

    /**      * @return the instance      */
    def getInstance() : GDIndividualAnimationBehavior = {
        return GDIndividualAnimationBehavior.instance
    }

    def hasAnimationEnded(current : IndexedAnimation) : Boolean = {
        if (!current.isLastFrame() || !(current.getAnimationBehavior().isInstanceOf[IndexedAnimationBehavior])) {
            return false
        }
        val behavior : IndexedAnimationBehavior = current.getAnimationBehavior().asInstanceOf[IndexedAnimationBehavior]
        return (behavior.loopTotal >= 0) && (behavior.elapsedTime >= behavior.frameDelayTime)
    }

}


