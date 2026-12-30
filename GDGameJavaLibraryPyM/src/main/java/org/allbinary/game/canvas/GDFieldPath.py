# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin


# A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
class GDFieldPath:

    def _init_fields(self) -> None:
        if "width" not in vars(self): self.width: float = 0.0
        if "height" not in vars(self): self.height: float = 0.0
        if "minimumLength" not in vars(self): self.minimumLength: float = 0.0
        self.x: list[float] = [0.0] * (32)
        self.y: list[float] = [0.0] * (32)
        if "count" not in vars(self): self.count: int = 0
        self.frame: int = -1
        if "length" not in vars(self): self.length: float = 0.0
        if "start" not in vars(self): self.start: bool = False
        if "vertex" not in vars(self): self.vertex: bool = False
        if "done" not in vars(self): self.done: bool = False
        if "drawing" not in vars(self): self.drawing: bool = False
        if "hitX" not in vars(self): self.hitX: float = 0.0
        if "hitY" not in vars(self): self.hitY: float = 0.0
    

    def __init__(self, width: float, height: float, minimumLength: float) -> None:
        __class__._init_fields(self)
        self.width = java_fmax(1, width)
        self.height = java_fmax(1, height)
        self.minimumLength = minimumLength
    

    def append(self, x: float, y: float) -> None:
        if self.count == len(self.x):
            self.x = Arrays.copyOf(self.x, (_jw if (_jw := self.count * 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            self.y = Arrays.copyOf(self.y, (_jw if (_jw := self.count * 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if self.count > 0:
            self.length += math.hypot(self.x[self.count - 1] - x, self.y[self.count - 1] - y)
        self.x[self.count] = x
        self.y[self.count] = y
        self.count = self.count + 1 if self.count != 2147483647 else -2147483648
    

    def reset(self, down: bool, x: float, y: float) -> None:
        self.start = False
        self.vertex = False
        self.done = False
        self.drawing = down
        self.count = 0
        self.length = 0
        if down:
            self.append(x, y)
    

    def step(self, frame: long, down: bool, x: float, y: float) -> bool:
        if self.frame == frame:
            return False
        self.frame = frame
        self.start = False
        self.vertex = False
        self.done = False
        if not (self.drawing) and down:
            self.reset(True, x, y)
            self.start = True
        elif self.drawing:
            last: int = (_jw if (_jw := self.count - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if math.floor((x / self.width if self.width else java_fdiv(x, self.width))) != math.floor((self.x[last] / self.width if self.width else java_fdiv(self.x[last], self.width))) or math.floor((y / self.height if self.height else java_fdiv(y, self.height))) != math.floor((self.y[last] / self.height if self.height else java_fdiv(self.y[last], self.height))):
                self.append(x, y)
                self.vertex = True
            if not (down):
                self.drawing = False
                self.done = float(self.length) >= self.minimumLength
                self.vertex = False
        return True
    

    def condition(self, type_: str) -> bool:
        if type_.endswith("::PathIsStarted"):
            return self.start
        if type_.endswith("::VertexIsAdded"):
            return self.vertex
        if type_.endswith("::PathIsDone"):
            return self.done
        if type_.endswith("::IsDrawingPath"):
            return self.drawing
        if type_.endswith("::PathIsLongEnough"):
            return float(self.length) >= self.minimumLength
        if type_.endswith("::HasIntersection"):
            return self.crossed()
        return False
    

    def crossed(self) -> bool:
        last: int = (_jw if (_jw := self.count - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if last < 3:
            return False
        ax: float = self.x[last - 1]
        ay: float = self.y[last - 1]
        dx: float = self.x[last] - ax
        dy: float = self.y[last] - ay
        for i in range(1, (_jw if (_jw := last - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
            ex: float = self.x[i] - self.x[i - 1]
            ey: float = self.y[i] - self.y[i - 1]
            divisor: float = dx * ey - dy * ex
            if divisor == 0.0:
                continue
            ux: float = self.x[i - 1] - ax
            uy: float = self.y[i - 1] - ay
            t: float = ((ux * ey - uy * ex) / divisor if divisor else java_fdiv((ux * ey - uy * ex), divisor))
            u: float = ((ux * dy - uy * dx) / divisor if divisor else java_fdiv((ux * dy - uy * dx), divisor))
            if t >= 0.0 and t <= 1.0 and u >= 0.0 and u <= 1.0:
                self.hitX = ax + t * dx
                self.hitY = ay + t * dy
                return True
        return False
    

    def intersects(self, field: GDMarchingField, x: float, y: float) -> bool:
        from org.allbinary.game.layer.GDMarchingField import GDMarchingField
        for i in range(0, self.count + 1):
            px: float = (x if i == self.count else self.x[i])
            py: float = (y if i == self.count else self.y[i])
            if field.contains(px, py):
                self.hitX = px
                self.hitY = py
                return True
        return False
    

    def deposit(self, field: GDMarchingField) -> None:
        from org.allbinary.game.layer.GDMarchingField import GDMarchingField
        for i in range(1, self.count):
            field.stroke(self.x[i - 1], self.y[i - 1], self.x[i], self.y[i], 10.0, 1.5, False)
    

    def display(self, layer: GDGameLayer, x: float, y: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layer.GDPrimitiveDrawing import GDPrimitiveDrawing
        if not (isinstance(layer.primitiveDrawing, GDPrimitiveDrawing)):
            return
        painter: GDPrimitiveDrawing = layer.primitiveDrawing
        painter.clearShapes()
        if not (self.drawing):
            return
        for i in range(1, self.count + 1):
            px: float = (x if i == self.count else self.x[i])
            py: float = (y if i == self.count else self.y[i])
            painter.draw(False, java_d2i(self.x[i - 1]) - layer.getXP(), java_d2i(self.y[i - 1]) - layer.getYP(), java_d2i(px) - layer.getXP(), java_d2i(py) - layer.getYP(), 4)
# from java.util.Arrays import Arrays
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDMarchingField import GDMarchingField
# from org.allbinary.game.layer.GDPrimitiveDrawing import GDPrimitiveDrawing


