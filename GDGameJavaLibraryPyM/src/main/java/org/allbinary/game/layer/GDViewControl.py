# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# Screen controls and outline for a primitive drawing object. 
class GDViewControl:
    EMPTY: GDViewControl = None

    def _init_fields(self) -> None:
        if "width" not in vars(self): self.width: int = 0
        if "size" not in vars(self): self.size: int = 0
        if "color" not in vars(self): self.color: int = 0
        if "trackHeight" not in vars(self): self.trackHeight: int = 0
        if "low" not in vars(self): self.low: float = 0.0
        if "high" not in vars(self): self.high: float = 0.0
        if "spacing" not in vars(self): self.spacing: float = 0.0
        if "value_field" not in vars(self): self.value_field: float = 0.0
        if "checkbox_field" not in vars(self): self.checkbox_field: bool = False
        if "checked_field" not in vars(self): self.checked_field: bool = False
        if "readOnly" not in vars(self): self.readOnly: bool = False
        if "topAligned" not in vars(self): self.topAligned: bool = False
        if "border" not in vars(self): self.border: bool = False
        if "left" not in vars(self): self.left: int = 0
        if "top" not in vars(self): self.top: int = 0
        if "right" not in vars(self): self.right: int = 0
        if "bottom" not in vars(self): self.bottom: int = 0
        if "outline" not in vars(self): self.outline: int = 0
        self.thickness: int = 1
        if "drawBorder" not in vars(self): self.drawBorder: bool = False
        self.pixels: list[int] = [0] * (0)
        if "lineColor" not in vars(self): self.lineColor: int = 0
        self.filledWidth: int = -1

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def meter(self, width: int, height: int, maximum: float, value: float) -> None:
        if width < 1 or height < 1 or width > 4096 or height > 4096 or (_jw if (_jw := width * height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > 4194304:
            raise ValueError("Invalid continuous bar dimensions")
        self.slider(width, height, 1, 0x1877d3, 0.0, maximum, 0.0, value)
        self.readOnly = True
        self.topAligned = True
    

    def maximum(self) -> float:
        return self.high
    

    def isMeter(self) -> bool:
        return self.topAligned
    

    def parseColor(self, tint: str) -> int:
        from org.allbinary.game.layer.GDRichText import GDRichText
        return GDRichText.rgb(tint.replace(" ", ""))
    

    def slider(self, length: int, height: int, thumb: int, tint: int, minimum: float, maximum: float, interval: float, initial: float) -> None:
        self.width = max(1, length)
        self.trackHeight = max(1, height)
        self.size = max(1, thumb)
        self.color = tint
        self.low = minimum
        self.high = maximum
        self.spacing = interval
        self.setValue(initial)
    

    def checkbox(self, side: int, tint: int, initial: bool) -> None:
        self.checkbox_field = True
        self.color = tint
        self.size = side
        self.checked_field = initial
    

    def setChecked(self, value: bool) -> None:
        self.checked_field = value
    

    def setReadOnly(self, readOnly: bool) -> None:
        self.readOnly = readOnly
    

    def checked(self) -> bool:
        return self.checked_field
    

    def setValue(self, next: float) -> None:
        self.value_field = java_fmin(self.high, java_fmax(self.low, next))
    

    def setMaximum(self, maximum: float) -> None:
        self.high = java_fmax(self.low, maximum)
        self.setValue(self.value_field)
    

    def value(self) -> float:
        return self.value_field
    

    def contains(self, x: int, y: int) -> bool:
        if self.readOnly:
            return False
        if self.checkbox_field:
            return x >= 0 and y >= 0 and x < self.size and y < self.size
        return not (self.border) and x >= java_idiv((_jw if (_jw := -self.size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 2) and x <= (_jw if (_jw := self.width + java_idiv(self.size, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and (y if y == -2147483648 else abs(y)) <= self.size
    

    def input(self, x: int, press: bool) -> None:
        if self.readOnly:
            return
        if self.checkbox_field:
            if press:
                self.checked_field = not (self.checked_field)
            return
        offset: float = (float(x) * (self.high - self.low) / float(self.width) if float(self.width) else java_fdiv(float(x) * (self.high - self.low), float(self.width)))
        if self.spacing > 0.0:
            ticks: int = java_round((offset / self.spacing if self.spacing else java_fdiv(offset, self.spacing)))
            inverse: float = (1.0 / self.spacing if self.spacing else java_fdiv(1.0, self.spacing))
            self.setValue(self.low + (((float(ticks) / inverse if inverse else java_fdiv(float(ticks), inverse)) if inverse == math.rint(inverse) else float(ticks) * self.spacing)))
        else:
            self.setValue(self.low + offset)
    

    def rectangle(self, x1: int, y1: int, x2: int, y2: int, tint: int) -> None:
        self.border = True
        self.drawBorder = True
        self.left = x1
        self.top = y1
        self.right = x2
        self.bottom = y2
        self.color = tint
    

    def beginFrame(self) -> None:
        self.drawBorder = False
    

    def paintMeter(self, graphics: Graphics, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        filled: int = ((_jw if (_jw := java_round(java_fdiv(float(self.width) * (self.value_field - self.low), (self.high - self.low)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if self.high > self.low else 0)
        length: int = (_jw if (_jw := self.width * self.trackHeight) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if length != len(self.pixels) or filled != self.filledWidth or self.lineColor != self.color:
            if len(self.pixels) != length:
                self.pixels = [0] * (length)
            self.lineColor = self.color
            self.filledWidth = filled
            paint: int = (0xff000000 - 0x100000000) | self.color
            for column in range(0, self.width):
                self.pixels[column] = (paint if column < filled else 0x609ba9b8)
            for offset in range(self.width, length, self.width):
                __import__("java.lang.System", fromlist=["System"]).System.arraycopy(self.pixels, 0, self.pixels, offset, self.width)
        graphics.drawRGB(self.pixels, 0, self.width, x, (y if self.topAligned else (_jw if (_jw := y - java_idiv(self.trackHeight, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), self.width, self.trackHeight, True)
    

    def edge(self, graphics: Graphics, x: int, y: int, width: int, height: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        left: int = max(x, graphics.getClipX())
        top: int = max(y, graphics.getClipY())
        right: int = min((_jw if (_jw := x + width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), graphics.getClipX() + graphics.getClipWidth())
        bottom: int = min((_jw if (_jw := y + height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), graphics.getClipY() + graphics.getClipHeight())
        if left >= right or top >= bottom:
            return
        length: int = (_jw if (_jw := (right - left) * (bottom - top)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if length > len(self.pixels) or self.lineColor != self.color:
            self.pixels = [0] * (length)
            self.lineColor = self.color
            Arrays.fill(self.pixels, (0xff000000 - 0x100000000) | self.color)
        graphics.drawRGB(self.pixels, 0, (_jw if (_jw := right - left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), left, top, (_jw if (_jw := right - left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := bottom - top) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), True)
    

    def paint(self, graphics: Graphics, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        if self.border:
            if self.drawBorder:
                width: int = (_jw if (_jw := self.right - self.left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                height: int = (_jw if (_jw := self.bottom - self.top) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                self.edge(graphics, (_jw if (_jw := x + self.left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.top) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, self.thickness)
                self.edge(graphics, (_jw if (_jw := x + self.left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.bottom - self.thickness) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, self.thickness)
                self.edge(graphics, (_jw if (_jw := x + self.left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.top) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.thickness, height)
                self.edge(graphics, (_jw if (_jw := x + self.right - self.thickness) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + self.top) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.thickness, height)
            return
        if self.readOnly and not (self.checkbox_field) and (self.topAligned or self.trackHeight >= self.size):
            self.paintMeter(graphics, x, y)
            return
        radius: int = java_idiv(self.size, 2)
        width: int = (self.size if self.checkbox_field else (_jw if (_jw := self.width + self.size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if width <= 0 or self.size <= 0:
            return
        if len(self.pixels) != (_jw if (_jw := width * self.size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            self.pixels = [0] * (((((width * self.size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        thumb: int = (_jw if (_jw := radius + (((_jw if (_jw := java_round(java_fdiv(float(self.width) * (self.value_field - self.low), (self.high - self.low)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if self.high > self.low else 0))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        ink: int = (0xff000000 - 0x100000000) | self.color
        for row in range(0, self.size):
            for column in range(0, width):
                pixel: int = 0
                if self.checkbox_field:
                    edge: bool = row < 2 or column < 2 or row >= (_jw if (_jw := self.size - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) or column >= (_jw if (_jw := self.size - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    tick: bool = abs((_jw if (_jw := row + abs((_jw if (_jw := column - java_idiv(self.size, 3)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - java_idiv((_jw if (_jw := self.size * 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 3)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1 and column >= java_idiv(self.size, 6) and column < java_idiv((_jw if (_jw := self.size * 5) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 6)
                    pixel = (ink if edge or (self.checked_field and not (tick)) else (0xffffffff - 0x100000000))
                else:
                    dx: int = (_jw if (_jw := column - thumb) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    dy: int = (_jw if (_jw := row - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if (_jw if (_jw := dx * dx + dy * dy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= (_jw if (_jw := radius * radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                        pixel = ink
                    elif column >= radius and column < (_jw if (_jw := width - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and row >= (_jw if (_jw := radius - java_idiv(self.trackHeight, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and row < (_jw if (_jw := radius - java_idiv(self.trackHeight, 2) + self.trackHeight) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                        pixel = (ink if column < thumb else (0xff9ba9b8 - 0x100000000))
                self.pixels[row * width + column] = pixel
        graphics.drawRGB(self.pixels, 0, width, (x if self.checkbox_field else (_jw if (_jw := x - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), (y if self.checkbox_field else (_jw if (_jw := y - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), width, self.size, True)
# from java.util.Arrays import Arrays
# from javax.microedition.lcdui.Graphics import Graphics


def _GDViewControl_EMPTY() -> object:
    return GDViewControl()

lazy_static(GDViewControl, "EMPTY", _GDViewControl_EMPTY)

