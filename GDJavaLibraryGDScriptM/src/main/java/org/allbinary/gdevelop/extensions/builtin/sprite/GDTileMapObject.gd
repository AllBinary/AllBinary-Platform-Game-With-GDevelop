# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite
class_name GDTileMapObject
extends GDObject

const jinterfaces_GDTileMapObject = " "
const jclassname_GDTileMapObject = "org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject"
var content_pGDTileMapObject = null

func jfields_GDTileMapObject():
    return self

func jinit_GDTileMapObject_2(type, jsonObject):
    super.jinit_GDObject_2(type, jsonObject)
    self.jfields_GDTileMapObject()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var projectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var contentJSONObject = jsonObject.getJSONObject_1(projectStrings.CONTENT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.content_pGDTileMapObject = GDContent.new().jinit_GDContent_1(contentJSONObject)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

