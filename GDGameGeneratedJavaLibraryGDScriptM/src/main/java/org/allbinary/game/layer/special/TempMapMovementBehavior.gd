# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
class_name TempMapMovementBehavior
extends TempMovementBehavior

const jinterfaces_TempMapMovementBehavior = " "
const jclassname_TempMapMovementBehavior = "org.allbinary.game.layer.special.TempMapMovementBehavior"
static var instance = null
static func jget_instance():
    jclinit_TempMapMovementBehavior()
    return instance
static func jset_instance(value):
    jclinit_TempMapMovementBehavior()
    instance = value
    return value

static var jclinitstate_TempMapMovementBehavior = false
static func jclinit_TempMapMovementBehavior():
    if jclinitstate_TempMapMovementBehavior:
        return
    jclinitstate_TempMapMovementBehavior = true
    instance = TempMapMovementBehavior.new().jinit_TempMapMovementBehavior_0()

func jfields_TempMapMovementBehavior():
    return self

func jinit_TempMapMovementBehavior_0():
    jclinit_TempMapMovementBehavior()
    super.jinit_TempMovementBehavior_0()
    self.jfields_TempMapMovementBehavior()
    return self

static func getInstance_0():
    jclinit_TempMapMovementBehavior()
    return TempMapMovementBehavior.instance

