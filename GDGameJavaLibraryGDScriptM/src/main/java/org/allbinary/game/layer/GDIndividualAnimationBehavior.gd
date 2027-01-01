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

static func hasAnimationEnded_1(current):
    jclinit_GDIndividualAnimationBehavior()
    var jcN78644 = current.isLastFrame_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((not jcN78644) or (not (J.jinstanceof(current.getAnimationBehavior_0(), "IndexedAnimationBehavior"))))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var behavior = current.getAnimationBehavior_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((behavior.loopTotal >= 0) and (behavior.elapsedTime >= behavior.frameDelayTime))

func animate_3(gdObject, initIndexedAnimationInterfaceArray, timeDelta):
    while true:
        if ((timeDelta <= 0) or (gdObject.timeScale == 0.0)):
            return
        var indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation]
        var expected = gdObject.animationFrameCount_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        if (((expected > 0) and (expected != indexedAnimation.getSize_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
            return
        elif jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        var timing = indexedAnimation.getAnimationBehavior_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var forward = (gdObject.timeScale > 0.0)
        var looping = (timing.loopTotal < 0)
        var delay = timing.frameDelayTime
        var scaledDelta = Math.round_1((float(timeDelta) * Math.abs_1(float(gdObject.timeScale))))
        if jexc_pending[0] and JThrowable.pending != null: break
        var elapsed = (Math.min_2(timing.elapsedTime, (Long.MAX_VALUE - scaledDelta)) + scaledDelta)
        if jexc_pending[0] and JThrowable.pending != null: break
        var steps = (J.jldiv(elapsed, delay) if (delay > 0) else 1)
        if jexc_pending[0] and JThrowable.pending != null: break
        timing.elapsedTime = (J.jlrem(elapsed, delay) if (delay > 0) else 0)
        if jexc_pending[0] and JThrowable.pending != null: break
        var size = indexedAnimation.getSize_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        if (looping and (size > 0)):
            steps = J.jlrem(steps, size)
            if jexc_pending[0] and JThrowable.pending != null: break
        else:
            steps = Math.min_2(steps, Math.max_2(1, size))
            if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        while ((steps > 0)):
            if ((((not looping) and forward) and indexedAnimation.isLastFrame_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                timing.elapsedTime = delay
                break
            elif jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            if forward:
                indexedAnimation.nextFrame_0()
                if jexc_pending[0] and JThrowable.pending != null: break
            else:
                indexedAnimation.previousFrame_0()
                if jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            steps = steps - 1
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, "animate", e)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
func animate_3_GDObject_IndexedAnimationArr_long(gdObject, initIndexedAnimationInterfaceArray, timeDelta):
    return animate_3(gdObject, initIndexedAnimationInterfaceArray, timeDelta)

