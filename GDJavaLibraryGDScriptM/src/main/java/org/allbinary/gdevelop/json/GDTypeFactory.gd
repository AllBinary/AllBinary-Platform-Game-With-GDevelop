# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
class_name GDTypeFactory
extends JObject

const jinterfaces_GDTypeFactory = " "
const jclassname_GDTypeFactory = "org.allbinary.gdevelop.json.GDTypeFactory"
var STRING = "String"
var NUMBER = "Number"
var BOOLEAN = "Boolean"
var STRUCTURE = "Structure"
var ARRAY = "Array"
static var instance = null
static func jget_instance():
    jclinit_GDTypeFactory()
    return instance
static func jset_instance(value):
    jclinit_GDTypeFactory()
    instance = value
    return value

static var jclinitstate_GDTypeFactory = false
static func jclinit_GDTypeFactory():
    if jclinitstate_GDTypeFactory:
        return
    jclinitstate_GDTypeFactory = true
    instance = GDTypeFactory.new().jinit_GDTypeFactory_0()

func jfields_GDTypeFactory():
    return self

func jinit_GDTypeFactory_0():
    jclinit_GDTypeFactory()
    super.jinit_JObject_0()
    self.jfields_GDTypeFactory()
    return self

static func getInstance_0():
    jclinit_GDTypeFactory()
    return GDTypeFactory.instance

func get_1(type):
    if (J.s_compareTo_1(self.STRING, type) == 0):
        return self.STRING
    elif (J.s_compareTo_1(self.NUMBER, type) == 0):
        return self.NUMBER
    elif (J.s_compareTo_1(self.BOOLEAN, type) == 0):
        return self.BOOLEAN
    elif (J.s_compareTo_1(self.STRUCTURE, type) == 0):
        return self.STRUCTURE
    elif (J.s_compareTo_1(self.ARRAY, type) == 0):
        return self.ARRAY
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return StringUtil.getInstance_0().NULL_STRING

func isPrimitive_1(type):
    if J.jsame(self.STRING, type):
        return true
    elif J.jsame(self.NUMBER, type):
        return true
    elif J.jsame(self.BOOLEAN, type):
        return true
    return false

