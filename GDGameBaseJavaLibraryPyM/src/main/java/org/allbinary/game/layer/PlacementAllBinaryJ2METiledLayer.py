# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layer

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.game.layer.AllBinaryJ2METiledLayer import AllBinaryJ2METiledLayer


@java_inherited_overloads
class PlacementAllBinaryJ2METiledLayer(AllBinaryJ2METiledLayer):
    def _java_defaults(self):
        vars(self).setdefault("colorArray", None)

    def _init_fields(self) -> None:
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        self.colorArray: list[int] = [int(BasicColorFactory.getInstance().RED), int(BasicColorFactory.getInstance().GREEN), int(BasicColorFactory.getInstance().YELLOW), int(BasicColorFactory.getInstance().BLUE)]
    

    def __init__(self, dataId: int, tiledLayer: TiledLayer, i_Map2DArray: list[list[int]], debugColor: int) -> None:
        __class__._java_defaults(self)
        from javax.microedition.lcdui.game.TiledLayer import TiledLayer
        super().__init__(dataId, tiledLayer, i_Map2DArray, debugColor)
        __class__._init_fields(self)
    

    def setPosition(self, x: int, y: int, z: int) -> None:
        java_super_call(super(), "setPosition", x, y, z)
    

    def paint(self, graphics: Graphics) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        java_super_call(super(), "paint", graphics)
    

    def paintPlacementDebug(self, graphics: Graphics) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        pass
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.game.TiledLayer import TiledLayer
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory


