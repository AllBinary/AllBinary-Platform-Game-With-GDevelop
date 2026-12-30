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
from java.lang.JavaRuntimeStatic import lazy_static
from java.lang.JavaRuntimeStatic import java_bases
from org.allbinary.animation.AnimationInterface import AnimationInterface
from org.allbinary.game.paint.help.InputMappingHelpPaintable import InputMappingHelpPaintable


@java_inherited_overloads
class GDGameInputMappingHelpPaintable(*java_bases(InputMappingHelpPaintable, AnimationInterface)):
    SINGLETON: HelpPaintable = None
    

    @staticmethod
    def getInstance() -> HelpPaintable:
        from org.allbinary.game.paint.help.HelpPaintable import HelpPaintable
        return GDGameInputMappingHelpPaintable.SINGLETON
    

    def __init__(self) -> None:
        from org.allbinary.game.gd.input.GDGameGameInputMappingFactory import GDGameGameInputMappingFactory
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        super().__init__(GDGameGameInputMappingFactory.getInstance().get(), BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().YELLOW)
    

    def paintXY(self, graphics: Graphics, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        pass
    

    def paintThreedXYZ(self, graphics: Graphics, x: int, y: int, z: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        pass
    

    # throws Exception
    def nextFrame(self) -> None:
        pass
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.game.gd.input.GDGameGameInputMappingFactory import GDGameGameInputMappingFactory
# from org.allbinary.game.paint.help.HelpPaintable import HelpPaintable
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory


def _GDGameInputMappingHelpPaintable_SINGLETON() -> object:
    from org.allbinary.game.paint.help.HelpPaintable import HelpPaintable
    return GDGameInputMappingHelpPaintable()

lazy_static(GDGameInputMappingHelpPaintable, "SINGLETON", _GDGameInputMappingHelpPaintable_SINGLETON)

