/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.IndexedAnimation
import _root_.org.allbinary.animation.NullRotationAnimationFactory
import _root_.org.allbinary.animation.RotationAnimation
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.graphics.GraphicsStrings
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.math.FrameUtil

/**  *  * @author User  */
class GDRotationBehavior extends GDAnimationBehaviorBase {
    import _root_.org.allbinary.game.layer.GDRotationBehavior.*

    val frameUtil : FrameUtil = FrameUtil.getInstance()

    var rotationAnimationInterfaceArrayP : Array[RotationAnimation] = NullRotationAnimationFactory.getFactoryInstance().NULL_ROTATION_ANIMATION_ARRAY

    override def init(gdObject : GDObject, animationInterfaceFactoryInterfaceArray : Array[AnimationInterfaceFactoryInterface]) : Array[IndexedAnimation] = {
        val size : Int = animationInterfaceFactoryInterfaceArray.length
        val initIndexedAnimationInterfaceArray : Array[RotationAnimation] = new Array[RotationAnimation](size)

        {
            var index : Int = 0
            while (index < size) {
                try {
                    initIndexedAnimationInterfaceArray(index) = animationInterfaceFactoryInterfaceArray(index).getInstance(0).asInstanceOf[RotationAnimation]
                } catch {
                    case e : Exception => {
                        //stringMaker.toString()
                        val commonStrings : CommonStrings = CommonStrings.getInstance()
                        this.logUtil.put(new StringMaker().append(animationInterfaceFactoryInterfaceArray(index).toString()).append(" index: ").appendint(index).toString(), this, commonStrings.CONSTRUCTOR, e)
                        this.logUtil.put(gdObject.toString(), this, commonStrings.CONSTRUCTOR, e)
                    }
                }
                index += 1
            }
        }
        this.rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray
        return initIndexedAnimationInterfaceArray.asInstanceOf[Array[IndexedAnimation]]
    }

    override def setAnimationArray(rotationAnimationInterfaceArray : Array[IndexedAnimation]) : Unit = {
        this.rotationAnimationInterfaceArrayP = rotationAnimationInterfaceArray.asInstanceOf[Array[RotationAnimation]]
    }

    def getRotationAnimationInterfaceArray() : Array[RotationAnimation] = {
        return this.rotationAnimationInterfaceArrayP
    }

    override def set(gameLayer : GDGameLayer, gdObject : GDObject) : Unit = {
        val size : Int = this.rotationAnimationInterfaceArrayP.length

        {
            var index : Int = 0
            while (index < size) {
                this.rotationAnimationInterfaceArrayP(index).setFrame(this.frameUtil.getFrameForAngle((0).toShort, 1))
                index += 1
            }
        }
    }

    override def setRotation(gameLayer : GDGameLayer, angleAdjustment : Short) : Unit = {
        val gdObject : GDObject = gameLayer.gdObject
        var rotationAnimation : RotationAnimation = null
        //logUtil.putF(new StringMaker().append(gameLayer.getName()).append(" GDObject name: ").append(gdObject.name).append(" angleAdjustment: ").appendshort(angleAdjustment).toString(), this, "setRotation");
        rotationAnimation = this.rotationAnimationInterfaceArrayP(gdObject.animation)
        if (angleAdjustment > 0) {
            var value : Short = angleAdjustment

            {
                while (value > 0) {
                    rotationAnimation.nextRotation()
                    value = (value - 1).toShort
                }
            }
        } else {
            var value : Short = angleAdjustment

            {
                while (value < 0) {
                    rotationAnimation.previousRotation()
                    value = (value + 1).toShort
                }
            }
        }
    }

    override def toString(gdObject : GDObject, stringBuffer : StringMaker) : Unit = {
        val rotationAnimation : RotationAnimation = this.rotationAnimationInterfaceArrayP(gdObject.animation)
        stringBuffer.append(GraphicsStrings.getInstance().ANGLE).appendint(rotationAnimation.getAngleInfoP().getAngle())
    }

}

object GDRotationBehavior {
    export GDAnimationBehaviorBase.{*}
}


