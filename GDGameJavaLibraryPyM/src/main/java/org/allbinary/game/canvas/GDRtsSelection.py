# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin


# Tracks the drag preview independently of the committed selection. 
class GDRtsSelection:

    def _init_fields(self) -> None:
        from java.util.HashSet import HashSet
        self.selected: HashSet[GDGameLayer] = HashSet()
        self.preview: HashSet[GDGameLayer] = HashSet()
        if "startX" not in vars(self): self.startX: int = 0
        if "startY" not in vars(self): self.startY: int = 0
        if "dragging" not in vars(self): self.dragging: bool = False
        if "additive" not in vars(self): self.additive: bool = False
        if "subtractive" not in vars(self): self.subtractive: bool = False

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def reset(self) -> None:
        self.selected.clear()
        self.preview.clear()
        self.dragging = False
    

    def contains(self, unit: GDGameLayer, pending: bool) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return ((self.preview if pending else self.selected)).contains(unit)
    

    # throws Exception
    def update(self, state: GDInstructionState, units: ArrayList[GDGameLayer], painter: GDGameLayer, x: int, y: int, button: str, add: str, subtract: str, color: int) -> None:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        painter.control().beginFrame()
        pressed: bool = state.pointerDown(button)
        if pressed and not (self.dragging):
            self.dragging = True
            self.startX = x
            self.startY = y
            self.additive = state.held(add)
            self.subtractive = state.held(subtract)
            if not (self.additive) and not (self.subtractive):
                self.selected.clear()
        if not (self.dragging):
            return
        left: int = min(self.startX, x)
        right: int = max(self.startX, x)
        top: int = min(self.startY, y)
        bottom: int = max(self.startY, y)
        box: bool = left != right and top != bottom
        if pressed and box:
            painter.control().rectangle(left, top, right, bottom, color)
        self.preview.clear()
        for unit in units:
            if java_predicate(unit, "isDestroyed"):
                self.selected.remove(unit)
                continue
            anyType: GDObject = unit.gdObject
            centerX: int = anyType.CenterX() - unit.spriteOriginX()
            centerY: int = anyType.CenterY() - unit.spriteOriginY()
            contains: bool = (centerX >= left and centerX <= right and centerY >= top and centerY <= bottom if box else unit.pathContains(x, y))
            if contains:
                self.preview.add(unit)
        if not (pressed):
            if self.subtractive:
                self.selected.removeAll(self.preview)
            else:
                self.selected.addAll(self.preview)
            self.preview.clear()
            self.dragging = False
# from java.util.ArrayList import ArrayList
# from java.util.HashSet import HashSet
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDObject import GDObject


