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
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.ThreadLocal import ThreadLocal
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDSceneGlobals:
    ACTIVE: ThreadLocal[GDSceneGlobals] = None
    # Public field names match the named children in a GDevelop coordinate array. 
    class VariablePoint:

        def _init_fields(self) -> None:
            if "X" not in vars(self): self.X: float = 0.0
            if "Y" not in vars(self): self.Y: float = 0.0
        

        def __init__(self, x: float, y: float) -> None:
            __class__._init_fields(self)
            self.X = x
            self.Y = y

    def _init_fields(self) -> None:
        from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
        from org.allbinary.game.input.InputFactory import InputFactory
        self.instructions: GDInstructionState = GDInstructionState()
        self.anyKeyProcessorArray: list[GameInputProcessor] = [None] * (1)
        self.inputProcessorArray: list[GameInputProcessor] = [None] * (InputFactory.getInstance().MAX)
        self.unmappedInputProcessorArray: list[GameInputProcessor] = [None] * (InputFactory.getInstance().MAX)

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def hasCurrent() -> bool:
        return GDSceneGlobals.ACTIVE.get() is not None
    

    def deactivate(self) -> None:
        if GDSceneGlobals.ACTIVE.get() is self:
            GDSceneGlobals.ACTIVE.remove()
    

    @staticmethod
    def current() -> GDSceneGlobals:
        globals: GDSceneGlobals = GDSceneGlobals.ACTIVE.get()
        if globals is None:
            raise RuntimeError("No active GDevelop scene")
        return globals
    

    def activate(self) -> None:
        GDSceneGlobals.ACTIVE.set(self)
# from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
# from org.allbinary.game.input.InputFactory import InputFactory
from org.allbinary.game.canvas.GDInstructionState import GDInstructionState


def _GDSceneGlobals_ACTIVE() -> object:
    return ThreadLocal()

lazy_static(GDSceneGlobals, "ACTIVE", _GDSceneGlobals_ACTIVE)

