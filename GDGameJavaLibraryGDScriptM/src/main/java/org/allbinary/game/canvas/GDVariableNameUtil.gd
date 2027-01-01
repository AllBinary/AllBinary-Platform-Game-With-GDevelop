# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDVariableNameUtil
extends JObject

const jinterfaces_GDVariableNameUtil = " "
const jclassname_GDVariableNameUtil = "org.allbinary.game.canvas.GDVariableNameUtil"
var NOT_FOUND = null
static var instance = null
static func jget_instance():
    jclinit_GDVariableNameUtil()
    return instance
static func jset_instance(value):
    jclinit_GDVariableNameUtil()
    instance = value
    return value

static var jclinitstate_GDVariableNameUtil = false
static func jclinit_GDVariableNameUtil():
    if jclinitstate_GDVariableNameUtil:
        return
    jclinitstate_GDVariableNameUtil = true
    instance = GDVariableNameUtil.new().jinit_GDVariableNameUtil_0()

func jfields_GDVariableNameUtil():
    self.NOT_FOUND = NullUtil.getInstance_0().NULL_OBJECT
    return self

static func getInstance_0():
    jclinit_GDVariableNameUtil()
    return GDVariableNameUtil.instance

func jinit_GDVariableNameUtil_0():
    jclinit_GDVariableNameUtil()
    super.jinit_JObject_0()
    self.jfields_GDVariableNameUtil()
    pass
    return self

func convert_2_int_Object(old, value):
    return (J.d_intValue_0((value)) if J.jinstanceof(value, "Number") else old)

func convert_2_long_Object(old, value):
    return (J.d_longValue_0((value)) if J.jinstanceof(value, "Number") else old)

func convert_2_float_Object(old, value):
    return (J.d_floatValue_0((value)) if J.jinstanceof(value, "Number") else old)

func convert_2_double_Object(old, value):
    return (J.d_doubleValue_0((value)) if J.jinstanceof(value, "Number") else old)

func convert_2_boolean_Object(old, value):
    return (J.d_booleanValue_0((value)) if J.jinstanceof(value, "Boolean") else old)

func arrayValue_2(current, value):
    if (((value != null) and J.jsame(J.d_getClass_0(current), J.d_getClass_0(value)))) and not (jexc_pending[0] and JThrowable.pending != null):
        return value
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return current

func convert_2_String_Object(old, value):
    return J.d_toString_0(value)

