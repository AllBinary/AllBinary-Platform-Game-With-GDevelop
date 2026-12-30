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
# package org.allbinary.game.gd.input

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDGameGameInputMappingFactory:
    SINGLETON: GDGameGameInputMappingFactory = None

    def _init_fields(self) -> None:
        from org.allbinary.game.input.mapping.GameInputMapping import GameInputMapping
        self.gameInputMappingArray: list[GameInputMapping] = [None] * (7)
    

    @staticmethod
    def getInstance() -> GDGameGameInputMappingFactory:
        return GDGameGameInputMappingFactory.SINGLETON
    

    def __init__(self) -> None:
        from org.allbinary.game.input.GameKeyFactory import GameKeyFactory
        from org.allbinary.game.input.mapping.GameInputMapping import GameInputMapping
        __class__._init_fields(self)
        gameKeyFactory: GameKeyFactory = GameKeyFactory.getInstance()
        self.gameInputMappingArray.__setitem__(0, GameInputMapping("Fire", gameKeyFactory.KEY_NUM1))
        self.gameInputMappingArray.__setitem__(1, GameInputMapping("Up", gameKeyFactory.UP))
        self.gameInputMappingArray.__setitem__(2, GameInputMapping("Left", gameKeyFactory.LEFT))
        self.gameInputMappingArray.__setitem__(3, GameInputMapping("Right", gameKeyFactory.RIGHT))
        self.gameInputMappingArray.__setitem__(4, GameInputMapping("Down", gameKeyFactory.DOWN))
        self.gameInputMappingArray.__setitem__(5, GameInputMapping("Zoom Out", gameKeyFactory.KEY_NUM3))
        self.gameInputMappingArray.__setitem__(6, GameInputMapping("Zoom In", gameKeyFactory.KEY_NUM0))
    

    def get(self) -> list[GameInputMapping]:
        from org.allbinary.game.input.mapping.GameInputMapping import GameInputMapping
        return self.gameInputMappingArray
# from org.allbinary.game.input.GameKeyFactory import GameKeyFactory
# from org.allbinary.game.input.mapping.GameInputMapping import GameInputMapping


def _GDGameGameInputMappingFactory_SINGLETON() -> object:
    return GDGameGameInputMappingFactory()

lazy_static(GDGameGameInputMappingFactory, "SINGLETON", _GDGameGameInputMappingFactory_SINGLETON)

