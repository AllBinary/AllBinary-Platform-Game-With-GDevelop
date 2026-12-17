# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name ScalableBaseProcessor
extends JObject

const jinterfaces_ScalableBaseProcessor = " "
const jclassname_ScalableBaseProcessor = "org.allbinary.game.layer.ScalableBaseProcessor"
static var instance = null
static func jget_instance():
    jclinit_ScalableBaseProcessor()
    return instance
static func jset_instance(value):
    jclinit_ScalableBaseProcessor()
    instance = value
    return value

static var jclinitstate_ScalableBaseProcessor = false
static func jclinit_ScalableBaseProcessor():
    if jclinitstate_ScalableBaseProcessor:
        return
    jclinitstate_ScalableBaseProcessor = true
    instance = ScalableBaseProcessor.new().jinit_ScalableBaseProcessor_0()

func jfields_ScalableBaseProcessor():
    return self

func jinit_ScalableBaseProcessor_0():
    jclinit_ScalableBaseProcessor()
    super.jinit_JObject_0()
    self.jfields_ScalableBaseProcessor()
    return self

static func getInstance_0():
    jclinit_ScalableBaseProcessor()
    return ScalableBaseProcessor.instance

func process_2(gameLayer, initIndexedAnimationInterface):
    pass

