# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
class_name GDStandardEvent
extends GDEvent

const jinterfaces_GDStandardEvent = " "
const jclassname_GDStandardEvent = "org.allbinary.gdevelop.json.event.builtin.GDStandardEvent"
var conditionList = null
var actionList = null
var eventList = null

func jfields_GDStandardEvent():
    self.conditionList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.actionList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.eventList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDStandardEvent_2(type, jsonObject):
    super.jinit_GDEvent_2(type, jsonObject)
    self.jfields_GDStandardEvent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var eventFactory = GDEventFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var conditionJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.CONDITIIONS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = conditionJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var nextJSONObject = null
    if true:
        var index = 0
        while (index < size):
            nextJSONObject = conditionJSONArray.getJSONObject_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.conditionList.add_1(GDInstruction.new().jinit_GDInstruction_1(nextJSONObject))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var actionJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.ACTIONS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    size = actionJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            nextJSONObject = actionJSONArray.getJSONObject_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.actionList.add_1(GDInstruction.new().jinit_GDInstruction_1(nextJSONObject))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if jsonObject.has_1(gdProjectStrings.EVENTS):
        var eventJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.EVENTS)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        size = eventJSONArray.length_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if true:
            var index = 0
            while (index < size):
                nextJSONObject = eventJSONArray.getJSONObject_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                self.eventList.add_1(eventFactory.create_1(nextJSONObject))
                if JThrowable.any_pending and JThrowable.pending != null: return self
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

