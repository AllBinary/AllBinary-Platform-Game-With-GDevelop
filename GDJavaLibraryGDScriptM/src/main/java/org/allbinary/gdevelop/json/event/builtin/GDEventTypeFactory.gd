# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
class_name GDEventTypeFactory
extends JObject

const jinterfaces_GDEventTypeFactory = " "
const jclassname_GDEventTypeFactory = "org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory"
var COMMENT = "BuiltinCommonInstructions::Comment"
var FOR_EACH = "BuiltinCommonInstructions::ForEach"
var FOR_EACH_CHILD = "BuiltinCommonInstructions::ForEachChild"
var GROUP = "BuiltinCommonInstructions::Group"
var LINK = "BuiltinCommonInstructions::Link"
var REPEAT = "BuiltinCommonInstructions::Repeat"
var STANDARD = "BuiltinCommonInstructions::Standard"
var WHILE = "BuiltinCommonInstructions::While"
static var instance = null
static func jget_instance():
    jclinit_GDEventTypeFactory()
    return instance
static func jset_instance(value):
    jclinit_GDEventTypeFactory()
    instance = value
    return value

static var jclinitstate_GDEventTypeFactory = false
static func jclinit_GDEventTypeFactory():
    if jclinitstate_GDEventTypeFactory:
        return
    jclinitstate_GDEventTypeFactory = true
    instance = GDEventTypeFactory.new().jinit_GDEventTypeFactory_0()

func jfields_GDEventTypeFactory():
    return self

func jinit_GDEventTypeFactory_0():
    jclinit_GDEventTypeFactory()
    super.jinit_JObject_0()
    self.jfields_GDEventTypeFactory()
    return self

static func getInstance_0():
    jclinit_GDEventTypeFactory()
    return GDEventTypeFactory.instance

func get_1(type):
    if ((J.s_compareTo_1(type, self.COMMENT) == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.COMMENT
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif ((J.s_compareTo_1(type, self.FOR_EACH) == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.FOR_EACH
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif ((J.s_equals_1(self.FOR_EACH_CHILD, type) or J.s_equals_1("BuiltinCommonInstructions::ForEachChildVariable", type))) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.FOR_EACH_CHILD
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif ((J.s_compareTo_1(type, self.GROUP) == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.GROUP
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif ((J.s_compareTo_1(type, self.LINK) == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.LINK
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif ((J.s_compareTo_1(type, self.REPEAT) == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.REPEAT
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif ((J.s_compareTo_1(type, self.STANDARD) == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.STANDARD
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif ((J.s_compareTo_1(type, self.WHILE) == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.WHILE
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return StringUtil.getInstance_0().NULL_STRING

