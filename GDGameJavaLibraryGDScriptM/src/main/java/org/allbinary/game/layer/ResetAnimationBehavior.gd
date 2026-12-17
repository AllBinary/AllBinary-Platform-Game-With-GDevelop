# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name ResetAnimationBehavior
extends JObject

const jinterfaces_ResetAnimationBehavior = " "
const jclassname_ResetAnimationBehavior = "org.allbinary.game.layer.ResetAnimationBehavior"
static var instance = null
static func jget_instance():
    jclinit_ResetAnimationBehavior()
    return instance
static func jset_instance(value):
    jclinit_ResetAnimationBehavior()
    instance = value
    return value

static var jclinitstate_ResetAnimationBehavior = false
static func jclinit_ResetAnimationBehavior():
    if jclinitstate_ResetAnimationBehavior:
        return
    jclinitstate_ResetAnimationBehavior = true
    instance = ResetAnimationBehavior.new().jinit_ResetAnimationBehavior_0()

func jfields_ResetAnimationBehavior():
    return self

func jinit_ResetAnimationBehavior_0():
    jclinit_ResetAnimationBehavior()
    super.jinit_JObject_0()
    self.jfields_ResetAnimationBehavior()
    return self

static func getInstance_0():
    jclinit_ResetAnimationBehavior()
    return ResetAnimationBehavior.instance

func resetAnimation_2(indexedAnimationInterfaceArray, animationIndex):
    indexedAnimationInterfaceArray[animationIndex].setFrame_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return

