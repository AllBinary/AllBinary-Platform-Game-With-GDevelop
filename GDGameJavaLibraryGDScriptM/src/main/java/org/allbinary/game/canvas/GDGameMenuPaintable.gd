# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGameMenuPaintable
extends GameScrollMenuPaintable

const jinterfaces_GDGameMenuPaintable = " "
const jclassname_GDGameMenuPaintable = "org.allbinary.game.canvas.GDGameMenuPaintable"

func jfields_GDGameMenuPaintable():
    return self

func jinit_GDGameMenuPaintable_1(paintable):
    super.jinit_GameScrollMenuPaintable_4(MainGameDemoStatePaintable.new().jinit_MainGameDemoStatePaintable_2(OwnershipPaintable.getInstance_0(), paintable), OwnershipPaintable.getInstance_0(), GDGameHelpPaintable.getInstance_0(), BasicColorFactory.getInstance_0().YELLOW)
    self.jfields_GDGameMenuPaintable()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

