# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
class_name GDRepeatEvent
extends GDStandardEvent

const jinterfaces_GDRepeatEvent = " "
const jclassname_GDRepeatEvent = "org.allbinary.gdevelop.json.event.builtin.GDRepeatEvent"
var repeatNumberExpression = null
var repeatNumberExpressionSelected = false

func jfields_GDRepeatEvent():
    return self

func jinit_GDRepeatEvent_2(type, jsonObject):
    super.jinit_GDStandardEvent_2(type, jsonObject)
    self.jfields_GDRepeatEvent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.repeatNumberExpression = GDExpression.new().jinit_GDExpression_1(jsonObject.getString_1(gdProjectStrings.REPEAT_EXPRESSION))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

