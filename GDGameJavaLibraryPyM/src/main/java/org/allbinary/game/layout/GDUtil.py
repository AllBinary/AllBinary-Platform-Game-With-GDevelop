# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.game.layout

from __future__ import annotations

import math
import random as _java_random
import time
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
import datetime
from java.util.Date import Date
from java.lang.JavaRuntimeStatic import lazy_static


class GDUtil:
    instance: GDUtil = None

    def _init_fields(self) -> None:
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
        self.commonSeps: CommonSeps = CommonSeps.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        self.randomFactory: MyRandomFactory = MyRandomFactory.getInstance()
        self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
        self.gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        self.globalsGameTickTimeDelayHelper: GameTickTimeDelayHelper = GameTickTimeDelayHelper(int(time.time() * 1000))
        if "adaptResolution" not in vars(self): self.adaptResolution: bool = False
        self.resizeMode: str = ""
        if "resolutionWidth" not in vars(self): self.resolutionWidth: int = 0
        if "resolutionHeight" not in vars(self): self.resolutionHeight: int = 0
        self.currentSceneName: str = ""
        self.fStringMaker: StringMaker = StringMaker()

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> GDUtil:
        return GDUtil.instance
    

    def TimeDelta(self) -> float:
        return float(self.globalsGameTickTimeDelayHelper.timeDelta) * .001
    

    def setAdaptResolution(self, enabled: bool, projectWidth: int, projectHeight: int) -> None:
        if enabled and self.resolutionWidth == 0:
            self.setResolution(projectWidth, projectHeight)
        self.adaptResolution = enabled
    

    def setResizeMode(self, mode: str) -> None:
        self.resizeMode = mode
    

    def mouseInsideCanvas(self) -> bool:
        x: int = self.MouseX()
        y: int = self.MouseY()
        return x >= 0 and y >= 0 and x < self.ScreenWidth() and y < self.gameTickDisplayInfoSingleton.getLastHeight()
    

    def setResolution(self, width: int, height: int) -> None:
        if width > 0 and height > 0:
            self.resolutionWidth = width
            self.resolutionHeight = height
    

    def resetResolution(self) -> None:
        self.adaptResolution = False
        self.resizeMode = ""
        self.resolutionWidth = 0
        self.resolutionHeight = 0
    

    def ScreenWidth(self) -> int:
        return self.gameTickDisplayInfoSingleton.getLastWidth()
    

    def setCurrentSceneName(self, name: str) -> None:
        self.currentSceneName = name
    

    def CurrentSceneName(self) -> str:
        return self.currentSceneName
    

    def SceneWindowWidth(self) -> int:
        physical: int = self.gameTickDisplayInfoSingleton.getLastWidth()
        other: int = self.gameTickDisplayInfoSingleton.getLastHeight()
        if self.adaptResolution and self.resolutionHeight > 0 and physical > 0 and other > 0 and (java_equals("adaptWidth", self.resizeMode) or (java_equals("scaleOuter", self.resizeMode) and (_jw if (_jw := physical * self.resolutionHeight) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000) > (_jw if (_jw := other * self.resolutionWidth) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000))):
            return (_jw if (_jw := (java_ldiv((_jw if (_jw := self.resolutionHeight * physical) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000), other))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        return (self.resolutionWidth if self.resolutionWidth > 0 else physical)
    

    def getWindowHeightScale(self, designHeight: int) -> float:
        height: int = self.gameTickDisplayInfoSingleton.getLastHeight()
        return (((float(height)) / float(designHeight) if float(designHeight) else java_fdiv((float(height)), float(designHeight))) if height > 0 else 1.0)
    

    def SceneWindowHeight(self) -> int:
        physical: int = self.gameTickDisplayInfoSingleton.getLastHeight()
        other: int = self.gameTickDisplayInfoSingleton.getLastWidth()
        if self.adaptResolution and self.resolutionWidth > 0 and physical > 0 and other > 0 and (java_equals("adaptHeight", self.resizeMode) or (java_equals("scaleOuter", self.resizeMode) and (_jw if (_jw := physical * self.resolutionWidth) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000) > (_jw if (_jw := other * self.resolutionHeight) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000))):
            return (_jw if (_jw := (java_ldiv((_jw if (_jw := self.resolutionWidth * physical) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000), other))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        return (self.resolutionHeight if self.resolutionHeight > 0 else physical)
    

    def createTint(self, argb: int) -> BasicColor:
        from org.allbinary.graphics.color.BasicColor import BasicColor
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        return BasicColorFactory.getInstance().createInstanceA(argb & (0xff000000 - 0x100000000), argb & 0xffffff)
    

    def RandomInRange(self, a: int, b: int) -> int:
        return min(a, b) + (getattr(self, "Random_j1_1", self.Random) if type(self).__name__ == "GDUtil" else self.Random)(abs((_jw if (_jw := b - a) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    

    def CameraBorderLeft_j0(self) -> int:
        return (_jw if (_jw := self.CameraX("", 0) - java_idiv(self.SceneWindowWidth(), 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def CameraBorderLeft_j1(self, layer: str) -> int:
        return self.CameraBorderLeft(layer, 0)
    

    def CameraBorderTop_j1(self, layer: str) -> int:
        return self.CameraBorderTop(layer, 0)
    

    def CameraBorderBottom_j1(self, layer: str) -> int:
        return self.CameraBorderBottom(layer, 0)
    

    def CameraZoom(self, layer: str, camera: int) -> float:
        from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals
        return (GDSceneGlobals.current().instructions.cameraZoom(layer) if java_predicate(GDSceneGlobals, "hasCurrent") else 1.0)
    

    def CameraBorderLeft_j2(self, layer: str, camera: int) -> int:
        return (_jw if (_jw := self.CameraX(layer, camera) - java_idiv(self.SceneWindowWidth(), 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

    def CameraBorderLeft(self, *args):
        implementation = __class__.__dict__.get("CameraBorderLeft_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().CameraBorderLeft(*args)
    

    def CameraBorderTop_j2(self, layer: str, camera: int) -> int:
        return (_jw if (_jw := self.CameraY(layer, camera) - java_idiv(self.SceneWindowHeight(), 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def CameraBorderRight_j2(self, layer: str, camera: int) -> int:
        return (_jw if (_jw := self.CameraBorderLeft(layer, camera) + self.SceneWindowWidth()) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def CameraBorderBottom_j2(self, layer: str, camera: int) -> int:
        return (_jw if (_jw := self.CameraBorderTop(layer, camera) + self.SceneWindowHeight()) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def CameraBorderTop_j0(self) -> int:
        return (_jw if (_jw := self.CameraY("", 0) - java_idiv(self.SceneWindowHeight(), 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

    def CameraBorderTop(self, *args):
        implementation = __class__.__dict__.get("CameraBorderTop_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().CameraBorderTop(*args)
    

    def CameraBorderRight_j0(self) -> int:
        return (_jw if (_jw := self.CameraBorderLeft() + self.SceneWindowWidth()) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def CameraBorderRight_j1(self, layer: str) -> int:
        width: int = self.SceneWindowWidth()
        return (_jw if (_jw := self.CameraX(layer, 0) - java_idiv(width, 2) + width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

    def CameraBorderRight(self, *args):
        implementation = __class__.__dict__.get("CameraBorderRight_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().CameraBorderRight(*args)
    

    def CameraBorderBottom_j0(self) -> int:
        return (_jw if (_jw := self.CameraBorderTop() + self.SceneWindowHeight()) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

    def CameraBorderBottom(self, *args):
        implementation = __class__.__dict__.get("CameraBorderBottom_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().CameraBorderBottom(*args)
    

    def CursorX_j0(self) -> int:
        return (_jw if (_jw := self.MouseX() + self.CameraBorderLeft()) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def CursorY_j0(self) -> int:
        return (_jw if (_jw := self.MouseY() + self.CameraBorderTop()) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def CursorX_j2(self, layer: str, camera: int) -> int:
        return (_jw if (_jw := self.MouseX() + self.CameraBorderLeft(layer, camera)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

    def CursorX(self, *args):
        implementation = __class__.__dict__.get("CursorX_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().CursorX(*args)
    

    def CursorY_j2(self, layer: str, camera: int) -> int:
        return (_jw if (_jw := self.MouseY() + self.CameraBorderTop(layer, camera)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

    def CursorY(self, *args):
        implementation = __class__.__dict__.get("CursorY_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().CursorY(*args)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def Random_j1_1(self, range: int) -> int:
        return self.randomFactory.getAbsoluteNextInt((_jw if (_jw := range + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    def DistanceBetweenPositions(self, x: float, y: float, otherX: float, otherY: float) -> float:
        dx: float = otherX - x
        dy: float = otherY - y
        return math.sqrt(dx * dx + dy * dy)
    

    def lerp(self, start: int, end: int, fraction: float) -> int:
        return (_jw if (_jw := java_round(float(start) + (float(end) - float(start)) * fraction)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def RandomWithStep_j3_1(self, min: float, max: float, step: float) -> float:
        if max <= min or step <= 0.0:
            return min
        intervals: float = ((max - min) / step if step else java_fdiv((max - min), step))
        choices: float = math.floor(intervals + math.ulp(intervals)) + 1.0
        return __import__("builtins").min(max, min + math.floor(_java_random.random() * choices) * step)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def RandomWithStep_j3_2(self, min: int, max: int, step: int) -> int:
        if max <= min:
            return min
        stride: int = __import__("builtins").max(1, step)
        choices: int = (_jw if (_jw := java_ldiv(((_jw if (_jw := max - min) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)), stride) + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)
        if choices <= 2147483647:
            return int((min + (getattr(self, "Random_j1_1", self.Random) if type(self).__name__ == "GDUtil" else self.Random)((_jw if (_jw := (_jw if (_jw := choices) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * stride))
        return (_jw if (_jw := ((_jw if (_jw := min + java_d2l((_java_random.random() * float(choices))) * stride) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

    def RandomWithStep(self, *args):
        if len(args) == 3 and True and isinstance(args[0], int) and not isinstance(args[0], bool) and isinstance(args[1], int) and not isinstance(args[1], bool) and isinstance(args[2], int) and not isinstance(args[2], bool):
            return __class__.__dict__["RandomWithStep_j3_2"].__get__(self, __class__)(*args)
        if len(args) == 3:
            return __class__.__dict__["RandomWithStep_j3_1"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("RandomWithStep_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().RandomWithStep(*args)
    

    def RandomFloat(self, range: float) -> float:
        if range <= 0.0:
            return 0.0
        return (getattr(self, "Random_j1_2", self.Random) if type(self).__name__ == "GDUtil" else self.Random)(range)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def Random_j1_2(self, range: float) -> float:
        return (float(self.randomFactory.getAbsoluteNextInt(java_d2i((range * 1000.0))))) / 1000.0

    def Random(self, *args):
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["Random_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["Random_j1_2"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("Random_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().Random(*args)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def RandomFloatInRange_j2_1(self, min: float, max: float) -> float:
        next: float = (max - min)
        nextF: float = next * 1000.0
        nextI: int = java_round(nextF, 32)
        random: int = self.randomFactory.getAbsoluteNextInt(nextI)
        randomF: float = float(random)
        result: float = min + (randomF / 1000.0)
        return result
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def RandomFloatInRange_j2_2(self, min: float, max: float) -> float:
        nextF: float = (max - min) * 1000.0
        nextI: int = java_round(nextF, 32)
        random: int = self.randomFactory.getAbsoluteNextInt(nextI)
        randomF: float = float(random)
        result: float = min + (randomF / 1000.0)
        return result

    def RandomFloatInRange(self, *args):
        if len(args) == 2 and True and isinstance(args[0], (int, float)) and not isinstance(args[0], bool) and isinstance(args[1], (int, float)) and not isinstance(args[1], bool):
            return __class__.__dict__["RandomFloatInRange_j2_2"].__get__(self, __class__)(*args)
        if len(args) == 2:
            return __class__.__dict__["RandomFloatInRange_j2_1"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("RandomFloatInRange_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().RandomFloatInRange(*args)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def Variable_j1_1(self, value: int) -> int:
        return value
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def Variable_j1_2(self, value: float) -> float:
        return value
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def Variable_j1_3(self, value: float) -> float:
        return value
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def Variable_j1_4(self, value: str) -> str:
        return value

    def Variable(self, *args):
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["Variable_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and (args[0] is None or isinstance(args[0], str)):
            return __class__.__dict__["Variable_j1_4"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and isinstance(args[0], (int, float)) and not isinstance(args[0], bool):
            return __class__.__dict__["Variable_j1_2"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["Variable_j1_3"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("Variable_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().Variable(*args)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def VariableString_j1_1(self, string: str) -> str:
        return string
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def VariableString_j1_2(self, anyType: object) -> str:
        return str(anyType)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def VariableString_j1_3(self, value: int) -> int:
        return value

    def VariableString(self, *args):
        if len(args) == 1 and True and (args[0] is None or isinstance(args[0], str)):
            return __class__.__dict__["VariableString_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["VariableString_j1_3"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["VariableString_j1_2"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("VariableString_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().VariableString(*args)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def VariableChildCount_j1_1(self, array: list[str]) -> int:
        return len(array)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def VariableChildCount_j1_2(self, array: list[int]) -> int:
        return len(array)

    def VariableChildCount(self, *args):
        if len(args) == 1 and True and (args[0] is None or isinstance(args[0], list)):
            return __class__.__dict__["VariableChildCount_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["VariableChildCount_j1_2"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("VariableChildCount_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().VariableChildCount(*args)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def GlobalVariable_j1_1(self, value: str) -> str:
        return value
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def GlobalVariable_j1_2(self, value: float) -> float:
        return value
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def GlobalVariable_j1_3(self, value: long) -> int:
        return value
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def GlobalVariable_j1_4(self, value: int) -> int:
        return value

    def GlobalVariable(self, *args):
        if len(args) == 1 and True and (args[0] is None or isinstance(args[0], str)):
            return __class__.__dict__["GlobalVariable_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["GlobalVariable_j1_4"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["GlobalVariable_j1_3"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["GlobalVariable_j1_2"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("GlobalVariable_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().GlobalVariable(*args)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def GlobalVariableString_j1_1(self, value: int) -> str:
        return java_str(value)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def GlobalVariableString_j1_2(self, value: long) -> str:
        return str(value)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def GlobalVariableString_j1_3(self, value: str) -> str:
        return value

    def GlobalVariableString(self, *args):
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["GlobalVariableString_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and (args[0] is None or isinstance(args[0], str)):
            return __class__.__dict__["GlobalVariableString_j1_3"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["GlobalVariableString_j1_2"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("GlobalVariableString_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().GlobalVariableString(*args)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def GlobalVariableChildCount_j1_1(self, array: list[str]) -> int:
        return len(array)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def GlobalVariableChildCount_j1_2(self, array: list[int]) -> int:
        return len(array)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def GlobalVariableChildCount_j1_3(self, array: list[int]) -> int:
        return len(array)

    def GlobalVariableChildCount(self, *args):
        if len(args) == 1 and True and (args[0] is None or isinstance(args[0], list)):
            return __class__.__dict__["GlobalVariableChildCount_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and (args[0] is None or (isinstance(args[0], list) and (len(args[0]) == 0 or not isinstance(args[0][0], (str, float))))):
            return __class__.__dict__["GlobalVariableChildCount_j1_2"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["GlobalVariableChildCount_j1_3"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("GlobalVariableChildCount_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().GlobalVariableChildCount(*args)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def GlobalVarToJSON_j1_1(self, value: str) -> str:
        return value
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def GlobalVarToJSON_j1_2(self, value: int) -> str:
        return java_str(value)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def GlobalVarToJSON_j1_3(self, value: long) -> str:
        return str(value)

    def GlobalVarToJSON(self, *args):
        if len(args) == 1 and True and (args[0] is None or isinstance(args[0], str)):
            return __class__.__dict__["GlobalVarToJSON_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["GlobalVarToJSON_j1_2"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["GlobalVarToJSON_j1_3"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("GlobalVarToJSON_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().GlobalVarToJSON(*args)
    

    def ToJSONType(self, value: GDStructure) -> int:
        from org.allbinary.game.configuration.persistance.GDStructure import GDStructure
        return value.getJSONType()
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def ToJSON_j1_1(self, value: GDStructure) -> str:
        from org.allbinary.game.configuration.persistance.GDStructure import GDStructure
        return value.toJSONAsString()
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def ToJSON_j1_2(self, value: str) -> str:
        return value
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def ToJSON_j1_3(self, value: int) -> str:
        return java_str(value)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def ToJSON_j1_4(self, value: long) -> str:
        return str(value)

    def ToJSON(self, *args):
        if len(args) == 1 and True and (args[0] is None or any(base.__name__ == "GDStructure" for base in type(args[0]).__mro__)):
            return __class__.__dict__["ToJSON_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and (args[0] is None or isinstance(args[0], str)):
            return __class__.__dict__["ToJSON_j1_2"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["ToJSON_j1_3"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["ToJSON_j1_4"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("ToJSON_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().ToJSON(*args)
    

    def SceneInstancesCount(self, size: int) -> int:
        return size
    

    def MouseX_j0(self) -> int:
        return self.gameGlobalsFactory.point.getX()
    

    def MouseY_j0(self) -> int:
        return self.gameGlobalsFactory.point.getY()
    

    def MouseX_j2(self, layer: str, camera: int) -> int:
        from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals
        zoom: float = (GDSceneGlobals.current().instructions.cameraZoom(layer) if java_predicate(GDSceneGlobals, "hasCurrent") else 1.0)
        offset: int = (_jw if (_jw := self.MouseX() - java_idiv(self.SceneWindowWidth(), 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        return (_jw if (_jw := self.CameraX(layer, camera) + (_jw if (_jw := java_round((float(offset) / zoom if zoom else java_fdiv(float(offset), zoom)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

    def MouseX(self, *args):
        implementation = __class__.__dict__.get("MouseX_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().MouseX(*args)
    

    def MouseY_j2(self, layer: str, camera: int) -> int:
        from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals
        zoom: float = (GDSceneGlobals.current().instructions.cameraZoom(layer) if java_predicate(GDSceneGlobals, "hasCurrent") else 1.0)
        offset: int = (_jw if (_jw := self.MouseY() - java_idiv(self.SceneWindowHeight(), 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        return (_jw if (_jw := self.CameraY(layer, camera) + (_jw if (_jw := java_round((float(offset) / zoom if zoom else java_fdiv(float(offset), zoom)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

    def MouseY(self, *args):
        implementation = __class__.__dict__.get("MouseY_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().MouseY(*args)
    

    def CameraCenterX_j0(self) -> int:
        return self.CameraX("", 0)
    

    def CameraCenterY_j0(self) -> int:
        return self.CameraY("", 0)
    

    def CameraCenterX_j1(self, layer: str) -> int:
        return self.CameraX(layer, 0)
    

    def CameraCenterY_j1(self, layer: str) -> int:
        return self.CameraY(layer, 0)
    

    def CameraCenterX_j2(self, layer: str, camera: int) -> int:
        return self.CameraX(layer, camera)

    def CameraCenterX(self, *args):
        implementation = __class__.__dict__.get("CameraCenterX_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().CameraCenterX(*args)
    

    def CameraCenterY_j2(self, layer: str, camera: int) -> int:
        return self.CameraY(layer, camera)

    def CameraCenterY(self, *args):
        implementation = __class__.__dict__.get("CameraCenterY_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().CameraCenterY(*args)
    

    def CameraX_j0(self) -> int:
        return self.CameraX("", 0)
    

    def CameraX_j2(self, layer: str, camera: int) -> int:
        from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals
        return ((GDSceneGlobals.current().instructions.cameraLeft(layer) if java_predicate(GDSceneGlobals, "hasCurrent") else 0)) + java_idiv(self.SceneWindowWidth(), 2)

    def CameraX(self, *args):
        implementation = __class__.__dict__.get("CameraX_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().CameraX(*args)
    

    def CameraY(self, layer: str, camera: int) -> int:
        from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals
        return ((GDSceneGlobals.current().instructions.cameraTop(layer) if java_predicate(GDSceneGlobals, "hasCurrent") else 0)) + java_idiv(self.SceneWindowHeight(), 2)
    

    def CameraWidth_j0(self) -> int:
        return self.CameraWidth("", 0)
    

    def CameraHeight_j0(self) -> int:
        return self.CameraHeight("", 0)
    

    def CameraWidth_j2(self, layer: str, camera: int) -> int:
        return self.SceneWindowWidth()

    def CameraWidth(self, *args):
        implementation = __class__.__dict__.get("CameraWidth_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().CameraWidth(*args)
    

    def CameraHeight_j2(self, layer: str, camera: int) -> int:
        return self.SceneWindowHeight()

    def CameraHeight(self, *args):
        implementation = __class__.__dict__.get("CameraHeight_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().CameraHeight(*args)
    

    def TimerElapsedTime(self, timeDelayHelper: TimeDelayHelper) -> int:
        from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
        return java_divide(timeDelayHelper.getElapsed(self.globalsGameTickTimeDelayHelper.lastStartTime), 1000)
    

    def GetArgumentAsNumber(self, value: int) -> int:
        return value
    

    def trunc(self, value: float) -> int:
        return java_d2i(value)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def floor_j1_1(self, value: int) -> int:
        return value
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def floor_j1_2(self, value: long) -> float:
        return float(value)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def floor_j1_3(self, value: float) -> float:
        return math.floor(value)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def floor_j1_4(self, value: float) -> int:
        return java_d2i(math.floor(value))

    def floor(self, *args):
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["floor_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["floor_j1_2"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and isinstance(args[0], (int, float)) and not isinstance(args[0], bool):
            return __class__.__dict__["floor_j1_3"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["floor_j1_4"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("floor_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().floor(*args)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def mod_j2_1(self, value: float, mod: float) -> float:
        return (java_frem(value, mod))
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def mod_j2_2(self, value: int, mod: int) -> int:
        return java_irem(value, mod)

    def mod(self, *args):
        if len(args) == 2 and True and isinstance(args[0], int) and not isinstance(args[0], bool) and isinstance(args[1], int) and not isinstance(args[1], bool):
            return __class__.__dict__["mod_j2_2"].__get__(self, __class__)(*args)
        if len(args) == 2:
            return __class__.__dict__["mod_j2_1"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("mod_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().mod(*args)
    

    def XFromAngleAndDistance(self, degrees: float, distance: float) -> float:
        return distance * math.cos(math.radians(degrees))
    

    def YFromAngleAndDistance(self, degrees: float, distance: float) -> float:
        return distance * math.sin(math.radians(degrees))
    

    def AngleDifference(self, first: float, second: float) -> float:
        return math.IEEEremainder(first - second, 360.0)
    

    def AngleBetweenPositions(self, x1: float, y1: float, x2: float, y2: float) -> float:
        return math.degrees(math.atan2(y2 - y1, x2 - x1))
    

    def clamp(self, value: int, minimum: int, maximum: int) -> int:
        return min(maximum, max(minimum, value))
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def round_j1_1(self, value: int) -> int:
        return value
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def round_j1_2(self, value: long) -> int:
        return value
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def round_j1_3(self, value: float) -> int:
        return java_round(value)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def round_j1_4(self, value: float) -> float:
        return float(java_round(value, 32))

    def round(self, *args):
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["round_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["round_j1_2"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and isinstance(args[0], (int, float)) and not isinstance(args[0], bool):
            return __class__.__dict__["round_j1_4"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["round_j1_3"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("round_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().round(*args)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def abs_j1_1(self, value: int) -> int:
        return (value if value == -2147483648 else abs(value))
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def abs_j1_2(self, value: float) -> float:
        return abs(value)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def abs_j1_3(self, value: float) -> float:
        return abs(value)

    def abs(self, *args):
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["abs_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and isinstance(args[0], (int, float)) and not isinstance(args[0], bool):
            return __class__.__dict__["abs_j1_3"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["abs_j1_2"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("abs_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().abs(*args)
    

    def log2(self, value: int) -> float:
        return math.log(float(value))
    

    def sqrt(self, value: float) -> float:
        return math.sqrt(value)
    

    def sin(self, angle: float) -> float:
        return math.sin(angle)
    

    def cos(self, angle: float) -> float:
        return math.cos(angle)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def min_j2_1(self, first: float, second: float) -> float:
        return java_fmin(first, second)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def max_j2_1(self, first: float, second: float) -> float:
        return java_fmax(first, second)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def min_j2_2(self, min: int, max: int) -> int:
        return __import__("builtins").min(min, max)

    def min(self, *args):
        if len(args) == 2 and True and isinstance(args[0], int) and not isinstance(args[0], bool) and isinstance(args[1], int) and not isinstance(args[1], bool):
            return __class__.__dict__["min_j2_2"].__get__(self, __class__)(*args)
        if len(args) == 2:
            return __class__.__dict__["min_j2_1"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("min_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().min(*args)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def max_j2_2(self, min: int, max: int) -> int:
        return __import__("builtins").max(min, max)

    def max(self, *args):
        if len(args) == 2 and True and isinstance(args[0], int) and not isinstance(args[0], bool) and isinstance(args[1], int) and not isinstance(args[1], bool):
            return __class__.__dict__["max_j2_2"].__get__(self, __class__)(*args)
        if len(args) == 2:
            return __class__.__dict__["max_j2_1"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("max_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().max(*args)
    

    def ceil(self, value: float) -> int:
        return java_d2i(math.ceil(value))
    

    def ToRad(self, angdeg: float) -> float:
        return angdeg
    

    def Time(self, field: str) -> int:
        now: Date = Date()
        switch_value = field
        if switch_value in ("timestamp",):
                return now.getTime()
        elif switch_value in ("hour",):
                return now.getHours()
        elif switch_value in ("min",):
                return now.getMinutes()
        elif switch_value in ("sec",):
                return now.getSeconds()
        elif switch_value in ("mday",):
                return now.getDate()
        elif switch_value in ("mon",):
                return now.getMonth()
        elif switch_value in ("year",):
                return now.getYear()
        elif switch_value in ("wday",):
                return now.getDay()
        elif switch_value in ("yday",):
                return java_divide((now.getTime() - Date(now.getYear(), 0, 0).getTime()), 86400000)
        else:
                return 0
    

    def TimeFromStart(self) -> int:
        return java_divide(self.globalsGameTickTimeDelayHelper.getTimeFromStart(), 100)
    

    def NewLine(self) -> str:
        return self.commonSeps.NEW_LINE
    

    def LastTouchId(self) -> int:
        return 0
    

    def LastEndedTouchId(self) -> int:
        return 0
    

    def StartedTouchCount(self) -> int:
        from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals
        return GDSceneGlobals.current().instructions.startedTouches()
    

    def StartedTouchId(self, index: int) -> int:
        from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals
        return GDSceneGlobals.current().instructions.startedId(index)
    

    def TouchX_j1(self, touchId: int) -> int:
        from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals
        return GDSceneGlobals.current().instructions.touchCoordinate(touchId, True)
    

    def TouchY_j1(self, touchId: int) -> int:
        from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals
        return GDSceneGlobals.current().instructions.touchCoordinate(touchId, False)
    

    def TouchX_j3(self, touchId: int, name: str, unknown: int) -> int:
        from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals
        return self.TouchX(touchId) + GDSceneGlobals.current().instructions.cameraLeft(name)

    def TouchX(self, *args):
        implementation = __class__.__dict__.get("TouchX_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().TouchX(*args)
    

    def TouchY_j3(self, touchId: int, name: str, unknown: int) -> int:
        from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals
        return self.TouchY(touchId) + GDSceneGlobals.current().instructions.cameraTop(name)

    def TouchY(self, *args):
        implementation = __class__.__dict__.get("TouchY_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().TouchY(*args)
    

    def ToNumber(self, string: str) -> float:
        return float(string)
    

    def StrLength(self, string: str) -> int:
        return len(string)
    

    def StrFind(self, string: str, key: str) -> int:
        return string.find(key)
    

    def StrReplaceAll(self, string: str, find: str, replace: str) -> str:
        return string.replace(find, replace)
    

    def SubStr(self, string: str, startIndex: int, endIndex: int) -> str:
        return java_substring(string, startIndex, endIndex)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def ToString_j1_1(self, value: str) -> str:
        return value
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def ToString_j1_2(self, value: int) -> str:
        if (getattr(self, "abs_j1_1", self.abs) if type(self).__name__ == "GDUtil" else self.abs)(value) > 499:
            return java_str(value)
        else:
            return self.smallIntegerSingletonFactory.getString(value)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def ToString_j1_3(self, value: long) -> str:
        return str(value)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def LargeNumberToString_j1_1(self, value: long) -> str:
        return str(value)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def LargeNumberToString_j1_2(self, value: float) -> str:
        return str(java_d2l(value))

    def LargeNumberToString(self, *args):
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["LargeNumberToString_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["LargeNumberToString_j1_2"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("LargeNumberToString_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().LargeNumberToString(*args)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def ToString_j1_4(self, value: float) -> str:
        self.fStringMaker.delete(0, self.fStringMaker.length())
        return str(self.fStringMaker.appendfloat(value))

    def ToString(self, *args):
        if len(args) == 1 and True and (args[0] is None or isinstance(args[0], str)):
            return __class__.__dict__["ToString_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["ToString_j1_2"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["ToString_j1_3"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["ToString_j1_4"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("ToString_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().ToString(*args)
    

    def ToNotString(self, value: int) -> int:
        return value
# from java.util.Date import Date
# from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
# from org.allbinary.game.configuration.persistance.GDStructure import GDStructure
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper


def _GDUtil_instance() -> object:
    return GDUtil()

lazy_static(GDUtil, "instance", _GDUtil_instance)

