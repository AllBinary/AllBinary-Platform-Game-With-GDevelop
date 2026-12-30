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
from org.allbinary.game.paint.help.HelpPaintable import HelpPaintable


@java_inherited_overloads
class GDGameHelpPaintable(HelpPaintable):
    SINGLETON: HelpPaintable = None
    

    @staticmethod
    def getInstance() -> HelpPaintable:
        return GDGameHelpPaintable.SINGLETON
    

    def __init__(self) -> None:
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        super().__init__("Help Screen", BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().RED)
        self.setInputInfoP(["Line 1", "Line 2"])
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory


def _GDGameHelpPaintable_SINGLETON() -> object:
    return GDGameHelpPaintable()

lazy_static(GDGameHelpPaintable, "SINGLETON", _GDGameHelpPaintable_SINGLETON)

