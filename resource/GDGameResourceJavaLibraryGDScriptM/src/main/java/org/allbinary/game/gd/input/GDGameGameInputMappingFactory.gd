# Generated Code Do Not Modify
# package org.allbinary.game.gd.input
class_name GDGameGameInputMappingFactory
extends JObject

const jinterfaces_GDGameGameInputMappingFactory = " "
const jclassname_GDGameGameInputMappingFactory = "org.allbinary.game.gd.input.GDGameGameInputMappingFactory"
var gameInputMappingArray_pGDGameGameInputMappingFactory = null
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_GDGameGameInputMappingFactory()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_GDGameGameInputMappingFactory()
    SINGLETON = value
    return value

static var jclinitstate_GDGameGameInputMappingFactory = false
static func jclinit_GDGameGameInputMappingFactory():
    if jclinitstate_GDGameGameInputMappingFactory:
        return
    jclinitstate_GDGameGameInputMappingFactory = true
    SINGLETON = GDGameGameInputMappingFactory.new().jinit_GDGameGameInputMappingFactory_0()

func jfields_GDGameGameInputMappingFactory():
    self.gameInputMappingArray_pGDGameGameInputMappingFactory = J.jnewarray(7, null)
    return self

static func getInstance_0():
    jclinit_GDGameGameInputMappingFactory()
    return GDGameGameInputMappingFactory.SINGLETON

func jinit_GDGameGameInputMappingFactory_0():
    jclinit_GDGameGameInputMappingFactory()
    super.jinit_JObject_0()
    self.jfields_GDGameGameInputMappingFactory()
    var gameKeyFactory = GameKeyFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.gameInputMappingArray_pGDGameGameInputMappingFactory[0] = GameInputMapping.new().jinit_GameInputMapping_2("Fire", gameKeyFactory.KEY_NUM1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.gameInputMappingArray_pGDGameGameInputMappingFactory[1] = GameInputMapping.new().jinit_GameInputMapping_2("Up", gameKeyFactory.UP)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.gameInputMappingArray_pGDGameGameInputMappingFactory[2] = GameInputMapping.new().jinit_GameInputMapping_2("Left", gameKeyFactory.LEFT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.gameInputMappingArray_pGDGameGameInputMappingFactory[3] = GameInputMapping.new().jinit_GameInputMapping_2("Right", gameKeyFactory.RIGHT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.gameInputMappingArray_pGDGameGameInputMappingFactory[4] = GameInputMapping.new().jinit_GameInputMapping_2("Down", gameKeyFactory.DOWN)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.gameInputMappingArray_pGDGameGameInputMappingFactory[5] = GameInputMapping.new().jinit_GameInputMapping_2("Zoom Out", gameKeyFactory.KEY_NUM3)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.gameInputMappingArray_pGDGameGameInputMappingFactory[6] = GameInputMapping.new().jinit_GameInputMapping_2("Zoom In", gameKeyFactory.KEY_NUM0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func get_0():
    return self.gameInputMappingArray_pGDGameGameInputMappingFactory

