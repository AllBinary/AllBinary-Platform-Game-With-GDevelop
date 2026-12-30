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
# package org.allbinary.game.layer.behavior

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.game.layer.behavior.GDBehavior import GDBehavior


@java_inherited_overloads
class DestroyOutsideBehavior(GDBehavior):
    def _java_defaults(self):
        vars(self).setdefault("gdUtil", None)

    def _init_fields(self) -> None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.gdUtil: GDUtil = GDUtil.getInstance()

    def __init__(self) -> None:
        __class__._java_defaults(self)
        super().__init__()
        __class__._init_fields(self)
    

    def process_j3(self, gameLayerList: BasicArrayList, index: int, graphics: Graphics) -> bool:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.util.BasicArrayList import BasicArrayList
        return self.process(gameLayerList, index, graphics, 0.0)
    

    def process_j4(self, gameLayerList: BasicArrayList, index: int, graphics: Graphics, border: float) -> bool:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.util.BasicArrayList import BasicArrayList
        return self.process(gameLayerList, index, graphics, border, self.SceneWindowWidth(), self.SceneWindowHeight())
    

    def process_j6(self, gameLayerList: BasicArrayList, index: int, graphics: Graphics, border: float, sceneWidth: int, sceneHeight: int) -> bool:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.util.BasicArrayList import BasicArrayList
        gameLayer: GDGameLayer = gameLayerList.get(index)
        gdObject: GDObject = gameLayer.gdObject
        if gdObject is None:
            return False
        if gdObject.xP > sceneWidth + gdObject.Width(graphics) + border:
            return True
        if gdObject.yP > sceneHeight + gdObject.Height(graphics) + border:
            return True
        if gdObject.yP + gdObject.Height(graphics) < -border:
            return True
        if gdObject.xP + gdObject.Width(graphics) < -border:
            return True
        return False

    def process(self, *args):
        implementation = __class__.__dict__.get("process_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().process(*args)
    

    def SceneWindowWidth(self) -> int:
        return self.gdUtil.SceneWindowWidth()
    

    def SceneWindowHeight(self) -> int:
        return self.gdUtil.SceneWindowHeight()
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList


