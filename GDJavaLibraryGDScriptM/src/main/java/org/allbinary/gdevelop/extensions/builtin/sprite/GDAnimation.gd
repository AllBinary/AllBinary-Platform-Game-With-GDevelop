# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite
class_name GDAnimation
extends JObject

const jinterfaces_GDAnimation = " "
const jclassname_GDAnimation = "org.allbinary.gdevelop.extensions.builtin.sprite.GDAnimation"
var name = null
var useMultipleDirections = false
var directionList = null

func jfields_GDAnimation():
    self.directionList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDAnimation_1(jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDAnimation()
    var projectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.name = jsonObject.getString_1(projectStrings.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.useMultipleDirections = jsonObject.getBoolean_1(projectStrings.USE_MULTIPLE_DIRECTIONS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var jsonArray = jsonObject.getJSONArray_1(projectStrings.DIRECTIONS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = jsonArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            self.directionList.add_1(GDDirection.new().jinit_GDDirection_1(jsonArray.getJSONObject_1(index)))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

