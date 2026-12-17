# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name GDInitialVariables
extends JObject

const jinterfaces_GDInitialVariables = " "
const jclassname_GDInitialVariables = "org.allbinary.game.layout.GDInitialVariables"
static var instance = null
static func jget_instance():
    jclinit_GDInitialVariables()
    return instance
static func jset_instance(value):
    jclinit_GDInitialVariables()
    instance = value
    return value

static var jclinitstate_GDInitialVariables = false
static func jclinit_GDInitialVariables():
    if jclinitstate_GDInitialVariables:
        return
    jclinitstate_GDInitialVariables = true
    instance = GDInitialVariables.new().jinit_GDInitialVariables_0()

func jfields_GDInitialVariables():
    return self

func jinit_GDInitialVariables_0():
    jclinit_GDInitialVariables()
    super.jinit_JObject_0()
    self.jfields_GDInitialVariables()
    return self

static func getInstance_0():
    jclinit_GDInitialVariables()
    return GDInitialVariables.instance

func reset_0():
    pass

