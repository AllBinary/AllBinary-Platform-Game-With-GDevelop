# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDRotationBehavior
extends GDAnimationBehaviorBase

const jinterfaces_GDRotationBehavior = " "
const jclassname_GDRotationBehavior = "org.allbinary.game.layer.GDRotationBehavior"
var frameUtil = null
var rotationAnimationInterfaceArrayP = null

func jfields_GDRotationBehavior():
    self.frameUtil = FrameUtil.getInstance_0()
    self.rotationAnimationInterfaceArrayP = NullRotationAnimationFactory.getFactoryInstance_0().NULL_ROTATION_ANIMATION_ARRAY
    return self

func jinit_GDRotationBehavior_0():
    super.jinit_GDAnimationBehaviorBase_0()
    self.jfields_GDRotationBehavior()
    return self

func init_2(gdObject, animationInterfaceFactoryInterfaceArray):
    var size = J.jlen(animationInterfaceFactoryInterfaceArray)
    var initIndexedAnimationInterfaceArray = J.jnewarray(size, null)
    if true:
        var index = 0
        while (index < size):
            while true:
                initIndexedAnimationInterfaceArray[index] = animationInterfaceFactoryInterfaceArray[index].getInstance_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: break
                break
            if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
                var e = JThrowable.take()
                var commonStrings = CommonStrings.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                self.logUtil.put_4(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(J.d_toString_0(animationInterfaceFactoryInterfaceArray[index])).append_1(" index: ").appendint_1(index)), self, commonStrings.CONSTRUCTOR, e)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                self.logUtil.put_4(J.d_toString_0(gdObject), self, commonStrings.CONSTRUCTOR, e)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray
    return initIndexedAnimationInterfaceArray

func setAnimationArray_1(rotationAnimationInterfaceArray):
    self.rotationAnimationInterfaceArrayP = rotationAnimationInterfaceArray

func getRotationAnimationInterfaceArray_0():
    return self.rotationAnimationInterfaceArrayP

func set_2(gameLayer, gdObject):
    var size = J.jlen(self.rotationAnimationInterfaceArrayP)
    if true:
        var index = 0
        while (index < size):
            self.rotationAnimationInterfaceArrayP[index].setFrame_1(self.frameUtil.getFrameForAngle_2(J.jshort(0), 1))
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRotation_2(gameLayer, angleAdjustment):
    var gdObject = gameLayer.gdObject
    var rotationAnimation = null
    rotationAnimation = self.rotationAnimationInterfaceArrayP[gdObject.animation]
    if (angleAdjustment > 0):
        var value = angleAdjustment
        while (value > 0):
            rotationAnimation.nextRotation_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            value = J.jshort(value - 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        var value = angleAdjustment
        while (value < 0):
            rotationAnimation.previousRotation_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            value = J.jshort(value + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func toString_2(gdObject, stringBuffer):
    var rotationAnimation = self.rotationAnimationInterfaceArrayP[gdObject.animation]
    stringBuffer.append_1(GraphicsStrings.getInstance_0().ANGLE).appendint_1(rotationAnimation.getAngleInfoP_0().getAngle_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

