# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
class_name GDEventFactory
extends JObject

const jinterfaces_GDEventFactory = " "
const jclassname_GDEventFactory = "org.allbinary.gdevelop.json.event.builtin.GDEventFactory"
static var instance = null
static func jget_instance():
    jclinit_GDEventFactory()
    return instance
static func jset_instance(value):
    jclinit_GDEventFactory()
    instance = value
    return value

static var jclinitstate_GDEventFactory = false
static func jclinit_GDEventFactory():
    if jclinitstate_GDEventFactory:
        return
    jclinitstate_GDEventFactory = true
    instance = GDEventFactory.new().jinit_GDEventFactory_0()

func jfields_GDEventFactory():
    return self

func jinit_GDEventFactory_0():
    jclinit_GDEventFactory()
    super.jinit_JObject_0()
    self.jfields_GDEventFactory()
    return self

static func getInstance_0():
    jclinit_GDEventFactory()
    return GDEventFactory.instance

func create_1(jsonObject):
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var eventTypeFactory = GDEventTypeFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var type = jsonObject.getString_1(gdProjectStrings.TYPE)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.s_equals_1("BuiltinCommonInstructions::JsCode", type):
        return GDEvent.new().jinit_GDEvent_2(type, jsonObject)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    type = eventTypeFactory.get_1(type)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.jsame(type, eventTypeFactory.COMMENT):
        return GDCommentEvent.new().jinit_GDCommentEvent_2(type, jsonObject)
    elif J.jsame(type, eventTypeFactory.FOR_EACH):
        return GDForEachEvent.new().jinit_GDForEachEvent_2(type, jsonObject)
    elif J.jsame(type, eventTypeFactory.FOR_EACH_CHILD):
        return GDForEachChildVariableEvent.new().jinit_GDForEachChildVariableEvent_2(type, jsonObject)
    elif J.jsame(type, eventTypeFactory.GROUP):
        return GDGroupEvent.new().jinit_GDGroupEvent_2(type, jsonObject)
    elif J.jsame(type, eventTypeFactory.LINK):
        return GDLinkEvent.new().jinit_GDLinkEvent_2(type, jsonObject)
    elif J.jsame(type, eventTypeFactory.REPEAT):
        return GDRepeatEvent.new().jinit_GDRepeatEvent_2(type, jsonObject)
    elif J.jsame(type, eventTypeFactory.STANDARD):
        return GDStandardEvent.new().jinit_GDStandardEvent_2(type, jsonObject)
    elif J.jsame(type, eventTypeFactory.WHILE):
        return GDWhileEvent.new().jinit_GDWhileEvent_2(type, jsonObject)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return GDEvent.jget_NULL_GDEVENT()

