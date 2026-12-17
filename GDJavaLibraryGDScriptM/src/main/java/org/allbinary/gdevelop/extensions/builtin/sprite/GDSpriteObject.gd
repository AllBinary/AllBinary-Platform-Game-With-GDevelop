# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite
class_name GDSpriteObject
extends GDObject

const jinterfaces_GDSpriteObject = " "
const jclassname_GDSpriteObject = "org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject"
var animationList_pGDSpriteObject = null

func jfields_GDSpriteObject():
    self.animationList_pGDSpriteObject = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDSpriteObject_2(type, jsonObject):
    super.jinit_GDObject_2(type, jsonObject)
    self.jfields_GDSpriteObject()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var projectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var jsonArray = jsonObject.getJSONArray_1(projectStrings.ANIMATIONS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = jsonArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            self.animationList_pGDSpriteObject.add_1(GDAnimation.new().jinit_GDAnimation_1(jsonArray.getJSONObject_1(index)))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

