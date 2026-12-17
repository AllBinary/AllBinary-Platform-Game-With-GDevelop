# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDSingleAnimationBehaviorFactory
extends GDAnimationBehaviorBaseFactory

const jinterfaces_GDSingleAnimationBehaviorFactory = " "
const jclassname_GDSingleAnimationBehaviorFactory = "org.allbinary.game.layer.GDSingleAnimationBehaviorFactory"
static var instance_GDSingleAnimationBehaviorFactory = null
static func jget_instance():
    jclinit_GDSingleAnimationBehaviorFactory()
    return instance_GDSingleAnimationBehaviorFactory
static func jset_instance(value):
    jclinit_GDSingleAnimationBehaviorFactory()
    instance_GDSingleAnimationBehaviorFactory = value
    return value

static var jclinitstate_GDSingleAnimationBehaviorFactory = false
static func jclinit_GDSingleAnimationBehaviorFactory():
    if jclinitstate_GDSingleAnimationBehaviorFactory:
        return
    jclinitstate_GDSingleAnimationBehaviorFactory = true
    instance_GDSingleAnimationBehaviorFactory = GDSingleAnimationBehaviorFactory.new().jinit_GDSingleAnimationBehaviorFactory_0()

func jfields_GDSingleAnimationBehaviorFactory():
    return self

func jinit_GDSingleAnimationBehaviorFactory_0():
    jclinit_GDSingleAnimationBehaviorFactory()
    super.jinit_GDAnimationBehaviorBaseFactory_0()
    self.jfields_GDSingleAnimationBehaviorFactory()
    return self

static func getInstance_0():
    jclinit_GDSingleAnimationBehaviorFactory()
    return GDSingleAnimationBehaviorFactory.instance_GDSingleAnimationBehaviorFactory

func create_0():
    return GDSingleAnimationBehavior.new().jinit_GDSingleAnimationBehavior_0()

