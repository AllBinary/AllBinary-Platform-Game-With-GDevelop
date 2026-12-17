# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
class_name GDCommentEvent
extends GDEvent

const jinterfaces_GDCommentEvent = " "
const jclassname_GDCommentEvent = "org.allbinary.gdevelop.json.event.builtin.GDCommentEvent"
var r = 0
var g = 0
var b = 0
var textR = 0
var textG = 0
var textB = 0
var comment1 = null
var comment2 = null

func jfields_GDCommentEvent():
    return self

func jinit_GDCommentEvent_2(type, jsonObject):
    super.jinit_GDEvent_2(type, jsonObject)
    self.jfields_GDCommentEvent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var colorJSONObject = jsonObject.getJSONObject_1(gdProjectStrings.COLOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.r = colorJSONObject.getInt_1(gdProjectStrings.R)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.g = colorJSONObject.getInt_1(gdProjectStrings.G)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.b = colorJSONObject.getInt_1(gdProjectStrings.B)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.textR = colorJSONObject.getInt_1(gdProjectStrings.TEXT_R)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.textG = colorJSONObject.getInt_1(gdProjectStrings.TEXT_G)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.textB = colorJSONObject.getInt_1(gdProjectStrings.TEXT_B)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.comment1 = jsonObject.getString_1(gdProjectStrings.COMMENT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if jsonObject.has_1(gdProjectStrings.COMMENT2):
        self.comment2 = jsonObject.getString_1(gdProjectStrings.COMMENT2)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.comment2 = StringUtil.getInstance_0().NULL_STRING
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

