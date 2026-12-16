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
            val indexedAnimation : IndexedAnimation = initIndexedAnimationInterfaceArray(gdObject.animation)
            //this.logUtil.putF(indexedAnimation.toString(), gdObject, "animate");
            val indexedAnimationBehavior : IndexedAnimationBehavior = indexedAnimation.getAnimationBehavior().asInstanceOf[IndexedAnimationBehavior]
            //animations/directions/loop
            if ((indexedAnimationBehavior.loopTotal < 0) || !indexedAnimation.isLastFrame()) {
                indexedAnimationBehavior.elapsedTime += timeDelta
                //animations/directions/timeBetweenFrames
                if (indexedAnimationBehavior.elapsedTime > (indexedAnimationBehavior.frameDelayTime / Math.abs(gdObject.timeScale))) {
                    //indexedAnimationBehavior.elapsedTime - indexedAnimationBehavior.frameDelayTime;
                    indexedAnimationBehavior.elapsedTime = 0
                    if (gdObject.timeScale > 0) {
                        indexedAnimation.nextFrame()
                    } else {
                        indexedAnimation.previousFrame()
                    }
                }
            }
        } catch {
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

}


