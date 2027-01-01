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
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var simultaneousCompoundIndexedAnimation = indexedAnimationArray[0]
    var animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray_0()[1]
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN110198 = GDConfig.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (jcN110198.isFingerControls_0()) and not (jexc_pending[0] and JThrowable.pending != null):
        animation.setDx_1((gdObject.width >> (2 & 31)))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        animation.setDy_1((gdObject.height >> (2 & 31)))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN110341 = animation.getDx_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    self.initialX_pGDSoftJoystickAnimationBehavior = jcN110341
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN110377 = animation.getDy_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    self.initialY_pGDSoftJoystickAnimationBehavior = jcN110377
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return indexedAnimationArray
func init_2_GDObject_AnimationInterfaceFactoryInterfaceArr(gdObject, animationInterfaceFactoryInterfaceArray):
    return init_2(gdObject, animationInterfaceFactoryInterfaceArray)

func set_2(gameLayer, gdObject):
    var simultaneousCompoundIndexedAnimation = gameLayer.getIndexedAnimationInterfaceArray_0()[0]
    if jexc_pending[0] and JThrowable.pending != null: return
    var animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray_0()[1]
    if jexc_pending[0] and JThrowable.pending != null: return
    var softJoystickInterface = gdObject
    var point = softJoystickInterface.getPoint_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (J.jsame(point, PointFactory.getInstance_0().ZERO_ZERO)) and not (jexc_pending[0] and JThrowable.pending != null):
        animation.setDx_1(self.initialX_pGDSoftJoystickAnimationBehavior)
        if jexc_pending[0] and JThrowable.pending != null: return
        animation.setDy_1(self.initialY_pGDSoftJoystickAnimationBehavior)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    else:
        var jcN110818 = point.getX_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN110834 = gameLayer.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN110858 = gameLayer.getWidth_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        animation.setDx_1((((int((((int(jcN110818 - jcN110834) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - ((jcN110858 >> (2 & 31)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN110912 = point.getY_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN110928 = gameLayer.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN110952 = gameLayer.getHeight_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        animation.setDy_1((((int((((int(jcN110912 - jcN110928) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - ((jcN110952 >> (2 & 31)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
func set_2_GDGameLayer_GDObject(gameLayer, gdObject):
    return set_2(gameLayer, gdObject)

