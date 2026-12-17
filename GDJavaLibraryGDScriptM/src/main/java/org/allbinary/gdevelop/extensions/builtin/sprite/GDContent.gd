# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite
class_name GDContent
extends JObject

const jinterfaces_GDContent = " "
const jclassname_GDContent = "org.allbinary.gdevelop.extensions.builtin.sprite.GDContent"
var tilemapJsonFile = null
var tilesetJsonFile = null
var tilemapAtlasImage = null
var displayMode = null
var layerIndex = 0
var levelIndex = 0
var animationSpeedScale = null
var animationFps = null
var directionList = null

func jfields_GDContent():
    self.directionList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDContent_1(jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDContent()
    var projectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.tilemapJsonFile = jsonObject.getString_1(projectStrings.TILEMAP_JSON_FILE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.tilesetJsonFile = jsonObject.getString_1(projectStrings.TILESET_JSON_FILE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.tilemapAtlasImage = jsonObject.getString_1(projectStrings.TILEMAP_ATLAS_IMAGE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.displayMode = jsonObject.getString_1(projectStrings.DISPLAY_MODE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.layerIndex = jsonObject.getInt_1(projectStrings.LAYER_INDEX)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var levelIndex = 0
    if jsonObject.has_1(projectStrings.LEVEL_INDEX):
        jsonObject.getInt_1(projectStrings.LEVEL_INDEX)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.levelIndex = levelIndex
    self.animationSpeedScale = jsonObject.getNumber_1(projectStrings.ANIMATION_SPEED_SCALE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.animationFps = jsonObject.getNumber_1(projectStrings.ANIMATION_FPS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

