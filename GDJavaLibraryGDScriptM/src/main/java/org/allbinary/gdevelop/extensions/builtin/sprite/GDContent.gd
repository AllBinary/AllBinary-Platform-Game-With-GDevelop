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
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN85586 = jsonObject.getString_1(projectStrings.TILEMAP_JSON_FILE)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.tilemapJsonFile = jcN85586
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN85641 = jsonObject.getString_1(projectStrings.TILESET_JSON_FILE)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.tilesetJsonFile = jcN85641
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN85696 = jsonObject.getString_1(projectStrings.TILEMAP_ATLAS_IMAGE)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.tilemapAtlasImage = jcN85696
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN85751 = jsonObject.getString_1(projectStrings.DISPLAY_MODE)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.displayMode = jcN85751
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN85806 = jsonObject.getInt_1(projectStrings.LAYER_INDEX)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.layerIndex = jcN85806
    if jexc_pending[0] and JThrowable.pending != null: return self
    var levelIndex = 0
    if jsonObject.has_1(projectStrings.LEVEL_INDEX):
        levelIndex = jsonObject.getInt_1(projectStrings.LEVEL_INDEX)
        if jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.levelIndex = levelIndex
    var jcN86031 = jsonObject.getDouble_1(projectStrings.ANIMATION_SPEED_SCALE)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN86014 = Double.valueOf_1(jcN86031)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.animationSpeedScale = jcN86014
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN86105 = jsonObject.getDouble_1(projectStrings.ANIMATION_FPS)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN86088 = Double.valueOf_1(jcN86105)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.animationFps = jcN86088
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

