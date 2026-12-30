# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
class GDStrokeSurface:
    EMPTY: GDStrokeSurface = None

    def _init_fields(self) -> None:
        if "stride" not in vars(self): self.stride: int = 0
        if "rows" not in vars(self): self.rows: int = 0
        if "pixels" not in vars(self): self.pixels: list[int] = None
        if "left_field" not in vars(self): self.left_field: int = 0
        if "top_field" not in vars(self): self.top_field: int = 0
        if "right" not in vars(self): self.right: int = 0
        if "bottom" not in vars(self): self.bottom: int = 0
        self.color: int = (0xff000000 - 0x100000000)
    

    def __init__(self, width: int, height: int) -> None:
        __class__._init_fields(self)
        self.stride = width
        self.rows = height
        self.pixels = [0] * (((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        self.left_field = width
        self.top_field = height
    

    def width(self) -> int:
        return max(0, (_jw if (_jw := self.right - self.left_field) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    def height(self) -> int:
        return max(0, (_jw if (_jw := self.bottom - self.top_field) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    def left(self) -> int:
        return self.left_field
    

    def top(self) -> int:
        return self.top_field
    

    def setColor(self, rgb: int) -> None:
        if self is not GDStrokeSurface.EMPTY:
            self.color = (0xff000000 - 0x100000000) | rgb
    

    def clear(self) -> None:
        if self.width() == 0:
            return
        for y in range(self.top_field, self.bottom):
            Arrays.fill(self.pixels, (_jw if (_jw := y * self.stride + self.left_field) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y * self.stride + self.right) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        self.left_field = self.stride
        self.right = 0
        self.top_field = self.rows
        self.bottom = 0
    

    def stroke(self, x1: float, y1: float, x2: float, y2: float, diameter: float) -> None:
        if diameter <= 0.0 or self is GDStrokeSurface.EMPTY:
            return
        radius: float = java_fmax(0.5, diameter / 2.0)
        minX: int = max(0, java_d2i(math.floor(java_fmin(x1, x2) - radius)))
        minY: int = max(0, java_d2i(math.floor(java_fmin(y1, y2) - radius)))
        maxX: int = min((_jw if (_jw := self.stride - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), java_d2i(math.ceil(java_fmax(x1, x2) + radius)))
        maxY: int = min((_jw if (_jw := self.rows - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), java_d2i(math.ceil(java_fmax(y1, y2) + radius)))
        dx: float = x2 - x1
        dy: float = y2 - y1
        squared: float = dx * dx + dy * dy
        for y in range(minY, maxY + 1):
            for x in range(minX, maxX + 1):
                t: float = (0 if squared == 0.0 else java_fmax(0, java_fmin(1, (((float(x) - x1) * dx + (float(y) - y1) * dy) / squared if squared else java_fdiv(((float(x) - x1) * dx + (float(y) - y1) * dy), squared)))))
                rx: float = float(x) - x1 - t * dx
                ry: float = float(y) - y1 - t * dy
                if rx * rx + ry * ry <= radius * radius:
                    self.pixels[y * self.stride + x] = self.color
                    self.left_field = min(self.left_field, x)
                    self.top_field = min(self.top_field, y)
                    self.right = max(self.right, (_jw if (_jw := x + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    self.bottom = max(self.bottom, (_jw if (_jw := y + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    def pixel(self, x: int, y: int) -> int:
        if x < self.left_field or x >= self.right or y < self.top_field or y >= self.bottom:
            return 0
        return self.pixels[y * self.stride + x]
    

    def snapshot(self) -> GDStrokeSurface:
        if self.width() == 0:
            return GDStrokeSurface.EMPTY
        image: GDStrokeSurface = GDStrokeSurface(self.width(), self.height())
        image.left_field = 0
        image.top_field = 0
        image.right = image.stride
        image.bottom = image.rows
        for row in range(0, image.rows):
            __import__("java.lang.System", fromlist=["System"]).System.arraycopy(self.pixels, (_jw if (_jw := (row + self.top_field) * self.stride + self.left_field) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), image.pixels, (_jw if (_jw := row * image.stride) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), image.stride)
        return image
    

    def paint(self, graphics: Graphics, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        if self.width() > 0 and self.height() > 0:
            graphics.drawRGB(self.pixels, (_jw if (_jw := self.top_field * self.stride + self.left_field) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.stride, (_jw if (_jw := x + self.left_field) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.top_field) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.width(), self.height(), True)
# from java.util.Arrays import Arrays
# from javax.microedition.lcdui.Graphics import Graphics


def _GDStrokeSurface_EMPTY() -> object:
    return GDStrokeSurface(0, 0)

lazy_static(GDStrokeSurface, "EMPTY", _GDStrokeSurface_EMPTY)

