# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
from java.lang.Number import Number
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# Grid and map buttons use the authored tile order, including snake layouts. 
class GDLevelSelector:
    NONE: GDLevelSelector = None

    def _init_fields(self) -> None:
        if "positions" not in vars(self): self.positions: list[int] = None
        if "total" not in vars(self): self.total: int = 0
        if "slots" not in vars(self): self.slots: int = 0
        if "atlas" not in vars(self): self.atlas: list[Image] = None
        if "showStars" not in vars(self): self.showStars: bool = False
        self.stars: list[object] = [None] * (0)
        if "unlocked" not in vars(self): self.unlocked: int = 0
        if "chosen" not in vars(self): self.chosen: int = 0
        if "page" not in vars(self): self.page: int = 0

    def __init__(self, *args) -> None:
        if len(args) == 0:
            __class__._constructor0(self, *args)
        elif len(args) == 5:
            __class__._constructor5(self, *args)
    

    def _constructor0(self) -> None:
        from javax.microedition.lcdui.Image import Image
        __class__._init_fields(self)
        self.positions = [0] * (0)
        self.total = 0
        self.slots = 0
        self.atlas = [None] * (0)
        self.showStars = False
    

    def _constructor5(self, resource: str, count: int, available: int, showStars: bool, positions: list[int]) -> None:
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        from javax.microedition.lcdui.Image import Image
        __class__._init_fields(self)
        self.positions = positions
        self.total = count
        self.unlocked = available
        self.slots = (_jw if (_jw := java_idiv(len(positions), 2) - 3) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.showStars = showStars
        self.atlas = [GDWorldImage.load(resource)]
    

    def setStars(self, values: list[object]) -> None:
        self.stars = values
    

    def goToLevel(self, level: int) -> None:
        if self.slots > 0:
            self.page = java_idiv(max(0, (_jw if (_jw := min(level, self.total) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), self.slots)
    

    def click(self, x: int, y: int) -> None:
        for i in range(0, (_jw if (_jw := self.slots + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
            dx: int = (_jw if (_jw := x - self.positions[i * 2]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            dy: int = (_jw if (_jw := y - self.positions[i * 2 + 1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            size: int = (96 if i < self.slots else 64)
            if dx < 0 or dy < 0 or dx >= size or dy >= size:
                continue
            if i == self.slots:
                self.page = max(0, (_jw if (_jw := self.page - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            elif i > self.slots:
                if (_jw if (_jw := (self.page + 1) * self.slots) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < self.total:
                    self.page = self.page + 1 if self.page != 2147483647 else -2147483648
            else:
                level: int = (_jw if (_jw := self.page * self.slots + i + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if level <= self.unlocked and level <= self.total:
                    self.chosen = level
            return
    

    def region(self, graphics: Graphics, index: int, width: int, height: int, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        graphics.drawRegion(self.atlas[0], (index % 10 if index >= 0 else -(-index % 10)) * 96, (_jw if (_jw := java_idiv(index, 10) * 96) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, height, 0, x, y, Graphics.TOP | Graphics.LEFT)
    

    def paint(self, graphics: Graphics, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        for i in range(0, self.slots):
            level: int = (_jw if (_jw := self.page * self.slots + i + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if level > self.total:
                break
            left: int = (_jw if (_jw := x + self.positions[2 * i]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            top: int = (_jw if (_jw := y + self.positions[2 * i + 1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.region(graphics, (level if level <= self.unlocked else 0), 96, 96, left, top)
            if self.showStars:
                score: int = (int((self.stars[level - 1])) if level <= len(self.stars) and isinstance(self.stars[level - 1], Number) else 0)
                self.region(graphics, (_jw if (_jw := self.total + 1 + max(0, min(3, score))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 91, 35, (_jw if (_jw := left + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + 98) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if self.total > self.slots:
            self.region(graphics, (_jw if (_jw := self.total + 7 + self.page) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 96, 40, (_jw if (_jw := x + self.positions[len(self.positions) - 2]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.positions[len(self.positions) - 1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            for i in range(0, 2):
                offset: int = (_jw if (_jw := 2 * (self.slots + i)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                self.region(graphics, (_jw if (_jw := self.total + 5 + i) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 64, 64, (_jw if (_jw := x + self.positions[offset]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.positions[offset + 1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image


def _GDLevelSelector_NONE() -> object:
    return GDLevelSelector()

lazy_static(GDLevelSelector, "NONE", _GDLevelSelector_NONE)

