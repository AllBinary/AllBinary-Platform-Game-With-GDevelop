# Generated Code Do Not Modify
# package org.allbinary.game.layer.form
class_name GDSliderAnimationBehaviorFactory
extends GDAnimationBehaviorBaseFactory

const jinterfaces_GDSliderAnimationBehaviorFactory = " "
const jclassname_GDSliderAnimationBehaviorFactory = "org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory"
static var instance_GDSliderAnimationBehaviorFactory = null
static func jget_instance():
    jclinit_GDSliderAnimationBehaviorFactory()
    return instance_GDSliderAnimationBehaviorFactory
static func jset_instance(value):
    jclinit_GDSliderAnimationBehaviorFactory()
    instance_GDSliderAnimationBehaviorFactory = value
    return value

static var jclinitstate_GDSliderAnimationBehaviorFactory = false
static func jclinit_GDSliderAnimationBehaviorFactory():
    if jclinitstate_GDSliderAnimationBehaviorFactory:
        return
    jclinitstate_GDSliderAnimationBehaviorFactory = true
    instance_GDSliderAnimationBehaviorFactory = GDSliderAnimationBehaviorFactory.new().jinit_GDSliderAnimationBehaviorFactory_0()

func jfields_GDSliderAnimationBehaviorFactory():
    return self

func jinit_GDSliderAnimationBehaviorFactory_0():
    jclinit_GDSliderAnimationBehaviorFactory()
    super.jinit_GDAnimationBehaviorBaseFactory_0()
    self.jfields_GDSliderAnimationBehaviorFactory()
    return self

static func getInstance_0():
    jclinit_GDSliderAnimationBehaviorFactory()
    return GDSliderAnimationBehaviorFactory.instance_GDSliderAnimationBehaviorFactory

func create_0():
    return GDSliderAnimationBehavior.new().jinit_GDSliderAnimationBehavior_0()

