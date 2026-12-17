# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDRotationBehaviorFactory
extends GDAnimationBehaviorBaseFactory

const jinterfaces_GDRotationBehaviorFactory = " "
const jclassname_GDRotationBehaviorFactory = "org.allbinary.game.layer.GDRotationBehaviorFactory"
static var instance_GDRotationBehaviorFactory = null
static func jget_instance():
    jclinit_GDRotationBehaviorFactory()
    return instance_GDRotationBehaviorFactory
static func jset_instance(value):
    jclinit_GDRotationBehaviorFactory()
    instance_GDRotationBehaviorFactory = value
    return value

static var jclinitstate_GDRotationBehaviorFactory = false
static func jclinit_GDRotationBehaviorFactory():
    if jclinitstate_GDRotationBehaviorFactory:
        return
    jclinitstate_GDRotationBehaviorFactory = true
    instance_GDRotationBehaviorFactory = GDRotationBehaviorFactory.new().jinit_GDRotationBehaviorFactory_0()

func jfields_GDRotationBehaviorFactory():
    return self

func jinit_GDRotationBehaviorFactory_0():
    jclinit_GDRotationBehaviorFactory()
    super.jinit_GDAnimationBehaviorBaseFactory_0()
    self.jfields_GDRotationBehaviorFactory()
    return self

static func getInstance_0():
    jclinit_GDRotationBehaviorFactory()
    return GDRotationBehaviorFactory.instance_GDRotationBehaviorFactory

func create_0():
    return GDRotationBehavior.new().jinit_GDRotationBehavior_0()

