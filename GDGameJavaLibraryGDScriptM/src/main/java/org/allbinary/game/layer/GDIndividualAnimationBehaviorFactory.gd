# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDIndividualAnimationBehaviorFactory
extends GDAnimationBehaviorBaseFactory

const jinterfaces_GDIndividualAnimationBehaviorFactory = " "
const jclassname_GDIndividualAnimationBehaviorFactory = "org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory"
static var instance_GDIndividualAnimationBehaviorFactory = null
static func jget_instance():
    jclinit_GDIndividualAnimationBehaviorFactory()
    return instance_GDIndividualAnimationBehaviorFactory
static func jset_instance(value):
    jclinit_GDIndividualAnimationBehaviorFactory()
    instance_GDIndividualAnimationBehaviorFactory = value
    return value

static var jclinitstate_GDIndividualAnimationBehaviorFactory = false
static func jclinit_GDIndividualAnimationBehaviorFactory():
    if jclinitstate_GDIndividualAnimationBehaviorFactory:
        return
    jclinitstate_GDIndividualAnimationBehaviorFactory = true
    instance_GDIndividualAnimationBehaviorFactory = GDIndividualAnimationBehaviorFactory.new().jinit_GDIndividualAnimationBehaviorFactory_0()

func jfields_GDIndividualAnimationBehaviorFactory():
    return self

func jinit_GDIndividualAnimationBehaviorFactory_0():
    jclinit_GDIndividualAnimationBehaviorFactory()
    super.jinit_GDAnimationBehaviorBaseFactory_0()
    self.jfields_GDIndividualAnimationBehaviorFactory()
    return self

static func getInstance_0():
    jclinit_GDIndividualAnimationBehaviorFactory()
    return GDIndividualAnimationBehaviorFactory.instance_GDIndividualAnimationBehaviorFactory

func create_0():
    return GDIndividualAnimationBehavior.new().jinit_GDIndividualAnimationBehavior_0()

