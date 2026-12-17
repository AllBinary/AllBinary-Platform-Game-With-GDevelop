# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
class_name TempNoMapMovementBehavior
extends TempMovementBehavior

const jinterfaces_TempNoMapMovementBehavior = " "
const jclassname_TempNoMapMovementBehavior = "org.allbinary.game.layer.special.TempNoMapMovementBehavior"
static var instance = null
static func jget_instance():
    jclinit_TempNoMapMovementBehavior()
    return instance
static func jset_instance(value):
    jclinit_TempNoMapMovementBehavior()
    instance = value
    return value

static var jclinitstate_TempNoMapMovementBehavior = false
static func jclinit_TempNoMapMovementBehavior():
    if jclinitstate_TempNoMapMovementBehavior:
        return
    jclinitstate_TempNoMapMovementBehavior = true
    instance = TempNoMapMovementBehavior.new().jinit_TempNoMapMovementBehavior_0()

func jfields_TempNoMapMovementBehavior():
    return self

func jinit_TempNoMapMovementBehavior_0():
    jclinit_TempNoMapMovementBehavior()
    super.jinit_TempMovementBehavior_0()
    self.jfields_TempNoMapMovementBehavior()
    return self

static func getInstance_0():
    jclinit_TempNoMapMovementBehavior()
    return TempNoMapMovementBehavior.instance

