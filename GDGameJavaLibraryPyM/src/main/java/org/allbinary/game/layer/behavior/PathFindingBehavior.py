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
# package org.allbinary.game.layer.behavior

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layer.behavior.GDBehavior import GDBehavior


@java_inherited_overloads
class PathFindingBehavior(GDBehavior):
    instance: PathFindingBehavior = None
    

    @staticmethod
    def getInstance() -> PathFindingBehavior:
        return PathFindingBehavior.instance
    

    def __init__(self) -> None:
        super().__init__()
    

    def process(self, gameLayerList: BasicArrayList, index: int, graphics: Graphics) -> bool:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.util.BasicArrayList import BasicArrayList
        gameLayer: GDGameLayer = gameLayerList.get(index)
        gdObject: GDObject = gameLayer.gdObject
        if gdObject is None:
            return False
        return False
    

    # throws Exception
    def setTarget(self, sourceGameLayer: GDGameLayer, targetGameLayer: GDGameLayer, x: int, y: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        targetGameLayer.setAllBinaryGameLayerManager(sourceGameLayer.allBinaryGameLayerManagerP)
        pathFindingLayerInterface: PathFindingLayerInterface = (sourceGameLayer)
        pathFindingLayerInterface.setTarget(targetGameLayer)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.util.BasicArrayList import BasicArrayList


def _PathFindingBehavior_instance() -> object:
    return PathFindingBehavior()

lazy_static(PathFindingBehavior, "instance", _PathFindingBehavior_instance)

