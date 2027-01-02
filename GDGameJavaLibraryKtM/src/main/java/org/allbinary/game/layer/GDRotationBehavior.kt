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

import org.allbinary.math.AngleInfo
import org.allbinary.animation.Animation
import org.allbinary.animation.AnimationInterfaceFactoryInterface
import org.allbinary.string.CommonStrings
import org.allbinary.math.FrameUtil
import org.allbinary.game.layout.GDObject
import org.allbinary.graphics.GraphicsStrings
import org.allbinary.animation.IndexedAnimation
import org.allbinary.animation.NullRotationAnimationFactory
import org.allbinary.animation.RotationAnimation
import org.allbinary.logic.string.StringMaker

open class GDRotationBehavior : GDAnimationBehaviorBase {
    constructor() : super()

    @JvmField val frameUtil: FrameUtil = FrameUtil.getInstance()

    @JvmField var rotationAnimationInterfaceArrayP: Array<RotationAnimation?> = NullRotationAnimationFactory.getFactoryInstance().NULL_ROTATION_ANIMATION_ARRAY

    public override fun init(gdObject: GDObject, animationInterfaceFactoryInterfaceArray: Array<AnimationInterfaceFactoryInterface?>): Array<IndexedAnimation?> {
        val size: Int = animationInterfaceFactoryInterfaceArray.size
        val initIndexedAnimationInterfaceArray: Array<RotationAnimation?> = arrayOfNulls<RotationAnimation>(size)
        var index: Int = 0
        while (index < size) {
            try {
                initIndexedAnimationInterfaceArray[index] = animationInterfaceFactoryInterfaceArray[index]!!.getInstance(0) as RotationAnimation
            } catch (e: Exception) {
                val commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(StringMaker().append(animationInterfaceFactoryInterfaceArray[index]!!.toString()).append(" index: ").appendint(index).toString(), this, commonStrings.CONSTRUCTOR, e)
                this.logUtil.put(gdObject.toString(), this, commonStrings.CONSTRUCTOR, e)
            }
            index++
        }
        this.rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray
        return initIndexedAnimationInterfaceArray as Array<IndexedAnimation?>
    }

    public override fun setAnimationArray(rotationAnimationInterfaceArray: Array<IndexedAnimation?>) {
        this.rotationAnimationInterfaceArrayP = rotationAnimationInterfaceArray as Array<RotationAnimation?>
    }

    open fun getRotationAnimationInterfaceArray(): Array<RotationAnimation?> {
        return this.rotationAnimationInterfaceArrayP
    }

    public override fun set(gameLayer: GDGameLayer, gdObject: GDObject) {
        val size: Int = this.rotationAnimationInterfaceArrayP.size
        var index: Int = 0
        while (index < size) {
            this.rotationAnimationInterfaceArrayP[index]!!.setFrame(this.frameUtil.getFrameForAngle(0.toShort(), 1))
            index++
        }
    }

    public override fun setRotation(gameLayer: GDGameLayer, angleAdjustment: Short) {
        val gdObject: GDObject = gameLayer.gdObject
        var rotationAnimation: RotationAnimation? = null
        rotationAnimation = this.rotationAnimationInterfaceArrayP[gdObject.animation]
        if (angleAdjustment.toInt() > 0) {
            var value: Short = angleAdjustment
            while (value.toInt() > 0) {
                rotationAnimation!!.nextRotation()
                value--
            }
        } else {
            var value_1: Short = angleAdjustment
            while (value_1.toInt() < 0) {
                rotationAnimation!!.previousRotation()
                value_1++
            }
        }
    }

    public override fun toString(gdObject: GDObject, stringBuffer: StringMaker) {
        val rotationAnimation: RotationAnimation? = this.rotationAnimationInterfaceArrayP[gdObject.animation]
        stringBuffer.append(GraphicsStrings.getInstance().ANGLE).appendint(rotationAnimation!!.getAngleInfoP().getAngle().toInt())
    }

}


