# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name ResetRotationAnimationBehavior
extends ResetAnimationBehavior

const jinterfaces_ResetRotationAnimationBehavior = " "
const jclassname_ResetRotationAnimationBehavior = "org.allbinary.game.layer.ResetRotationAnimationBehavior"
var frameUtil_pResetRotationAnimationBehavior = null
static var instance_ResetRotationAnimationBehavior = null
static func jget_instance():
    jclinit_ResetRotationAnimationBehavior()
    return instance_ResetRotationAnimationBehavior
static func jset_instance(value):
    jclinit_ResetRotationAnimationBehavior()
    instance_ResetRotationAnimationBehavior = value
    return value

static var jclinitstate_ResetRotationAnimationBehavior = false
static func jclinit_ResetRotationAnimationBehavior():
    if jclinitstate_ResetRotationAnimationBehavior:
        return
    jclinitstate_ResetRotationAnimationBehavior = true
    instance_ResetRotationAnimationBehavior = ResetRotationAnimationBehavior.new().jinit_ResetRotationAnimationBehavior_0()

func jfields_ResetRotationAnimationBehavior():
    self.frameUtil_pResetRotationAnimationBehavior = FrameUtil.getInstance_0()
    return self

func jinit_ResetRotationAnimationBehavior_0():
    jclinit_ResetRotationAnimationBehavior()
    super.jinit_ResetAnimationBehavior_0()
    self.jfields_ResetRotationAnimationBehavior()
    return self

static func getInstance_0():
    jclinit_ResetRotationAnimationBehavior()
    return ResetRotationAnimationBehavior.instance_ResetRotationAnimationBehavior

func resetAnimation_2(indexedAnimationInterfaceArray, animationIndex):
    indexedAnimationInterfaceArray[animationIndex].setFrame_1(self.frameUtil_pResetRotationAnimationBehavior.getFrameForAngle_2(J.jshort(0), 1))
    if JThrowable.any_pending and JThrowable.pending != null: return

