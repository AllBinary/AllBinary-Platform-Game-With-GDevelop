# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDIndividualAnimationBehavior
extends GDAnimationBehaviorBase

const jinterfaces_GDIndividualAnimationBehavior = " "
const jclassname_GDIndividualAnimationBehavior = "org.allbinary.game.layer.GDIndividualAnimationBehavior"
static var instance_GDIndividualAnimationBehavior = null
static func jget_instance():
    jclinit_GDIndividualAnimationBehavior()
    return instance_GDIndividualAnimationBehavior
static func jset_instance(value):
    jclinit_GDIndividualAnimationBehavior()
    instance_GDIndividualAnimationBehavior = value
    return value

static var jclinitstate_GDIndividualAnimationBehavior = false
static func jclinit_GDIndividualAnimationBehavior():
    if jclinitstate_GDIndividualAnimationBehavior:
        return
    jclinitstate_GDIndividualAnimationBehavior = true
    instance_GDIndividualAnimationBehavior = GDIndividualAnimationBehavior.new().jinit_GDIndividualAnimationBehavior_0()

func jfields_GDIndividualAnimationBehavior():
    return self

func jinit_GDIndividualAnimationBehavior_0():
    jclinit_GDIndividualAnimationBehavior()
    super.jinit_GDAnimationBehaviorBase_0()
    self.jfields_GDIndividualAnimationBehavior()
    return self

static func getInstance_0():
    jclinit_GDIndividualAnimationBehavior()
    return GDIndividualAnimationBehavior.instance_GDIndividualAnimationBehavior

func animate_3(gdObject, initIndexedAnimationInterfaceArray, timeDelta):
    while true:
        var indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation]
        var indexedAnimationBehavior = indexedAnimation.getAnimationBehavior_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((indexedAnimationBehavior.loopTotal < 0) or (not indexedAnimation.isLastFrame_0())):
            indexedAnimationBehavior.elapsedTime = (indexedAnimationBehavior.elapsedTime + timeDelta)
            if (indexedAnimationBehavior.elapsedTime > (J.jdiv(indexedAnimationBehavior.frameDelayTime, Math.abs_1(gdObject.timeScale)))):
                indexedAnimationBehavior.elapsedTime = 0
                if (gdObject.timeScale > 0.0):
                    indexedAnimation.nextFrame_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                else:
                    indexedAnimation.previousFrame_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, "animate", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

