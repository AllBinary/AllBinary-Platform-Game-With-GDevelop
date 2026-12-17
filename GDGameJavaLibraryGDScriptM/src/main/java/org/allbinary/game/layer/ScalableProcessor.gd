# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name ScalableProcessor
extends ScalableBaseProcessor

const jinterfaces_ScalableProcessor = " "
const jclassname_ScalableProcessor = "org.allbinary.game.layer.ScalableProcessor"
static var instance_ScalableProcessor = null
static func jget_instance():
    jclinit_ScalableProcessor()
    return instance_ScalableProcessor
static func jset_instance(value):
    jclinit_ScalableProcessor()
    instance_ScalableProcessor = value
    return value

static var jclinitstate_ScalableProcessor = false
static func jclinit_ScalableProcessor():
    if jclinitstate_ScalableProcessor:
        return
    jclinitstate_ScalableProcessor = true
    instance_ScalableProcessor = ScalableProcessor.new().jinit_ScalableProcessor_0()

func jfields_ScalableProcessor():
    return self

func jinit_ScalableProcessor_0():
    jclinit_ScalableProcessor()
    super.jinit_ScalableBaseProcessor_0()
    self.jfields_ScalableProcessor()
    return self

static func getInstance_0():
    jclinit_ScalableProcessor()
    return ScalableProcessor.instance_ScalableProcessor

func process_2(gameLayer, initIndexedAnimationInterface):
    var gdObject = gameLayer.gdObject
    initIndexedAnimationInterface.setScale_2(gdObject.scaleX, gdObject.scaleY)
    if JThrowable.any_pending and JThrowable.pending != null: return

