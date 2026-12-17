# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGameInputMappingHelpPaintable
extends InputMappingHelpPaintable

const jinterfaces_GDGameInputMappingHelpPaintable = " AnimationInterface "
const jclassname_GDGameInputMappingHelpPaintable = "org.allbinary.game.canvas.GDGameInputMappingHelpPaintable"
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_GDGameInputMappingHelpPaintable()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_GDGameInputMappingHelpPaintable()
    SINGLETON = value
    return value

static var jclinitstate_GDGameInputMappingHelpPaintable = false
static func jclinit_GDGameInputMappingHelpPaintable():
    if jclinitstate_GDGameInputMappingHelpPaintable:
        return
    jclinitstate_GDGameInputMappingHelpPaintable = true
    SINGLETON = GDGameInputMappingHelpPaintable.new().jinit_GDGameInputMappingHelpPaintable_0()

func jfields_GDGameInputMappingHelpPaintable():
    return self

static func getInstance_0():
    jclinit_GDGameInputMappingHelpPaintable()
    return GDGameInputMappingHelpPaintable.SINGLETON

func jinit_GDGameInputMappingHelpPaintable_0():
    jclinit_GDGameInputMappingHelpPaintable()
    super.jinit_InputMappingHelpPaintable_3(GDGameGameInputMappingFactory.getInstance_0().get_0(), BasicColorFactory.getInstance_0().BLACK, BasicColorFactory.getInstance_0().YELLOW)
    self.jfields_GDGameInputMappingHelpPaintable()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func paintXY_3(graphics, x, y):
    pass

func paintThreedXYZ_4(graphics, x, y, z):
    pass

func nextFrame_0():
    pass

