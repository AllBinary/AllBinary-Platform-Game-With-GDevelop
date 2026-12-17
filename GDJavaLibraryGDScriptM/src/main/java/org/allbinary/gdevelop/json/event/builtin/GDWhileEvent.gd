# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
class_name GDWhileEvent
extends GDStandardEvent

const jinterfaces_GDWhileEvent = " "
const jclassname_GDWhileEvent = "org.allbinary.gdevelop.json.event.builtin.GDWhileEvent"
var whileConditionInstructionList = null
var infiniteLoopWarning = false
var justCreatedByTheUser = false

func jfields_GDWhileEvent():
    self.whileConditionInstructionList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDWhileEvent_2(type, jsonObject):
    super.jinit_GDStandardEvent_2(type, jsonObject)
    self.jfields_GDWhileEvent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.justCreatedByTheUser = false
    self.infiniteLoopWarning = jsonObject.getBoolean_1(gdProjectStrings.INFINITE_LOOP_WARNING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var whileConditionJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.WHILE_CONDITIONS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = whileConditionJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var nextJSONObject = null
    if true:
        var index = 0
        while (index < size):
            nextJSONObject = whileConditionJSONArray.getJSONObject_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.whileConditionInstructionList.add_1(GDInstruction.new().jinit_GDInstruction_1(nextJSONObject))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

