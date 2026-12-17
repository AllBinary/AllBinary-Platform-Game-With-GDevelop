# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite
class_name GDSprite
extends JObject

const jinterfaces_GDSprite = " "
const jclassname_GDSprite = "org.allbinary.gdevelop.extensions.builtin.sprite.GDSprite"
var hasCustomCollisionMask = false
var imageAsString = null
var pointList = null
var originPoint = null
var centerPoint = null
var polygon2dList = null

func jfields_GDSprite():
    self.pointList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.polygon2dList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDSprite_1(jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDSprite()
    var projectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.hasCustomCollisionMask = jsonObject.getBoolean_1(projectStrings.HAS_CUSTOM_COLLISION_MASK)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.imageAsString = jsonObject.getString_1(projectStrings.IMAGE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var jsonArray = jsonObject.getJSONArray_1(projectStrings.POINTS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = jsonArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            self.pointList.add_1(GDPoint.new().jinit_GDPoint_1(jsonArray.getJSONObject_1(index)))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.originPoint = GDPoint.new().jinit_GDPoint_1(jsonObject.getJSONObject_1(projectStrings.ORIGIN_POINTS))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.centerPoint = GDPoint.new().jinit_GDPoint_1(jsonObject.getJSONObject_1(projectStrings.CENTER_POINTS))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var polygon2dJSONArray = jsonObject.getJSONArray_1(projectStrings.CUSTOM_COLLISION_MASK)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size2 = polygon2dJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size2):
            self.polygon2dList.add_1(GDPolygon2d.new().jinit_GDPolygon2d_1(polygon2dJSONArray.getJSONArray_1(index)))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

