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

open class GDThreedBehavior : GDTwodBehavior {
    private var rotationAnimationInterfaceArray: Array<RotationAnimation?>? = null

    private var rotationRemainderZ: Float = 0.0f

    constructor(animationBehavior: GDAnimationBehaviorBase, rotationAnimationInterfaceArray: Array<RotationAnimation?>) : super(animationBehavior) {
        this.rotationAnimationInterfaceArray = rotationAnimationInterfaceArray
    }

    public override fun reset(gameLayer: GDGameLayer, gdObject: GDObject) {
        super.reset(gameLayer, gdObject)
        this.rotationRemainderZ = 0.0f
    }

    public override fun updateRotation(gameLayer: GDGameLayer, timeDelta: Long) {
        super.updateRotation(gameLayer, timeDelta)
        val gdObject: GDObject = gameLayer.gdObject
        val newPortion: Float = gdObject.rotationZP * timeDelta.toFloat() / 1000.0f
        this.rotationRemainderZ = this.rotationRemainderZ + newPortion
        val angleAdjustment: Short = this.rotationRemainderZ.toInt().toShort()
        if (angleAdjustment.toInt() != 0) {
            gdObject.angleP = (gdObject.angleP.toInt() + angleAdjustment.toInt()).toShort()
            this.setRotationZ(gdObject, angleAdjustment)
            this.rotationRemainderZ -= angleAdjustment.toFloat()
        } else {
        }
    }

    open fun setRotationZ(gdObject: GDObject, angleAdjustment: Short) {
        val rotationAnimation: RotationAnimation? = this.rotationAnimationInterfaceArray!![gdObject.animation]
        if (angleAdjustment.toInt() > 0) {
            var value: Short = angleAdjustment
            while (value.toInt() > 0) {
                rotationAnimation!!.nextRotationZ()
                value--
            }
        } else {
            var value_1: Short = angleAdjustment
            while (value_1.toInt() < 0) {
                rotationAnimation!!.previousRotationZ()
                value_1++
            }
        }
    }

}


