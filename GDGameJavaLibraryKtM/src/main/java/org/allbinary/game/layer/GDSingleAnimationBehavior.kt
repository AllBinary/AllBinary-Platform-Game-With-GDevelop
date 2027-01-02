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

import org.allbinary.string.CommonStrings
import org.allbinary.game.layout.GDObject
import org.allbinary.animation.IndexedAnimation

open class GDSingleAnimationBehavior : GDAnimationBehaviorBase {
    companion object {
        private val instance: GDSingleAnimationBehavior = GDSingleAnimationBehavior()

        fun getInstance(): GDSingleAnimationBehavior {
            return GDSingleAnimationBehavior.instance
        }

    }

    constructor() : super()

    private var elapsedTime: Long = 0L

    public override fun animate(gdObject: GDObject, initIndexedAnimationInterfaceArray: Array<IndexedAnimation?>, timeDelta: Long) {
        try {
            this.elapsedTime += timeDelta
            if (this.elapsedTime > 200L) {
                this.elapsedTime = this.elapsedTime - 200L
                initIndexedAnimationInterfaceArray[gdObject.animation]!!.nextFrame()
            }
        } catch (e: Exception) {
            val commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e)
        }
    }

}


