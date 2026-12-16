/*  * AllBinary Open License Version 1  * Copyright (c) 2025 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.animation.IndexedAnimation
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.math.FrameUtil
import _root_.org.allbinary.string.CommonStrings

/**  *  * @author User  */
class ResetAnimationBehavior {
    import _root_.org.allbinary.game.layer.ResetAnimationBehavior.{*}

    //private final FrameUtil frameUtil = FrameUtil.getInstance();
    def resetAnimation(indexedAnimationInterfaceArray : Array[IndexedAnimation], animationIndex : Int) : Unit = {
        //logUtil.putF(commonStrings.CONSTRUCTOR, this, commonStrings.CONSTRUCTOR);
        indexedAnimationInterfaceArray(animationIndex).setFrame(0)
    }

}

object ResetAnimationBehavior {
    private val instance : ResetAnimationBehavior = new ResetAnimationBehavior()

    /**      * @return the instance      */
    def getInstance() : ResetAnimationBehavior = {
        return ResetAnimationBehavior.instance
    }

}


