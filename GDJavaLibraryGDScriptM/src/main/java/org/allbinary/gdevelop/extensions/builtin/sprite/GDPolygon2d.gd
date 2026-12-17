# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite
class_name GDPolygon2d
extends JObject

const jinterfaces_GDPolygon2d = " "
const jclassname_GDPolygon2d = "org.allbinary.gdevelop.extensions.builtin.sprite.GDPolygon2d"
var pointList = null

func jfields_GDPolygon2d():
    self.pointList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDPolygon2d_1(jsonArray):
    super.jinit_JObject_0()
    self.jfields_GDPolygon2d()
    var pointFactory = PointFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var projectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = jsonArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var jsonObject = null
    if true:
        var index = 0
        while (index < size):
            jsonObject = jsonArray.getJSONObject_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.pointList.add_1(pointFactory.createXY_2(jsonObject.getInt_1(projectStrings.X), jsonObject.getInt_1(projectStrings.Y)))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

