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

import org.allbinary.animation.Animation
import org.allbinary.animation.AnimationInterfaceFactoryInterface
import org.allbinary.game.layout.GDConfig
import org.allbinary.game.layout.GDObject
import org.allbinary.graphics.GPoint
import org.allbinary.animation.IndexedAnimation
import org.allbinary.graphics.PointFactory
import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimation
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory

open class GDSoftJoystickAnimationBehavior : GDAnimationBehaviorBase {
    constructor() : super()

    private val touchMotionGestureFactory: TouchMotionGestureFactory? = TouchMotionGestureFactory.getInstance()

    private var initialX: Int = 0

    private var initialY: Int = 0

    public override fun init(gdObject: GDObject, animationInterfaceFactoryInterfaceArray: Array<AnimationInterfaceFactoryInterface?>): Array<IndexedAnimation?> {
        val indexedAnimationArray: Array<IndexedAnimation?> = super.init(gdObject, animationInterfaceFactoryInterfaceArray)
        val simultaneousCompoundIndexedAnimation: SimultaneousCompoundIndexedAnimation? = indexedAnimationArray[0] as SimultaneousCompoundIndexedAnimation?
        val animation: Animation? = simultaneousCompoundIndexedAnimation!!.getAnimationInterfaceArray()[1]
        if (GDConfig.getInstance().isFingerControls()) {
            animation!!.setDx(gdObject.width shr 2)
            animation!!.setDy(gdObject.height shr 2)
        }
        this.initialX = animation!!.getDx()
        this.initialY = animation!!.getDy()
        return indexedAnimationArray
    }

    public override fun set(gameLayer: GDGameLayer, gdObject: GDObject) {
        val simultaneousCompoundIndexedAnimation: SimultaneousCompoundIndexedAnimation? = gameLayer.getIndexedAnimationInterfaceArray()[0] as SimultaneousCompoundIndexedAnimation?
        val animation: Animation? = simultaneousCompoundIndexedAnimation!!.getAnimationInterfaceArray()[1]
        val softJoystickInterface: SoftJoystickInterface = gdObject as SoftJoystickInterface
        val point: GPoint = softJoystickInterface.getPoint()
        if (point === PointFactory.getInstance().ZERO_ZERO) {
            animation!!.setDx(this.initialX)
            animation!!.setDy(this.initialY)
        } else {
            animation!!.setDx(point.getX() - gameLayer.getXP() - (gameLayer.getWidth() shr 2))
            animation!!.setDy(point.getY() - gameLayer.getYP() - (gameLayer.getHeight() shr 2))
        }
    }

}


