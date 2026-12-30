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
# package org.allbinary.game.layer

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from org.allbinary.animation.Animation import Animation


@java_inherited_overloads
class GDPrimitiveDrawing(Animation):
    @java_inherited_overloads
    class Stroke(Animation):
        def _java_defaults(self):
            vars(self).setdefault("x1", 0)
            vars(self).setdefault("y1", 0)
            vars(self).setdefault("x2", 0)
            vars(self).setdefault("y2", 0)
            vars(self).setdefault("size", 0)
            vars(self).setdefault("fill", 0)
            vars(self).setdefault("outline", 0)
            vars(self).setdefault("thickness", 0)
            vars(self).setdefault("opacity", 0)
            vars(self).setdefault("circle", False)
            vars(self).setdefault("rectangle", False)
            vars(self).setdefault("outlineAlpha", 0)
            vars(self).setdefault("pixels", None)

        def _init_fields(self) -> None:
            if "x1" not in vars(self): self.x1: int = 0
            if "y1" not in vars(self): self.y1: int = 0
            if "x2" not in vars(self): self.x2: int = 0
            if "y2" not in vars(self): self.y2: int = 0
            if "size" not in vars(self): self.size: int = 0
            if "fill" not in vars(self): self.fill: int = 0
            if "outline" not in vars(self): self.outline: int = 0
            if "thickness" not in vars(self): self.thickness: int = 0
            if "opacity" not in vars(self): self.opacity: int = 0
            if "circle" not in vars(self): self.circle: bool = False
            if "rectangle" not in vars(self): self.rectangle: bool = False
            if "outlineAlpha" not in vars(self): self.outlineAlpha: int = 0
            self.pixels: list[int] = [0] * (0)

        def __init__(self) -> None:
            __class__._java_defaults(self)
            super().__init__()
            __class__._init_fields(self)
        

        def paintWithOutline(self, graphics: Graphics, ax: int, ay: int, bx: int, by: int) -> None:
            from javax.microedition.lcdui.Graphics import Graphics
            sizeRadius: float = (0 if self.rectangle else ((self.size if self.circle else float(self.size) * 0.5)))
            extent: int = (_jw if (_jw := java_d2i(math.ceil(sizeRadius)) + self.thickness) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            minX: int = min(ax, bx)
            minY: int = min(ay, by)
            maxX: int = max(ax, bx)
            maxY: int = max(ay, by)
            left: int = max(graphics.getClipX(), (_jw if (_jw := minX - extent) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            top: int = max(graphics.getClipY(), (_jw if (_jw := minY - extent) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            right: int = min(graphics.getClipX() + graphics.getClipWidth(), (_jw if (_jw := maxX + extent + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            bottom: int = min(graphics.getClipY() + graphics.getClipHeight(), (_jw if (_jw := maxY + extent + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            width: int = (_jw if (_jw := right - left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            height: int = (_jw if (_jw := bottom - top) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if width <= 0 or height <= 0:
                return
            if len(self.pixels) < (_jw if (_jw := width * height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                self.pixels = [0] * (((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            inside: int = (0 if self.fill < 0 else (((((self.opacity) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (self.fill & 0xffffff))
            outside: int = (0 if self.outline < 0 else (((((self.outlineAlpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (self.outline & 0xffffff))
            dx: float = float((_jw if (_jw := bx - ax) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            dy: float = float((_jw if (_jw := by - ay) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            length: float = dx * dx + dy * dy
            edge: float = sizeRadius + float(self.thickness)
            index: int = 0
            for row in range(top, bottom):
                for col in range(left, right):
                    if self.rectangle:
                        distance: int = max(max((_jw if (_jw := minX - col) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := col - maxX + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), max((_jw if (_jw := minY - row) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := row - maxY + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                        self.pixels[((index := index + 1) - 1 if index < 1073741823 else ((index := index + 1) - 1 if index != 2147483647 else (index := -2147483648) + 4294967295))] = (inside if distance <= 0 else (outside if distance <= self.thickness else 0))
                    else:
                        s: float = (0 if length == 0.0 else java_fmin(1, java_fmax(0, ((float(((_jw if (_jw := col - ax) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * dx + float(((_jw if (_jw := row - ay) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * dy) / length if length else java_fdiv((float(((_jw if (_jw := col - ax) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * dx + float(((_jw if (_jw := row - ay) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * dy), length)))))
                        x: float = float((_jw if (_jw := col - ax) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - s * dx
                        y: float = float((_jw if (_jw := row - ay) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - s * dy
                        square: float = x * x + y * y
                        self.pixels[((index := index + 1) - 1 if index < 1073741823 else ((index := index + 1) - 1 if index != 2147483647 else (index := -2147483648) + 4294967295))] = (inside if square <= sizeRadius * sizeRadius else (outside if square <= edge * edge else 0))
            graphics.drawRGB(self.pixels, 0, width, left, top, width, height, True)
        

        def paintFill(self, graphics: Graphics, ax: int, ay: int, bx: int, by: int) -> None:
            from javax.microedition.lcdui.Graphics import Graphics
            if self.opacity == 0 or self.fill < 0:
                return
            radius: int = (self.size if self.circle else java_idiv(((_jw if (_jw := self.size + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2))
            left: int = max(graphics.getClipX(), (_jw if (_jw := min(ax, bx) - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            top: int = max(graphics.getClipY(), (_jw if (_jw := min(ay, by) - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            right: int = min(graphics.getClipX() + graphics.getClipWidth(), (_jw if (_jw := max(ax, bx) + radius + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            bottom: int = min(graphics.getClipY() + graphics.getClipHeight(), (_jw if (_jw := max(ay, by) + radius + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            width: int = (_jw if (_jw := right - left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            height: int = (_jw if (_jw := bottom - top) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if width <= 0 or height <= 0:
                return
            if len(self.pixels) < (_jw if (_jw := width * height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                self.pixels = [0] * (((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            Arrays.fill(self.pixels, 0, (_jw if (_jw := width * height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
            self.raster(self.pixels, left, top, width, height, (_jw if (_jw := ax - self.x1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := ay - self.y1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            graphics.drawRGB(self.pixels, 0, width, left, top, width, height, True)
        

        def raster(self, buffer: list[int], minX: int, minY: int, width: int, height: int, originX: int, originY: int) -> None:
            if self.opacity == 0 or self.fill < 0:
                return
            ax: int = (_jw if (_jw := originX + self.x1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            ay: int = (_jw if (_jw := originY + self.y1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            bx: int = (ax if self.circle else (_jw if (_jw := originX + self.x2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            by: int = (ay if self.circle else (_jw if (_jw := originY + self.y2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            radius: int = (self.size if self.circle else java_idiv(((_jw if (_jw := self.size + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2))
            left: int = max(minX, (_jw if (_jw := min(ax, bx) - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            top: int = max(minY, (_jw if (_jw := min(ay, by) - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            right: int = min((_jw if (_jw := minX + width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := max(ax, bx) + radius + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            bottom: int = min((_jw if (_jw := minY + height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := max(ay, by) + radius + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            color: int = (((((self.opacity) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (self.fill & 0xffffff)
            dx: float = float((_jw if (_jw := bx - ax) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            dy: float = float((_jw if (_jw := by - ay) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            length: float = dx * dx + dy * dy
            extent: float = (self.size if self.circle else float(self.size) * 0.5)
            for row in range(top, bottom):
                index: int = (_jw if (_jw := (row - minY) * width + left - minX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                for col in range(left, right):
                    t: float = (0 if length == 0.0 else java_fmax(0, java_fmin(1, ((float(((_jw if (_jw := col - ax) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * dx + float(((_jw if (_jw := row - ay) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * dy) / length if length else java_fdiv((float(((_jw if (_jw := col - ax) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * dx + float(((_jw if (_jw := row - ay) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * dy), length)))))
                    x: float = float((_jw if (_jw := col - ax) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - t * dx
                    y: float = float((_jw if (_jw := row - ay) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - t * dy
                    if x * x + y * y <= extent * extent:
                        buffer[index] = GDPrimitiveDrawing.over(color, buffer[index])
                    index = index + 1 if index != 2147483647 else -2147483648
        

        def paintXY(self, graphics: Graphics, x: int, y: int) -> None:
            from javax.microedition.lcdui.Graphics import Graphics
            ax: int = (_jw if (_jw := x + self.x1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            ay: int = (_jw if (_jw := y + self.y1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if self.rectangle or self.outlineAlpha < 255:
                self.paintWithOutline(graphics, ax, ay, (ax if self.circle else (_jw if (_jw := x + self.x2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), (ay if self.circle else (_jw if (_jw := y + self.y2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                return
            if self.opacity < 255:
                self.paintFill(graphics, ax, ay, (ax if self.circle else (_jw if (_jw := x + self.x2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), (ay if self.circle else (_jw if (_jw := y + self.y2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            if self.circle:
                if self.fill >= 0 and self.opacity == 255:
                    graphics.setColor((0xff000000 - 0x100000000) | self.fill)
                    graphics.fillArc((_jw if (_jw := ax - self.size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := ay - self.size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := 2 * self.size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := 2 * self.size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, 360)
                if self.outline >= 0:
                    graphics.setColor((0xff000000 - 0x100000000) | self.outline)
                    for i in range(0, self.thickness):
                        radius: int = (_jw if (_jw := self.size + i) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        graphics.drawArc((_jw if (_jw := ax - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := ay - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := 2 * radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := 2 * radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, 360)
                return
            bx: int = (_jw if (_jw := x + self.x2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            by: int = (_jw if (_jw := y + self.y2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            horizontal: bool = abs((_jw if (_jw := bx - ax) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= abs((_jw if (_jw := by - ay) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            first: int = (_jw if (_jw := -java_idiv(self.size, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            for index in range((_jw if (_jw := -self.thickness) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := self.size + self.thickness) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                if index >= 0 and index < self.size and self.opacity < 255:
                    continue
                color: int = (self.outline if index < 0 or index >= self.size else self.fill)
                if color < 0:
                    continue
                graphics.setColor((0xff000000 - 0x100000000) | color)
                dx: int = (0 if horizontal else (_jw if (_jw := first + index) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                dy: int = ((_jw if (_jw := first + index) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if horizontal else 0)
                graphics.drawLine((_jw if (_jw := ax + dx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := ay + dy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := bx + dx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := by + dy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    # A filled strip between two sampled curves sharing ascending horizontal coordinates. 
    @java_inherited_overloads
    class Band(Animation):
        def _java_defaults(self):
            vars(self).setdefault("x", None)
            vars(self).setdefault("upper", None)
            vars(self).setdefault("lower", None)
            vars(self).setdefault("fill", 0)
            vars(self).setdefault("outline", 0)
            vars(self).setdefault("thickness", 0)

        def _init_fields(self) -> None:
            if "x" not in vars(self): self.x: list[int] = None
            if "upper" not in vars(self): self.upper: list[int] = None
            if "lower" not in vars(self): self.lower: list[int] = None
            if "fill" not in vars(self): self.fill: int = 0
            if "outline" not in vars(self): self.outline: int = 0
            if "thickness" not in vars(self): self.thickness: int = 0
        

        def __init__(self, x: list[int], upper: list[int], lower: list[int], painter: GDPrimitiveDrawing) -> None:
            __class__._java_defaults(self)
            super().__init__()
            __class__._init_fields(self)
            self.x = x
            self.upper = upper
            self.lower = lower
            self.fill = (painter.fill if painter.filled and painter.fillOpacity > 0 else -1)
            self.outline = (painter.outline if painter.outlineOpacity > 0 else -1)
            self.thickness = painter.outlineSize
        

        def paintXY(self, graphics: Graphics, left: int, top: int) -> None:
            from javax.microedition.lcdui.Graphics import Graphics
            if self.fill >= 0:
                graphics.setColor((0xff000000 - 0x100000000) | self.fill)
                min: int = graphics.getClipX() - left
                max: int = min + graphics.getClipWidth()
                for i in range(1, len(self.x)):
                    start: int = self.x[i - 1]
                    width: int = (_jw if (_jw := self.x[i] - start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    end: int = __import__("builtins").min(max, self.x[i])
                    for column in range(__import__("builtins").max(min, start), end):
                        fraction: float = java_fdiv(float(((_jw if (_jw := column - start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), float(width))
                        a: int = (_jw if (_jw := self.upper[i - 1] + (_jw if (_jw := java_round(fraction * float(((_jw if (_jw := self.upper[i] - self.upper[i - 1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        b: int = (_jw if (_jw := self.lower[i - 1] + (_jw if (_jw := java_round(fraction * float(((_jw if (_jw := self.lower[i] - self.lower[i - 1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        graphics.drawLine((_jw if (_jw := left + column) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + a) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := left + column) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + b) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if self.outline < 0:
                return
            graphics.setColor((0xff000000 - 0x100000000) | self.outline)
            for offset in range(0, self.thickness):
                for i in range(1, len(self.x)):
                    graphics.drawLine((_jw if (_jw := left + self.x[i - 1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + self.upper[i - 1] - offset) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := left + self.x[i]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + self.upper[i] - offset) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    graphics.drawLine((_jw if (_jw := left + self.x[i - 1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + self.lower[i - 1] + offset) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := left + self.x[i]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + self.lower[i] + offset) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                last: int = (_jw if (_jw := len(self.x) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                graphics.drawLine((_jw if (_jw := left + self.x[last] + offset) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + self.upper[last]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := left + self.x[last] + offset) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + self.lower[last]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    def _java_defaults(self):
        vars(self).setdefault("logUtil", None)
        vars(self).setdefault("animationListArray", None)
        vars(self).setdefault("circularIndexUtil", None)
        vars(self).setdefault("colorAnimationInUseList", None)
        vars(self).setdefault("colorAnimationCacheList", None)
        vars(self).setdefault("aRetangleFilledAnimationInUseList", None)
        vars(self).setdefault("aRetangleFilledAnimationCacheList", None)
        vars(self).setdefault("animationList", None)
        vars(self).setdefault("composite", None)
        vars(self).setdefault("fill", 0)
        vars(self).setdefault("outline", 0)
        vars(self).setdefault("clearBetweenFrames", False)
        vars(self).setdefault("strokes", None)
        vars(self).setdefault("strokeIndex", 0)
        vars(self).setdefault("nextStroke", 0)
        vars(self).setdefault("absolute", False)
        vars(self).setdefault("filled", False)
        vars(self).setdefault("fillOpacity", 0)
        vars(self).setdefault("outlineSize", 0)
        vars(self).setdefault("outlineOpacity", 0)

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        from org.allbinary.util.CircularIndexUtil import CircularIndexUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.animationListArray: list[BasicArrayList] = [BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD()]
        self.circularIndexUtil: CircularIndexUtil = CircularIndexUtil.createInstance(len(self.animationListArray))
        self.colorAnimationInUseList: BasicArrayList = BasicArrayListD()
        self.colorAnimationCacheList: BasicArrayList = BasicArrayListD()
        self.aRetangleFilledAnimationInUseList: BasicArrayList = BasicArrayListD()
        self.aRetangleFilledAnimationCacheList: BasicArrayList = BasicArrayListD()
        self.animationList: BasicArrayList = self.animationListArray[len(self.animationListArray) - 1]
        self.composite: list[int] = [0] * (0)
        self.fill: int = 0xffffff
        if "outline" not in vars(self): self.outline: int = 0
        self.clearBetweenFrames: bool = True
        self.strokes: ArrayList[Stroke] = ArrayList()
        if "strokeIndex" not in vars(self): self.strokeIndex: int = 0
        if "nextStroke" not in vars(self): self.nextStroke: int = 0
        if "absolute" not in vars(self): self.absolute: bool = False
        self.filled: bool = True
        self.fillOpacity: int = 255
        self.outlineSize: int = 1
        self.outlineOpacity: int = 255

    def __init__(self) -> None:
        __class__._java_defaults(self)
        super().__init__()
        __class__._init_fields(self)
    

    @staticmethod
    def over(foreground: int, background: int) -> int:
        front: int = (_jw if (_jw := ((foreground) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        back: int = java_idiv((_jw if (_jw := ((_jw if (_jw := ((background) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * (255 - front)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255)
        if back == 0:
            return foreground
        alpha: int = (_jw if (_jw := front + back) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        result: int = ((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)
        for shift in range(0, 16 + 1, 8):
            channel: int = java_idiv(((_jw if (_jw := (int(foreground) >> (int(shift) & 31) & 255) * front + (int(background) >> (int(shift) & 31) & 255) * back) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), alpha)
            result |= ((((channel) << ((shift) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)
        return result
    

    def paintStrokes(self, graphics: Graphics, list_: BasicArrayList, start: int, x: int, y: int) -> int:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.util.BasicArrayList import BasicArrayList
        end: int = start
        left: int = 2147483647
        top: int = 2147483647
        right: int = -2147483648
        bottom: int = -2147483648
        while end < list_.size() and isinstance(list_.get(end), GDPrimitiveDrawing.Stroke):
            stroke: Stroke = list_.get(end)
            if stroke.rectangle or stroke.outlineAlpha < 255 or (stroke.opacity == 255 and self.clearBetweenFrames) or stroke.thickness > 0 or stroke.fill < 0:
                break
            radius: int = (stroke.size if stroke.circle else java_idiv(((_jw if (_jw := stroke.size + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2))
            bx: int = (stroke.x1 if stroke.circle else stroke.x2)
            by: int = (stroke.y1 if stroke.circle else stroke.y2)
            left = min(left, (_jw if (_jw := x + min(stroke.x1, bx) - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            right = max(right, (_jw if (_jw := x + max(stroke.x1, bx) + radius + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            top = min(top, (_jw if (_jw := y + min(stroke.y1, by) - radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            bottom = max(bottom, (_jw if (_jw := y + max(stroke.y1, by) + radius + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            end = end + 1 if end != 2147483647 else -2147483648
        if end <= (_jw if (_jw := start + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            return start
        left = max(left, graphics.getClipX())
        top = max(top, graphics.getClipY())
        right = min(right, graphics.getClipX() + graphics.getClipWidth())
        bottom = min(bottom, graphics.getClipY() + graphics.getClipHeight())
        width: int = (_jw if (_jw := right - left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        height: int = (_jw if (_jw := bottom - top) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if width <= 0 or height <= 0:
            return end
        if len(self.composite) < (_jw if (_jw := width * height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            self.composite = [0] * (((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        Arrays.fill(self.composite, 0, (_jw if (_jw := width * height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        for i in range(start, end):
            stroke: Stroke = list_.get(i)
            stroke.raster(self.composite, left, top, width, height, x, y)
        graphics.drawRGB(self.composite, 0, width, left, top, width, height, True)
        return end
    

    def drawBand(self, x: list[int], upper: list[int], lower: list[int]) -> None:
        if len(x) < 2 or len(x) != len(upper) or len(x) != len(lower):
            return
        self.animationListArray[self.circularIndexUtil.getIndex()].add(GDPrimitiveDrawing.Band(x, upper, lower, self))
    

    def clearShapes(self) -> None:
        self.animationListArray[self.circularIndexUtil.getIndex()].clear()
        self.strokeIndex = self.nextStroke
    

    def rectangle(self, x: int, y: int, x2: int, y2: int) -> None:
        self.draw(False, x, y, x2, y2, 1)
        self.strokes.get((_jw if (_jw := self.strokeIndex - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).rectangle = True
    

    def color(self, changeFill: bool, value: int) -> None:
        if changeFill:
            self.fill = value
        else:
            self.outline = value
    

    def draw(self, circle: bool, x: int, y: int, endX: int, endY: int, size: int) -> None:
        while self.strokes.size() <= self.strokeIndex:
            self.strokes.add(GDPrimitiveDrawing.Stroke())
        stroke: Stroke = self.strokes.get(self.strokeIndex)
        self.strokeIndex = self.strokeIndex + 2 if self.strokeIndex <= 2147483645 else self.strokeIndex - 4294967294
        stroke.circle = circle
        stroke.rectangle = False
        stroke.outlineAlpha = self.outlineOpacity
        stroke.x1 = x
        stroke.y1 = y
        stroke.x2 = endX
        stroke.y2 = endY
        stroke.size = max(1, size)
        stroke.fill = (self.fill if self.filled else -1)
        stroke.opacity = self.fillOpacity
        stroke.outline = self.outline
        stroke.thickness = self.outlineSize
        self.animationListArray[self.circularIndexUtil.getIndex()].add(stroke)
    

    def nextFrame(self) -> None:
        if not (self.clearBetweenFrames):
            self.animationList = self.animationListArray[self.circularIndexUtil.getIndex()]
            return
        self.nextStroke ^= 1
        self.strokeIndex = self.nextStroke
        self.animationList = self.animationListArray[self.circularIndexUtil.getIndex()]
        self.circularIndexUtil.next()
        self.animationListArray[self.circularIndexUtil.getIndex()].clear()
        self.colorAnimationCacheList.addAllList(self.colorAnimationInUseList)
        self.colorAnimationInUseList.clear()
        self.aRetangleFilledAnimationCacheList.addAllList(self.aRetangleFilledAnimationInUseList)
        self.aRetangleFilledAnimationInUseList.clear()
    

    def addFillColor(self, basicColor: BasicColor) -> None:
        from org.allbinary.graphics.color.BasicColor import BasicColor
        if self.colorAnimationCacheList.size() == 0:
            colorAnimation: Animation = Animation()
            colorAnimation.setBasicColorP(basicColor)
            self.animationListArray[self.circularIndexUtil.getIndex()].add(colorAnimation)
            self.colorAnimationInUseList.add(colorAnimation)
        else:
            colorAnimation: Animation = self.colorAnimationCacheList.removeAt((_jw if (_jw := self.colorAnimationCacheList.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            colorAnimation.setBasicColorP(basicColor)
            self.animationListArray[self.circularIndexUtil.getIndex()].add(colorAnimation)
            self.colorAnimationInUseList.add(colorAnimation)
    

    def addFillRectangle(self, x: int, y: int, x2: int, y2: int) -> None:
        from org.allbinary.animation.vector.ARectangleFilledAnimation import ARectangleFilledAnimation
        if self.aRetangleFilledAnimationCacheList.size() == 0:
            rectangleFilledAnimation: ARectangleFilledAnimation = ARectangleFilledAnimation()
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            rectangleFilledAnimation.setWidth((_jw if (_jw := x2 - x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            rectangleFilledAnimation.setHeight((_jw if (_jw := y2 - y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            self.animationListArray[self.circularIndexUtil.getIndex()].add(rectangleFilledAnimation)
            self.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation)
        else:
            rectangleFilledAnimation: ARectangleFilledAnimation = self.aRetangleFilledAnimationCacheList.removeAt((_jw if (_jw := self.aRetangleFilledAnimationCacheList.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            rectangleFilledAnimation.setWidth((_jw if (_jw := x2 - x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            rectangleFilledAnimation.setHeight((_jw if (_jw := y2 - y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            self.animationListArray[self.circularIndexUtil.getIndex()].add(rectangleFilledAnimation)
            self.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation)
    

    def paintXY(self, graphics: Graphics, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.util.BasicArrayList import BasicArrayList
        animationList: BasicArrayList = self.animationList
        size: int = animationList.size()
        index = 0
        while index < size:
            if isinstance(animationList.get(index), GDPrimitiveDrawing.Stroke):
                end: int = self.paintStrokes(graphics, animationList, index, x, y)
                if end > index:
                    index = (_jw if (_jw := end - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    index += 1; continue
            (animationList.get(index)).paintXY(graphics, x, y)
            index += 1
    

    def paintThreedXYZ(self, graphics: Graphics, x: int, y: int, z: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.util.BasicArrayList import BasicArrayList
        animationList: BasicArrayList = self.animationList
        size: int = animationList.size()
        animation: Animation = None
        for index in range(0, size):
            animation = animationList.get(index)
            animation.paintThreedXYZ(graphics, x, y, z)
# from java.util.ArrayList import ArrayList
# from java.util.Arrays import Arrays
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.animation.vector.ARectangleFilledAnimation import ARectangleFilledAnimation
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.util.CircularIndexUtil import CircularIndexUtil


