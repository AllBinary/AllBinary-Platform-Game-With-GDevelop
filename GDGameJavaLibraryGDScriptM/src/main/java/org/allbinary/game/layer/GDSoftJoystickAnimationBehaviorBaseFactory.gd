# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDSoftJoystickAnimationBehaviorBaseFactory
extends GDAnimationBehaviorBaseFactory

const jinterfaces_GDSoftJoystickAnimationBehaviorBaseFactory = " "
const jclassname_GDSoftJoystickAnimationBehaviorBaseFactory = "org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory"
static var instance_GDSoftJoystickAnimationBehaviorBaseFactory = null
static func jget_instance():
    jclinit_GDSoftJoystickAnimationBehaviorBaseFactory()
    return instance_GDSoftJoystickAnimationBehaviorBaseFactory
static func jset_instance(value):
    jclinit_GDSoftJoystickAnimationBehaviorBaseFactory()
    instance_GDSoftJoystickAnimationBehaviorBaseFactory = value
    return value

static var jclinitstate_GDSoftJoystickAnimationBehaviorBaseFactory = false
static func jclinit_GDSoftJoystickAnimationBehaviorBaseFactory():
    if jclinitstate_GDSoftJoystickAnimationBehaviorBaseFactory:
        return
    jclinitstate_GDSoftJoystickAnimationBehaviorBaseFactory = true
    instance_GDSoftJoystickAnimationBehaviorBaseFactory = GDSoftJoystickAnimationBehaviorBaseFactory.new().jinit_GDSoftJoystickAnimationBehaviorBaseFactory_0()

func jfields_GDSoftJoystickAnimationBehaviorBaseFactory():
    return self

func jinit_GDSoftJoystickAnimationBehaviorBaseFactory_0():
    jclinit_GDSoftJoystickAnimationBehaviorBaseFactory()
    super.jinit_GDAnimationBehaviorBaseFactory_0()
    self.jfields_GDSoftJoystickAnimationBehaviorBaseFactory()
    return self

static func getInstance_0():
    jclinit_GDSoftJoystickAnimationBehaviorBaseFactory()
    return GDSoftJoystickAnimationBehaviorBaseFactory.instance_GDSoftJoystickAnimationBehaviorBaseFactory

func create_0():
    return GDSoftJoystickAnimationBehavior.new().jinit_GDSoftJoystickAnimationBehavior_0()

