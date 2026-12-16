/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.animation.RotationAnimation
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.string.StringMaker

/**  *  * @author User  */
class GDTwodBehavior(param_animationBehavior : GDAnimationBehaviorBase) {

    //protected final LogUtil logUtil = LogUtil.getInstance();
    private var animationBehavior : GDAnimationBehaviorBase = scala.compiletime.uninitialized

    private var rotationRemainder : Float = scala.compiletime.uninitialized

    //Constructor
    {
        val animationBehavior : GDAnimationBehaviorBase = param_animationBehavior
        this.animationBehavior = animationBehavior
    }

    def process(gdObject : GDObject, rotationAnimation : RotationAnimation) : Unit = {
    }

    def reset(gameLayer : GDGameLayer, gdObject : GDObject) : Unit = {
        this.rotationRemainder = 0
        this.animationBehavior.set(gameLayer, gdObject)
    }

    //private final String UPDATE_ROTATION = "updateRotation";
    def updateRotation(gameLayer : GDGameLayer, timeDelta : Long) : Unit = {
        val gdObject : GDObject = gameLayer.gdObject
        //        logUtil.putF(stringBuilder.append("prior rotationRemainder: ").appendfloat(rotationRemainder).toString(), this, UPDATE_ROTATION);
        val newPortion : Float = ((gdObject.rotationP * timeDelta) / 1000f)
        //        logUtil.putF(stringBuilder.append("newPortion : ").appendfloat(newPortion).toString(), this, UPDATE_ROTATION);
        this.rotationRemainder = this.rotationRemainder + newPortion
        //        logUtil.putF(stringBuilder.append("rotationRemainder: ").appendfloat(rotationRemainder).toString(), this, UPDATE_ROTATION);
        val angleAdjustment : Short = this.rotationRemainder.toShort
        if (angleAdjustment != 0) {
            //            logUtil.putF(stringBuilder.append("angleAdjustment: ").appendint(angleAdjustment).toString(), this, UPDATE_ROTATION);
            var adjustedAngle2 : Int = gdObject.angleP + angleAdjustment

            {
                while (adjustedAngle2 > 359) {
                    adjustedAngle2 -= 360
                }
            }

            {
                while (adjustedAngle2 < 0) {
                    adjustedAngle2 += 360
                }
            }
            //            logUtil.putF(stringBuilder.append("adjustedAngle2: ").appendint(adjustedAngle2).toString(), this, UPDATE_ROTATION);
            gdObject.setAngle(adjustedAngle2.toShort)
            gdObject.angleP = adjustedAngle2.toShort
            //gdObject.angle += angleAdjustment;
            this.getAnimationBehavior().setRotation(gameLayer, angleAdjustment)
            this.rotationRemainder -= angleAdjustment
        } else {
        }
    }

    /**      * @return the animationBehavior      */
    def getAnimationBehavior() : GDAnimationBehaviorBase = {
        return this.animationBehavior
    }

}

object GDTwodBehavior {
}


