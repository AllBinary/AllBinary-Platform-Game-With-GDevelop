# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
class_name TempMovementBehaviorFactory
extends JObject

const jinterfaces_TempMovementBehaviorFactory = " "
const jclassname_TempMovementBehaviorFactory = "org.allbinary.game.layer.special.TempMovementBehaviorFactory"
var movementBehavior = null
static var instance = null
static func jget_instance():
    jclinit_TempMovementBehaviorFactory()
    return instance
static func jset_instance(value):
    jclinit_TempMovementBehaviorFactory()
    instance = value
    return value

static var jclinitstate_TempMovementBehaviorFactory = false
static func jclinit_TempMovementBehaviorFactory():
    if jclinitstate_TempMovementBehaviorFactory:
        return
    jclinitstate_TempMovementBehaviorFactory = true
    instance = TempMovementBehaviorFactory.new().jinit_TempMovementBehaviorFactory_0()

func jfields_TempMovementBehaviorFactory():
    self.movementBehavior = TempMovementBehavior.jget_NULL_TEMP_MOVEMENT_BEHAVIOR()
    return self

func jinit_TempMovementBehaviorFactory_0():
    jclinit_TempMovementBehaviorFactory()
    super.jinit_JObject_0()
    self.jfields_TempMovementBehaviorFactory()
    return self

static func getInstance_0():
    jclinit_TempMovementBehaviorFactory()
    return TempMovementBehaviorFactory.instance

