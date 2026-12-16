/*  * AllBinary Open License Version 1  * Copyright (c) 2025 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.animation.IndexedAnimation
import _root_.org.allbinary.math.FrameUtil

/**  *  * @author User  */
class ResetRotationAnimationBehavior extends ResetAnimationBehavior {
    import _root_.org.allbinary.game.layer.ResetRotationAnimationBehavior.{*}

    private val frameUtil : FrameUtil = FrameUtil.getInstance()

    override def resetAnimation(indexedAnimationInterfaceArray : Array[IndexedAnimation], animationIndex : Int) : Unit = {
        //indexedAnimationInterfaceArray[animationIndex].setFrame(this.frameUtil.getFrameForAngle((short) 90, 1));
        indexedAnimationInterfaceArray(animationIndex).setFrame(this.frameUtil.getFrameForAngle((0).toShort, 1))
    }

}

object ResetRotationAnimationBehavior {
    export ResetAnimationBehavior.{instance as _, getInstance as _, *}
    private val instance : ResetRotationAnimationBehavior = new ResetRotationAnimationBehavior()

    /**      * @return the instance      */
    def getInstance() : ResetRotationAnimationBehavior = {
        return ResetRotationAnimationBehavior.instance
    }

}


