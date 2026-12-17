# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDTwodBehavior
extends JObject

const jinterfaces_GDTwodBehavior = " "
const jclassname_GDTwodBehavior = "org.allbinary.game.layer.GDTwodBehavior"
var animationBehavior_pGDTwodBehavior = null
var rotationRemainder_pGDTwodBehavior = 0.0

func jfields_GDTwodBehavior():
    return self

func jinit_GDTwodBehavior_1(animationBehavior):
    super.jinit_JObject_0()
    self.jfields_GDTwodBehavior()
    self.animationBehavior_pGDTwodBehavior = animationBehavior
    return self

func process_2(gdObject, rotationAnimation):
    pass

func reset_2(gameLayer, gdObject):
    self.rotationRemainder_pGDTwodBehavior = 0.0
    self.animationBehavior_pGDTwodBehavior.set_2(gameLayer, gdObject)
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateRotation_2(gameLayer, timeDelta):
    var gdObject = gameLayer.gdObject
    var newPortion = (J.jtofloat(J.jtofloat(gdObject.rotationP * J.jtofloat(timeDelta)) / 1000.0))
    self.rotationRemainder_pGDTwodBehavior = J.jtofloat(self.rotationRemainder_pGDTwodBehavior + newPortion)
    var angleAdjustment = J.jshort(J.jd2i(self.rotationRemainder_pGDTwodBehavior))
    if (angleAdjustment != 0):
        var adjustedAngle2 = (((int(gdObject.angleP + angleAdjustment) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (adjustedAngle2 > 359):
            adjustedAngle2 = (((int(adjustedAngle2 - 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (adjustedAngle2 < 0):
            adjustedAngle2 = (((int(adjustedAngle2 + 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        gdObject.setAngle_1(J.jshort(adjustedAngle2))
        if JThrowable.any_pending and JThrowable.pending != null: return
        gdObject.angleP = J.jshort(adjustedAngle2)
        getAnimationBehavior_0().setRotation_2(gameLayer, angleAdjustment)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.rotationRemainder_pGDTwodBehavior = J.jtofloat(self.rotationRemainder_pGDTwodBehavior - J.jtofloat(angleAdjustment))
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return

func getAnimationBehavior_0():
    return self.animationBehavior_pGDTwodBehavior

