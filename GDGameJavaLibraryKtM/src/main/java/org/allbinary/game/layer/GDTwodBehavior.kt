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

import org.allbinary.game.layout.GDObject
import org.allbinary.animation.RotationAnimation

open class GDTwodBehavior : java.lang.Object {
    private var animationBehavior: GDAnimationBehaviorBase? = null

    private var rotationRemainder: Float = 0.0f

    constructor(animationBehavior: GDAnimationBehaviorBase) : super() {
        this.animationBehavior = animationBehavior
    }

    open fun process(gdObject: GDObject, rotationAnimation: RotationAnimation) {
    }

    open fun reset(gameLayer: GDGameLayer, gdObject: GDObject) {
        this.rotationRemainder = 0.0f
        this.animationBehavior!!.set(gameLayer, gdObject)
    }

    open fun updateRotation(gameLayer: GDGameLayer, timeDelta: Long) {
        val gdObject: GDObject = gameLayer.gdObject
        val newPortion: Float = gdObject.rotationP * timeDelta.toFloat() / 1000.0f
        this.rotationRemainder = this.rotationRemainder + newPortion
        val angleAdjustment: Short = this.rotationRemainder.toInt().toShort()
        if (angleAdjustment.toInt() != 0) {
            var adjustedAngle2: Int = gdObject.angleP.toInt() + angleAdjustment.toInt()
            while (adjustedAngle2 > 359) {
                adjustedAngle2 -= 360
            }
            while (adjustedAngle2 < 0) {
                adjustedAngle2 += 360
            }
            gdObject.setAngle(adjustedAngle2.toShort())
            gdObject.angleP = adjustedAngle2.toShort()
            this.getAnimationBehavior().setRotation(gameLayer, angleAdjustment)
            this.rotationRemainder -= angleAdjustment.toFloat()
        } else {
        }
    }

    open fun getAnimationBehavior(): GDAnimationBehaviorBase {
        return this.animationBehavior!!
    }

}


