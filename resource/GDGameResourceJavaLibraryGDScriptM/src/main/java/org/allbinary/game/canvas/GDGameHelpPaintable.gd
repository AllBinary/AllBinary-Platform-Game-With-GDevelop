# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGameHelpPaintable
extends HelpPaintable

const jinterfaces_GDGameHelpPaintable = " "
const jclassname_GDGameHelpPaintable = "org.allbinary.game.canvas.GDGameHelpPaintable"
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_GDGameHelpPaintable()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_GDGameHelpPaintable()
    SINGLETON = value
    return value

static var jclinitstate_GDGameHelpPaintable = false
static func jclinit_GDGameHelpPaintable():
    if jclinitstate_GDGameHelpPaintable:
        return
    jclinitstate_GDGameHelpPaintable = true
    SINGLETON = GDGameHelpPaintable.new().jinit_GDGameHelpPaintable_0()

func jfields_GDGameHelpPaintable():
    return self

static func getInstance_0():
    jclinit_GDGameHelpPaintable()
    return GDGameHelpPaintable.SINGLETON

func jinit_GDGameHelpPaintable_0():
    jclinit_GDGameHelpPaintable()
    super.jinit_HelpPaintable_3("Help Screen", BasicColorFactory.getInstance_0().BLACK, BasicColorFactory.getInstance_0().RED)
    self.jfields_GDGameHelpPaintable()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setInputInfoP_1(["Line 1", "Line 2"])
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

