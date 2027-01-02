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

import org.allbinary.animation.Animation
import org.allbinary.animation.AnimationInterfaceFactoryInterface
import org.allbinary.string.CommonStrings
import org.allbinary.game.layout.GDObject
import org.allbinary.animation.IndexedAnimation
import org.allbinary.logic.communication.log.LogUtil
import org.allbinary.logic.string.StringMaker

open class GDAnimationBehaviorBase : java.lang.Object {
    companion object {
        private val instance: GDAnimationBehaviorBase = GDAnimationBehaviorBase()

        fun getInstance(): GDAnimationBehaviorBase {
            return GDAnimationBehaviorBase.instance
        }

    }

    constructor() : super()

    @JvmField val logUtil: LogUtil = LogUtil.getInstance()

    open fun init(gdObject: GDObject, animationInterfaceFactoryInterfaceArray: Array<AnimationInterfaceFactoryInterface?>): Array<IndexedAnimation?> {
        val size: Int = animationInterfaceFactoryInterfaceArray.size
        val initIndexedAnimationInterfaceArray: Array<IndexedAnimation?> = arrayOfNulls<IndexedAnimation>(size)
        var index: Int = 0
        while (index < size) {
            try {
                initIndexedAnimationInterfaceArray[index] = animationInterfaceFactoryInterfaceArray[index]!!.getInstance(gdObject.hashCode()) as IndexedAnimation
            } catch (e: Exception) {
                val commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(StringMaker().append(animationInterfaceFactoryInterfaceArray[index]!!.toString()).append(" index: ").appendint(index).toString(), this, commonStrings.CONSTRUCTOR, e)
                this.logUtil.put(gdObject.toString(), this, commonStrings.CONSTRUCTOR, e)
            }
            index++
        }
        return initIndexedAnimationInterfaceArray
    }

    open fun setAnimationArray(rotationAnimationInterfaceArray: Array<IndexedAnimation?>) {
    }

    open fun hasFocus(): Boolean {
        return false
    }

    open fun setFocus(focused: Boolean) {
    }

    open fun add(gameLayer: GDGameLayer) {
    }

    open fun set(gameLayer: GDGameLayer, gdObject: GDObject) {
    }

    open fun setRotation(gameLayer: GDGameLayer, angleAdjustment: Short) {
    }

    open fun animate(gdObject: GDObject, initIndexedAnimationInterfaceArray: Array<IndexedAnimation?>, timeDelta: Long) {
    }

    open fun toString(gdObject: GDObject, stringBuffer: StringMaker) {
    }

}


