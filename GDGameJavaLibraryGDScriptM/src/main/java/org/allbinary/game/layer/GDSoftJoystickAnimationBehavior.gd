# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDSoftJoystickAnimationBehavior
extends GDAnimationBehaviorBase

const jinterfaces_GDSoftJoystickAnimationBehavior = " "
const jclassname_GDSoftJoystickAnimationBehavior = "org.allbinary.game.layer.GDSoftJoystickAnimationBehavior"
var touchMotionGestureFactory_pGDSoftJoystickAnimationBehavior = null
var initialX_pGDSoftJoystickAnimationBehavior = 0
var initialY_pGDSoftJoystickAnimationBehavior = 0

func jfields_GDSoftJoystickAnimationBehavior():
    self.touchMotionGestureFactory_pGDSoftJoystickAnimationBehavior = TouchMotionGestureFactory.getInstance_0()
    return self

func jinit_GDSoftJoystickAnimationBehavior_0():
    super.jinit_GDAnimationBehaviorBase_0()
    self.jfields_GDSoftJoystickAnimationBehavior()
    return self

func init_2(gdObject, animationInterfaceFactoryInterfaceArray):
    var indexedAnimationArray = super.init_2(gdObject, animationInterfaceFactoryInterfaceArray)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var simultaneousCompoundIndexedAnimation = indexedAnimationArray[0]
    var animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray_0()[1]
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.initialX_pGDSoftJoystickAnimationBehavior = animation.getDx_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.initialY_pGDSoftJoystickAnimationBehavior = animation.getDy_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return indexedAnimationArray

func set_2(gameLayer, gdObject):
    var simultaneousCompoundIndexedAnimation = gameLayer.getIndexedAnimationInterfaceArray_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    var animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray_0()[1]
    if JThrowable.any_pending and JThrowable.pending != null: return
    var softJoystickInterface = gdObject
    var point = softJoystickInterface.getPoint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if J.jsame(point, PointFactory.getInstance_0().ZERO_ZERO):
        animation.setDx_1(self.initialX_pGDSoftJoystickAnimationBehavior)
        if JThrowable.any_pending and JThrowable.pending != null: return
        animation.setDy_1(self.initialY_pGDSoftJoystickAnimationBehavior)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        animation.setDx_1((((int((((int(point.getX_0() - gameLayer.getXP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - ((gameLayer.getWidth_0() >> (2 & 31)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
        animation.setDy_1((((int((((int(point.getY_0() - gameLayer.getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - ((gameLayer.getHeight_0() >> (2 & 31)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

