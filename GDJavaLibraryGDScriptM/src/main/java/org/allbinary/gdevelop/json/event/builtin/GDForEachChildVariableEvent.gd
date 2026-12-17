# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
class_name GDForEachChildVariableEvent
extends GDStandardEvent

const jinterfaces_GDForEachChildVariableEvent = " "
const jclassname_GDForEachChildVariableEvent = "org.allbinary.gdevelop.json.event.builtin.GDForEachChildVariableEvent"
var valueIteratorVariableName = null
var keyIteratorVariableName = null
var iterableVariableName = null

func jfields_GDForEachChildVariableEvent():
    return self

func jinit_GDForEachChildVariableEvent_2(type, jsonObject):
    super.jinit_GDStandardEvent_2(type, jsonObject)
    self.jfields_GDForEachChildVariableEvent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.valueIteratorVariableName = jsonObject.getString_1(gdProjectStrings.VALUE_ITERATOR_VARIABLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.keyIteratorVariableName = jsonObject.getString_1(gdProjectStrings.KEY_ITERATOR_VARIABLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.iterableVariableName = jsonObject.getString_1(gdProjectStrings.ITERABLE_VARIABLE_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

