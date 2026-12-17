# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDThreedBehavior
extends GDTwodBehavior

const jinterfaces_GDThreedBehavior = " "
const jclassname_GDThreedBehavior = "org.allbinary.game.layer.GDThreedBehavior"
var rotationAnimationInterfaceArray_pGDThreedBehavior = null
var rotationRemainderZ_pGDThreedBehavior = 0.0

func jfields_GDThreedBehavior():
    return self

func jinit_GDThreedBehavior_2(animationBehavior, rotationAnimationInterfaceArray):
    super.jinit_GDTwodBehavior_1(animationBehavior)
    self.jfields_GDThreedBehavior()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.rotationAnimationInterfaceArray_pGDThreedBehavior = rotationAnimationInterfaceArray
    return self

func reset_2(gameLayer, gdObject):
    super.reset_2(gameLayer, gdObject)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rotationRemainderZ_pGDThreedBehavior = 0.0

func updateRotation_2(gameLayer, timeDelta):
    super.updateRotation_2(gameLayer, timeDelta)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gdObject = gameLayer.gdObject
    var newPortion = (J.jtofloat(J.jtofloat(gdObject.rotationZP * J.jtofloat(timeDelta)) / 1000.0))
    self.rotationRemainderZ_pGDThreedBehavior = J.jtofloat(self.rotationRemainderZ_pGDThreedBehavior + newPortion)
    var angleAdjustment = J.jshort(J.jd2i(self.rotationRemainderZ_pGDThreedBehavior))
    if (angleAdjustment != 0):
        gdObject.angleP = J.jshort(((((int(gdObject.angleP + angleAdjustment) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        setRotationZ_2(gdObject, angleAdjustment)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.rotationRemainderZ_pGDThreedBehavior = J.jtofloat(self.rotationRemainderZ_pGDThreedBehavior - J.jtofloat(angleAdjustment))
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRotationZ_2(gdObject, angleAdjustment):
    var rotationAnimation = self.rotationAnimationInterfaceArray_pGDThreedBehavior[gdObject.animation]
    if (angleAdjustment > 0):
        var value = angleAdjustment
        while (value > 0):
            rotationAnimation.nextRotationZ_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            value = J.jshort(value - 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        var value = angleAdjustment
        while (value < 0):
            rotationAnimation.previousRotationZ_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            value = J.jshort(value + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

