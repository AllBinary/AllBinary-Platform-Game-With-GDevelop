/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.animation.RotationAnimation
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.logic.string.StringMaker

/**  *  * @author User  */
class GDThreedBehavior(param_animationBehavior : GDAnimationBehaviorBase, param_rotationAnimationInterfaceArray : Array[RotationAnimation]) extends GDTwodBehavior(param_animationBehavior) {

    private var rotationAnimationInterfaceArray : Array[RotationAnimation] = scala.compiletime.uninitialized

    private var rotationRemainderZ : Float = scala.compiletime.uninitialized

    //Constructor
    {
        val animationBehavior : GDAnimationBehaviorBase = param_animationBehavior
        val rotationAnimationInterfaceArray : Array[RotationAnimation] = param_rotationAnimationInterfaceArray
        this.rotationAnimationInterfaceArray = rotationAnimationInterfaceArray
    }

    override def reset(gameLayer : GDGameLayer, gdObject : GDObject) : Unit = {
        super.reset(gameLayer, gdObject)
        this.rotationRemainderZ = 0
    }

    override def updateRotation(gameLayer : GDGameLayer, timeDelta : Long) : Unit = {
        super.updateRotation(gameLayer, timeDelta)
        val gdObject : GDObject = gameLayer.gdObject
        //logUtil.put(stringBuilder.append("prior rotationRemainder: ").append(rotationRemainder).toString(), this, "updateRotation");
        val newPortion : Float = ((gdObject.rotationZP * timeDelta) / 1000f)
        //logUtil.put(stringBuilder.append("newPortion : ").append(newPortion).toString(), this, "updateRotation");
        this.rotationRemainderZ = this.rotationRemainderZ + newPortion
        //logUtil.put(stringBuilder.append("rotationRemainder: ").append(rotationRemainder).toString(), this, "updateRotation");
        val angleAdjustment : Short = this.rotationRemainderZ.toShort
        if (angleAdjustment != 0) {
            //logUtil.put(stringBuilder.append("angleAdjustment: ").append(angleAdjustment).toString(), this, "updateRotation");
            gdObject.angleP = (gdObject.angleP + angleAdjustment).toShort
            this.setRotationZ(gdObject, angleAdjustment)
            this.rotationRemainderZ -= angleAdjustment
        } else {
        }
    }

    def setRotationZ(gdObject : GDObject, angleAdjustment : Short) : Unit = {
        val rotationAnimation : RotationAnimation = this.rotationAnimationInterfaceArray(gdObject.animation)
        if (angleAdjustment > 0) {
            var value : Short = angleAdjustment

            {
                while (value > 0) {
                    rotationAnimation.nextRotationZ()
                    value = (value - 1).toShort
                }
            }
        } else {
            var value : Short = angleAdjustment

            {
                while (value < 0) {
                    rotationAnimation.previousRotationZ()
                    value = (value + 1).toShort
                }
            }
        }
    }

}

object GDThreedBehavior {
}


