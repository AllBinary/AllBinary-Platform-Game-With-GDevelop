#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.game.paint.GameScrollMenuPaintable import GameScrollMenuPaintable


@java_inherited_overloads
class GDGameMenuPaintable(GameScrollMenuPaintable):
    

    def __init__(self, paintable: Paintable) -> None:
        from org.allbinary.game.canvas.GDGameHelpPaintable import GDGameHelpPaintable
        from org.allbinary.game.paint.MainGameDemoStatePaintable import MainGameDemoStatePaintable
        from org.allbinary.game.paint.OwnershipPaintable import OwnershipPaintable
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        from org.allbinary.graphics.paint.Paintable import Paintable
        super().__init__(MainGameDemoStatePaintable(OwnershipPaintable.getInstance(), paintable), OwnershipPaintable.getInstance(), GDGameHelpPaintable.getInstance(), BasicColorFactory.getInstance().YELLOW)
# from org.allbinary.game.paint.MainGameDemoStatePaintable import MainGameDemoStatePaintable
# from org.allbinary.game.paint.OwnershipPaintable import OwnershipPaintable
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.graphics.paint.Paintable import Paintable


