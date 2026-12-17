# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDSingleAnimationBehavior
extends GDAnimationBehaviorBase

const jinterfaces_GDSingleAnimationBehavior = " "
const jclassname_GDSingleAnimationBehavior = "org.allbinary.game.layer.GDSingleAnimationBehavior"
var elapsedTime_pGDSingleAnimationBehavior = 0
static var instance_GDSingleAnimationBehavior = null
static func jget_instance():
    jclinit_GDSingleAnimationBehavior()
    return instance_GDSingleAnimationBehavior
static func jset_instance(value):
    jclinit_GDSingleAnimationBehavior()
    instance_GDSingleAnimationBehavior = value
    return value

static var jclinitstate_GDSingleAnimationBehavior = false
static func jclinit_GDSingleAnimationBehavior():
    if jclinitstate_GDSingleAnimationBehavior:
        return
    jclinitstate_GDSingleAnimationBehavior = true
    instance_GDSingleAnimationBehavior = GDSingleAnimationBehavior.new().jinit_GDSingleAnimationBehavior_0()

func jfields_GDSingleAnimationBehavior():
    return self

func jinit_GDSingleAnimationBehavior_0():
    jclinit_GDSingleAnimationBehavior()
    super.jinit_GDAnimationBehaviorBase_0()
    self.jfields_GDSingleAnimationBehavior()
    return self

static func getInstance_0():
    jclinit_GDSingleAnimationBehavior()
    return GDSingleAnimationBehavior.instance_GDSingleAnimationBehavior

func animate_3(gdObject, initIndexedAnimationInterfaceArray, timeDelta):
    while true:
        self.elapsedTime_pGDSingleAnimationBehavior = (self.elapsedTime_pGDSingleAnimationBehavior + timeDelta)
        if (self.elapsedTime_pGDSingleAnimationBehavior > 200):
            self.elapsedTime_pGDSingleAnimationBehavior = (self.elapsedTime_pGDSingleAnimationBehavior - 200)
            initIndexedAnimationInterfaceArray[gdObject.animation].nextFrame_0()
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

