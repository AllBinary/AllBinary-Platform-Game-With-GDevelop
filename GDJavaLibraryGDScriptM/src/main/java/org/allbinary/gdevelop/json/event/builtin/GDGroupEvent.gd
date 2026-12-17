# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
class_name GDGroupEvent
extends GDEvent

const jinterfaces_GDGroupEvent = " "
const jclassname_GDGroupEvent = "org.allbinary.gdevelop.json.event.builtin.GDGroupEvent"
var name = null
var source = null
var creationTime = 0
var colorR = 0
var colorG = 0
var colorB = 0
var parametersExpressionList = null
var eventList = null

func jfields_GDGroupEvent():
    self.parametersExpressionList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.eventList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDGroupEvent_2(type, jsonObject):
    super.jinit_GDEvent_2(type, jsonObject)
    self.jfields_GDGroupEvent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var eventFactory = GDEventFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.name = jsonObject.getString_1(gdProjectStrings.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.source = jsonObject.getString_1(gdProjectStrings.SOURCE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.creationTime = jsonObject.getInt_1(gdProjectStrings.CREATION_TIME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.colorR = jsonObject.getInt_1(gdProjectStrings.COLOR_R)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.colorG = jsonObject.getInt_1(gdProjectStrings.COLOR_G)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.colorB = jsonObject.getInt_1(gdProjectStrings.COLOR_B)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var expressionJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.PARAMETERS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = expressionJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var nextJSONObject = null
    if true:
        var index = 0
        while (index < size):
            self.parametersExpressionList.add_1(GDExpression.new().jinit_GDExpression_1(expressionJSONArray.getString_1(index)))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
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
    return self

