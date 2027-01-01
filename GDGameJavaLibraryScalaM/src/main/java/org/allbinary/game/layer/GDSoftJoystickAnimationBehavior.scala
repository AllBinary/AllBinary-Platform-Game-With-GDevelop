/*  * AllBinary Open License Version 1  * Copyright (c) 2025 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.animation.Animation
import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.IndexedAnimation
import _root_.org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimation
import _root_.org.allbinary.game.layout.GDConfig
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.graphics.GPoint
import _root_.org.allbinary.graphics.PointFactory
import _root_.org.allbinary.input.motion.gesture.TouchMotionGestureFactory

/**  *  * @author User  */
class GDSoftJoystickAnimationBehavior extends GDAnimationBehaviorBase {
    import _root_.org.allbinary.game.layer.GDSoftJoystickAnimationBehavior.*

    private val touchMotionGestureFactory : TouchMotionGestureFactory = TouchMotionGestureFactory.getInstance()

    private var initialX : Int = scala.compiletime.uninitialized

    private var initialY : Int = scala.compiletime.uninitialized

    override def init(gdObject : GDObject, animationInterfaceFactoryInterfaceArray : Array[AnimationInterfaceFactoryInterface]) : Array[IndexedAnimation] = {
        val indexedAnimationArray : Array[IndexedAnimation] = super.init(gdObject, animationInterfaceFactoryInterfaceArray)
        val simultaneousCompoundIndexedAnimation : SimultaneousCompoundIndexedAnimation = indexedAnimationArray(0).asInstanceOf[SimultaneousCompoundIndexedAnimation]
        val animation : Animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()(1)
        if (GDConfig.getInstance().isFingerControls()) {
            //The thumb is half as wide as the joystick and rests in the middle
            animation.setDx(gdObject.width >> 2)
            animation.setDy(gdObject.height >> 2)
        }
        this.initialX = animation.getDx()
        this.initialY = animation.getDy()
        return indexedAnimationArray
    }

    override def set(gameLayer : GDGameLayer, gdObject : GDObject) : Unit = {
        val simultaneousCompoundIndexedAnimation : SimultaneousCompoundIndexedAnimation = gameLayer.getIndexedAnimationInterfaceArray()(0).asInstanceOf[SimultaneousCompoundIndexedAnimation]
        val animation : Animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()(1)
        val softJoystickInterface : SoftJoystickInterface = gdObject.asInstanceOf[SoftJoystickInterface]
        //logUtil.put("", this, "set");
        val point : GPoint = softJoystickInterface.getPoint()
        if (point eq PointFactory.getInstance().ZERO_ZERO) {
            animation.setDx(this.initialX)
            animation.setDy(this.initialY)
        } else {
            animation.setDx((point.getX() - gameLayer.getXP()) - (gameLayer.getWidth() >> 2))
            animation.setDy((point.getY() - gameLayer.getYP()) - (gameLayer.getHeight() >> 2))
        }
    }

}

object GDSoftJoystickAnimationBehavior {
    export GDAnimationBehaviorBase.{*}
}


