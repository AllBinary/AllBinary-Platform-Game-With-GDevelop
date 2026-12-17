# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
class_name GDLinkEvent
extends GDEvent

const jinterfaces_GDLinkEvent = " "
const jclassname_GDLinkEvent = "org.allbinary.gdevelop.json.event.builtin.GDLinkEvent"
var logUtil = null
var target = null
var includeConfig = 0
var eventsGroupName = null
var includeStart = 0
var includeEnd = 0
var linkWasInvalid = false

func jfields_GDLinkEvent():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GDLinkEvent_2(type, jsonObject):
    super.jinit_GDEvent_2(type, jsonObject)
    self.jfields_GDLinkEvent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var includeConfigFactory = GDIncludeConfigFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var includeJSONObject = jsonObject.getJSONObject_1(gdProjectStrings.INCLUDE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.includeConfig = includeJSONObject.getInt_1(gdProjectStrings.INCLUDE_CONFIG)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.target = jsonObject.getString_1(gdProjectStrings.TARGET)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (self.includeConfig == includeConfigFactory.INCLUDE_ALL):
        self.eventsGroupName = StringUtil.getInstance_0().NULL_STRING
        if JThrowable.any_pending and JThrowable.pending != null: return self
    elif (self.includeConfig == includeConfigFactory.INCLUDE_EVENTS_GROUP):
        self.eventsGroupName = includeJSONObject.getString_1(gdProjectStrings.EVENTS_GROUP)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.eventsGroupName = StringUtil.getInstance_0().NULL_STRING
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, Exception.new().jinit_Exception_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.includeStart = 0
    self.includeEnd = 0
    self.linkWasInvalid = false
    return self

