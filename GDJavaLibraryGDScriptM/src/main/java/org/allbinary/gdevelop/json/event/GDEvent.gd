# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event
class_name GDEvent
extends JObject

const jinterfaces_GDEvent = " "
const jclassname_GDEvent = "org.allbinary.gdevelop.json.event.GDEvent"
var type = null
static var NULL_GDEVENT = null
static func jget_NULL_GDEVENT():
    jclinit_GDEvent()
    return NULL_GDEVENT
static func jset_NULL_GDEVENT(value):
    jclinit_GDEvent()
    NULL_GDEVENT = value
    return value

static var jclinitstate_GDEvent = false
static func jclinit_GDEvent():
    if jclinitstate_GDEvent:
        return
    jclinitstate_GDEvent = true
    NULL_GDEVENT = GDEvent.new().jinit_GDEvent_2(StringUtil.getInstance_0().NULL_STRING, JSONObject.jget_NULL_JSONOBJECT())

func jfields_GDEvent():
    return self

func jinit_GDEvent_2(type, jsonObject):
    jclinit_GDEvent()
    super.jinit_JObject_0()
    self.jfields_GDEvent()
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.type = type
    return self

