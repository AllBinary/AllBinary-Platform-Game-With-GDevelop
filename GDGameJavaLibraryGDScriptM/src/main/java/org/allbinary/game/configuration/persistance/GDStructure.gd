# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance
class_name GDStructure
extends JObject

const jinterfaces_GDStructure = " "
const jclassname_GDStructure = "org.allbinary.game.configuration.persistance.GDStructure"
var Size = J.jint(-1)
static var instance = null
static func jget_instance():
    jclinit_GDStructure()
    return instance
static func jset_instance(value):
    jclinit_GDStructure()
    instance = value
    return value

static var jclinitstate_GDStructure = false
static func jclinit_GDStructure():
    if jclinitstate_GDStructure:
        return
    jclinitstate_GDStructure = true
    instance = GDStructure.new().jinit_GDStructure_0()

func jfields_GDStructure():
    return self

func jinit_GDStructure_0():
    jclinit_GDStructure()
    super.jinit_JObject_0()
    self.jfields_GDStructure()
    return self

static func getInstance_0():
    jclinit_GDStructure()
    return GDStructure.instance

func getJSONType_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return 0

func toJSONAsString_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

