# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite
class_name GDDirection
extends JObject

const jinterfaces_GDDirection = " "
const jclassname_GDDirection = "org.allbinary.gdevelop.extensions.builtin.sprite.GDDirection"
var logUtil = null
var looping = false
var timeBetweenFrames = 0
var spriteList = null

func jfields_GDDirection():
    self.logUtil = LogUtil.getInstance_0()
    self.spriteList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDDirection_1(jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDDirection()
    var projectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.looping = jsonObject.getBoolean_1(projectStrings.LOOPING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.timeBetweenFrames = jsonObject.getInt_1(projectStrings.TIME_BETWEEN_FRAMES)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var jsonArray = jsonObject.getJSONArray_1(projectStrings.SPRITES)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = jsonArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            self.spriteList.add_1(GDSprite.new().jinit_GDSprite_1(jsonArray.getJSONObject_1(index)))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

