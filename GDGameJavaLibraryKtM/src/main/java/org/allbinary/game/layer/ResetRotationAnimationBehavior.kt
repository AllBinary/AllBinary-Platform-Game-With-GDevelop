/*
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

/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import org.allbinary.math.FrameUtil
import org.allbinary.animation.IndexedAnimation

open class ResetRotationAnimationBehavior : ResetAnimationBehavior {
    companion object {
        private val instance: ResetRotationAnimationBehavior = ResetRotationAnimationBehavior()

        fun getInstance(): ResetRotationAnimationBehavior {
            return ResetRotationAnimationBehavior.instance
        }

    }

    constructor() : super()

    private val frameUtil: FrameUtil? = FrameUtil.getInstance()

    public override fun resetAnimation(indexedAnimationInterfaceArray: Array<IndexedAnimation?>, animationIndex: Int) {
        indexedAnimationInterfaceArray[animationIndex]!!.setFrame(this.frameUtil!!.getFrameForAngle(0.toShort(), 1))
    }

}


