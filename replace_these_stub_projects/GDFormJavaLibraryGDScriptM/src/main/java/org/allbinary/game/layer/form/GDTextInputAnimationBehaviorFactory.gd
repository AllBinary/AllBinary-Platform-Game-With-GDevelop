# Generated Code Do Not Modify
# package org.allbinary.game.layer.form
class_name GDTextInputAnimationBehaviorFactory
extends GDAnimationBehaviorBaseFactory

const jinterfaces_GDTextInputAnimationBehaviorFactory = " "
const jclassname_GDTextInputAnimationBehaviorFactory = "org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory"
static var instance_GDTextInputAnimationBehaviorFactory = null
static func jget_instance():
    jclinit_GDTextInputAnimationBehaviorFactory()
    return instance_GDTextInputAnimationBehaviorFactory
static func jset_instance(value):
    jclinit_GDTextInputAnimationBehaviorFactory()
    instance_GDTextInputAnimationBehaviorFactory = value
    return value

static var jclinitstate_GDTextInputAnimationBehaviorFactory = false
static func jclinit_GDTextInputAnimationBehaviorFactory():
    if jclinitstate_GDTextInputAnimationBehaviorFactory:
        return
    jclinitstate_GDTextInputAnimationBehaviorFactory = true
    instance_GDTextInputAnimationBehaviorFactory = GDTextInputAnimationBehaviorFactory.new().jinit_GDTextInputAnimationBehaviorFactory_0()

func jfields_GDTextInputAnimationBehaviorFactory():
    return self

func jinit_GDTextInputAnimationBehaviorFactory_0():
    jclinit_GDTextInputAnimationBehaviorFactory()
    super.jinit_GDAnimationBehaviorBaseFactory_0()
    self.jfields_GDTextInputAnimationBehaviorFactory()
    return self

static func getInstance_0():
    jclinit_GDTextInputAnimationBehaviorFactory()
    return GDTextInputAnimationBehaviorFactory.instance_GDTextInputAnimationBehaviorFactory

func create_0():
    return GDTextInputAnimationBehavior.new().jinit_GDTextInputAnimationBehavior_0()

