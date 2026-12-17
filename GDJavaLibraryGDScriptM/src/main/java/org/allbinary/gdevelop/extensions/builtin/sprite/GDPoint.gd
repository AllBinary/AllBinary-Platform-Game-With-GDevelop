# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite
class_name GDPoint
extends JObject

const jinterfaces_GDPoint = " "
const jclassname_GDPoint = "org.allbinary.gdevelop.extensions.builtin.sprite.GDPoint"
var logUtil = null
var name = null
var automatic = false
var x = 0
var y = 0

func jfields_GDPoint():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GDPoint_1(jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDPoint()
    var projectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.name = jsonObject.getString_1(projectStrings.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var automatic = false
    if jsonObject.has_1(projectStrings.AUTOMATIC):
        automatic = jsonObject.getBoolean_1(projectStrings.AUTOMATIC)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.automatic = automatic
    self.x = jsonObject.getInt_1(projectStrings.X)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.y = jsonObject.getInt_1(projectStrings.Y)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

