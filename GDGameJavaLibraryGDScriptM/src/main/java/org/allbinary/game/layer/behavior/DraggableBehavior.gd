# Generated Code Do Not Modify
# package org.allbinary.game.layer.behavior
class_name DraggableBehavior
extends GDBehavior

const jinterfaces_DraggableBehavior = " "
const jclassname_DraggableBehavior = "org.allbinary.game.layer.behavior.DraggableBehavior"
static var instance = null
static func jget_instance():
    jclinit_DraggableBehavior()
    return instance
static func jset_instance(value):
    jclinit_DraggableBehavior()
    instance = value
    return value

static var jclinitstate_DraggableBehavior = false
static func jclinit_DraggableBehavior():
    if jclinitstate_DraggableBehavior:
        return
    jclinitstate_DraggableBehavior = true
    instance = DraggableBehavior.new().jinit_DraggableBehavior_0()

func jfields_DraggableBehavior():
    return self

static func getInstance_0():
    jclinit_DraggableBehavior()
    return DraggableBehavior.instance

func jinit_DraggableBehavior_0():
    jclinit_DraggableBehavior()
    super.jinit_GDBehavior_0()
    self.jfields_DraggableBehavior()
    pass
    return self

func process_3(gameLayerList, index, graphics):
    return false

