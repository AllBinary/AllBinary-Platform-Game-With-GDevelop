# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
class_name GDForEachEvent
extends GDStandardEvent

const jinterfaces_GDForEachEvent = " "
const jclassname_GDForEachEvent = "org.allbinary.gdevelop.json.event.builtin.GDForEachEvent"
var objectsToPickExpression = null
var objectsToPickSelected = false

func jfields_GDForEachEvent():
    return self

func jinit_GDForEachEvent_2(type, jsonObject):
    super.jinit_GDStandardEvent_2(type, jsonObject)
    self.jfields_GDForEachEvent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.objectsToPickExpression = GDExpression.new().jinit_GDExpression_1(StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.objectsToPickSelected = false
    return self

