# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import JavaSwitchBreak, JAVA_SWITCH_BREAK
from java.lang.JavaRuntimeStatic import lazy_static


# Clockwise phase follows the four edge durations, with a movable origin. 
class GDRectanglePath:
    EMPTY: GDRectanglePath = None

    def _init_fields(self) -> None:
        if "left" not in vars(self): self.left: float = 0.0
        if "right" not in vars(self): self.right: float = 0.0
        if "top" not in vars(self): self.top: float = 0.0
        if "bottom" not in vars(self): self.bottom: float = 0.0
        if "horizontal" not in vars(self): self.horizontal: float = 0.0
        if "vertical" not in vars(self): self.vertical: float = 0.0
        if "progress" not in vars(self): self.progress: float = 0.0
        self.easing: str = ""
        if "previousX" not in vars(self): self.previousX: int = 0
        if "previousY" not in vars(self): self.previousY: int = 0
        if "clockwise" not in vars(self): self.clockwise: bool = False

    def __init__(self, *args) -> None:
        if len(args) == 0:
            __class__._constructor0(self, *args)
        elif len(args) == 8:
            __class__._constructor8(self, *args)
    

    def _constructor0(self) -> None:
        __class__._init_fields(self)
    

    def _constructor8(self, layer: GDGameLayer, width: float, height: float, horizontal: float, vertical: float, clockwise: bool, corner: str, easing: str) -> None:
        __class__._init_fields(self)
        self.previousX = layer.getXP()
        self.previousY = layer.getYP()
        self.left = float(self.previousX) - ((width if ("right" in corner) else 0))
        self.top = float(self.previousY) - ((height if corner.startswith("Bottom") else 0))
        self.right = self.left + width
        self.bottom = self.top + height
        self.horizontal = java_fmax(0.001, horizontal)
        self.vertical = java_fmax(0.001, vertical)
        self.clockwise = clockwise
        self.easing = easing
        self.corner(corner)
    

    def duration(self) -> float:
        return 2.0 * (self.horizontal + self.vertical)
    

    def nearestCorner(self, x: float, y: float) -> None:
        rightSide: bool = abs(self.right - x) < abs(self.left - x)
        bottomSide: bool = abs(self.bottom - y) < abs(self.top - y)
        if bottomSide:
            self.corner(("Bottom-right corner" if rightSide else "Bottom-left corner"))
        else:
            self.corner(("Top-right corner" if rightSide else "Top-left corner"))
    

    def corner(self, corner: str) -> None:
        switch_value = corner
        try:
            if switch_value in ("Top-right corner",):
                    self.progress = java_fdiv(self.horizontal, self.duration())
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Bottom-right corner",):
                    self.progress = 0.5
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("Bottom-left corner",):
                    self.progress = 0.5 + java_fdiv(self.horizontal, self.duration())
                    raise JAVA_SWITCH_BREAK
            else:
                    self.progress = 0.0
        except JavaSwitchBreak:
            pass
    

    def edge(self) -> int:
        t: float = self.progress * self.duration()
        if t < self.horizontal:
            return 0
        if t < self.horizontal + self.vertical:
            return 1
        if t < 2.0 * self.horizontal + self.vertical:
            return 2
        return 3
    

    def matches(self, condition: str) -> bool:
        edge: int = self.edge()
        moving: int = java_irem(((_jw if (_jw := edge + ((0 if self.clockwise else 2))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 4)
        switch_value = condition
        if switch_value in ("IsMovingClockwise",):
                return self.clockwise
        elif switch_value in ("IsMovingRight",):
                return moving == 0
        elif switch_value in ("IsMovingDown",):
                return moving == 1
        elif switch_value in ("IsMovingLeft",):
                return moving == 2
        elif switch_value in ("IsMovingUp",):
                return moving == 3
        elif switch_value in ("IsOnTop",):
                return edge == 0
        elif switch_value in ("IsOnRight",):
                return edge == 1
        elif switch_value in ("IsOnBottom",):
                return edge == 2
        elif switch_value in ("IsOnLeft",):
                return edge == 3
        else:
                raise ValueError(condition)
    

    def value(self, property: str) -> float:
        switch_value = property
        if switch_value in ("HorizontalEdgeDuration",):
                return self.horizontal
        elif switch_value in ("VerticalEdgeDuration",):
                return self.vertical
        elif switch_value in ("Left",):
                return self.left
        elif switch_value in ("Right",):
                return self.right
        elif switch_value in ("Top",):
                return self.top
        elif switch_value in ("Bottom",):
                return self.bottom
        elif switch_value in ("Width",):
                return self.right - self.left
        elif switch_value in ("Height",):
                return self.bottom - self.top
        elif switch_value in ("LoopDuration",):
                return self.duration()
        elif switch_value in ("CurrentTime",):
                return self.progress * self.duration()
        else:
                raise ValueError(property)
    

    def toggle(self) -> None:
        self.clockwise = not (self.clockwise)
    

    def set(self, property: str, value: float) -> None:
        switch_value = property
        try:
            if switch_value in ("SetLeft",):
                    self.left = value
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetRight",):
                    self.right = value
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetTop",):
                    self.top = value
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetBottom",):
                    self.bottom = value
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetHorizontalEdgeDuration",):
                    self.horizontal = java_fmax(0.001, value)
                    raise JAVA_SWITCH_BREAK
            elif switch_value in ("SetVerticalEdgeDuration",):
                    self.vertical = java_fmax(0.001, value)
                    raise JAVA_SWITCH_BREAK
            else:
                    raise ValueError(property)
        except JavaSwitchBreak:
            pass
    

    def ease(self, t: float) -> float:
        if java_equals("easeInOutSine", self.easing):
            return (1.0 - math.cos(math.pi * t)) * 0.5
        if java_equals("easeInOutBack", self.easing):
            s: float = 1.70158 * 1.525
            x: float = (2.0 * t if t < 0.5 else 2.0 * t - 2.0)
            return (x * x * ((s + 1.0) * x - s) / 2.0 if t < 0.5 else (x * x * ((s + 1.0) * x + s) + 2.0) / 2.0)
        if java_equals("easeInOutQuad", self.easing):
            return (2.0 * t * t if t < 0.5 else 1.0 - 2.0 * (1.0 - t) * (1.0 - t))
        return t
    

    # throws Exception
    def step(self, layer: GDGameLayer, millis: long) -> None:
        if self is GDRectanglePath.EMPTY:
            return
        dx: int = layer.getXP() - self.previousX
        dy: int = layer.getYP() - self.previousY
        self.left += float(dx)
        self.right += float(dx)
        self.top += float(dy)
        self.bottom += float(dy)
        time: float = self.duration() * self.progress
        edge: int = self.edge()
        x: float = self.left
        y: float = self.top
        width: float = self.right - self.left
        height: float = self.bottom - self.top
        switch_value = edge
        try:
            if switch_value in (0,):
                    x += width * self.ease((time / self.horizontal if self.horizontal else java_fdiv(time, self.horizontal)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in (1,):
                    x = self.right
                    y += height * self.ease(((time - self.horizontal) / self.vertical if self.vertical else java_fdiv((time - self.horizontal), self.vertical)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in (2,):
                    y = self.bottom
                    x = self.right - width * self.ease(((time - self.horizontal - self.vertical) / self.horizontal if self.horizontal else java_fdiv((time - self.horizontal - self.vertical), self.horizontal)))
                    raise JAVA_SWITCH_BREAK
            elif switch_value in (3,):
                    y = self.bottom - height * self.ease(((time - 2.0 * self.horizontal - self.vertical) / self.vertical if self.vertical else java_fdiv((time - 2.0 * self.horizontal - self.vertical), self.vertical)))
                    raise JAVA_SWITCH_BREAK
            else:
                    raise RuntimeError()
        except JavaSwitchBreak:
            pass
        self.previousX = (_jw if (_jw := java_round(x)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.previousY = (_jw if (_jw := java_round(y)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        layer.gdObject.setX(self.previousX)
        layer.gdObject.setY(self.previousY)
        layer.updatePosition()
        self.progress += java_fdiv(float((_jw if (_jw := ((1 if self.clockwise else -1)) * millis) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)), (1000.0 * self.duration()))
        self.progress -= math.floor(self.progress)


def _GDRectanglePath_EMPTY() -> object:
    return GDRectanglePath()

lazy_static(GDRectanglePath, "EMPTY", _GDRectanglePath_EMPTY)

