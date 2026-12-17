# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDAnimationBehaviorBaseFactory
extends JObject

const jinterfaces_GDAnimationBehaviorBaseFactory = " "
const jclassname_GDAnimationBehaviorBaseFactory = "org.allbinary.game.layer.GDAnimationBehaviorBaseFactory"
static var instance = null
static func jget_instance():
    jclinit_GDAnimationBehaviorBaseFactory()
    return instance
static func jset_instance(value):
    jclinit_GDAnimationBehaviorBaseFactory()
    instance = value
    return value

static var jclinitstate_GDAnimationBehaviorBaseFactory = false
static func jclinit_GDAnimationBehaviorBaseFactory():
    if jclinitstate_GDAnimationBehaviorBaseFactory:
        return
    jclinitstate_GDAnimationBehaviorBaseFactory = true
    instance = GDAnimationBehaviorBaseFactory.new().jinit_GDAnimationBehaviorBaseFactory_0()

func jfields_GDAnimationBehaviorBaseFactory():
    return self

func jinit_GDAnimationBehaviorBaseFactory_0():
    jclinit_GDAnimationBehaviorBaseFactory()
    super.jinit_JObject_0()
    self.jfields_GDAnimationBehaviorBaseFactory()
    return self

static func getInstance_0():
    jclinit_GDAnimationBehaviorBaseFactory()
    return GDAnimationBehaviorBaseFactory.instance

func create_0():
    return GDAnimationBehaviorBase.getInstance_0()

