# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# Projects live layer positions into a fixed map or a player-relative radar. 
class GDMinimap:
    NONE: GDMinimap = None

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        self.dots: ArrayList[list[int]] = ArrayList()
        self.pixels: list[int] = [0] * (0)
        if "used" not in vars(self): self.used: int = 0
        if "count" not in vars(self): self.count: int = 0
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
        if "shiftX" not in vars(self): self.shiftX: int = 0
        if "shiftY" not in vars(self): self.shiftY: int = 0
        if "follow" not in vars(self): self.follow: bool = False
        if "round" not in vars(self): self.round: bool = False
        if "rotate" not in vars(self): self.rotate: bool = False
        if "sweep" not in vars(self): self.sweep: float = 0.0
        if "speed" not in vars(self): self.speed: float = 0.0
        if "focusX" not in vars(self): self.focusX: float = 0.0
        if "focusY" not in vars(self): self.focusY: float = 0.0
        if "angle" not in vars(self): self.angle: float = 0.0
        if "radiusX" not in vars(self): self.radiusX: float = 0.0
        if "radiusY" not in vars(self): self.radiusY: float = 0.0
        if "scaleX" not in vars(self): self.scaleX: float = 0.0
        if "scaleY" not in vars(self): self.scaleY: float = 0.0

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def begin(self, map: GDGameLayer, follow: bool, round: bool, rotate: bool, padding: float, range: float, speed: float, left: float, top: float, areaWidth: float, areaHeight: float, shiftX: int, shiftY: int, elapsed: long) -> None:
        self.used = 0
        self.width = map.gdObject.width
        self.height = map.gdObject.height
        self.shiftX = shiftX
        self.shiftY = shiftY
        self.follow = follow
        self.round = round
        self.rotate = rotate
        self.speed = speed
        self.sweep = java_frem((self.sweep + float(elapsed) * speed * 0.001), 360.0)
        self.focusX = left + areaWidth / 2.0
        self.focusY = top + areaHeight / 2.0
        self.angle = 0.0
        self.radiusX = java_fmax(1, float(self.width) / 2.0 - padding)
        self.radiusY = java_fmax(1, float(self.height) / 2.0 - padding)
        self.scaleX = java_fdiv(self.radiusX, java_fmax(1, (range if follow else areaWidth / 2.0)))
        self.scaleY = java_fdiv(self.radiusY, java_fmax(1, (range if follow else areaHeight / 2.0)))
    

    def focus(self, candidates: BasicArrayList) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        if not (self.follow) or candidates.size() == 0:
            return
        target: GDGameLayer = candidates.get(0)
        self.focusX = target.gdObject.CenterX() + self.shiftX - target.viewOriginX
        self.focusY = target.gdObject.CenterY() + self.shiftY - target.viewOriginY
        if self.rotate:
            self.angle = -target.gdObject.Angle()
    

    # throws Exception
    def mark(self, layers: BasicArrayList, color: str, shape: str, size: float, edge: bool, rotateMarker: bool) -> None:
        from org.allbinary.game.layer.GDRichText import GDRichText
        from org.allbinary.util.BasicArrayList import BasicArrayList
        rgb: int = GDRichText.rgb(color)
        cos: float = math.cos(math.radians(self.angle))
        sin: float = math.sin(math.radians(self.angle))
        i = 0
        while i < layers.size():
            layer: GDGameLayer = layers.get(i)
            if java_predicate(layer, "isDestroyed"):
                i += 1; continue
            dx: float = layer.gdObject.CenterX() + self.shiftX - layer.viewOriginX - self.focusX
            dy: float = layer.gdObject.CenterY() + self.shiftY - layer.viewOriginY - self.focusY
            x: float = (dx * cos - dy * sin) * self.scaleX
            y: float = (dy * cos + dx * sin) * self.scaleY
            distance: float = (math.hypot((x / self.radiusX if self.radiusX else java_fdiv(x, self.radiusX)), (y / self.radiusY if self.radiusY else java_fdiv(y, self.radiusY))) if self.round else java_fmax(abs((x / self.radiusX if self.radiusX else java_fdiv(x, self.radiusX))), abs((y / self.radiusY if self.radiusY else java_fdiv(y, self.radiusY)))))
            if distance > 1.0:
                if not (edge):
                    i += 1; continue
                x /= distance
                y /= distance
            if self.used == self.dots.size():
                self.dots.add([0] * (6))
            dot: list[int] = self.dots.get((setattr(self, "used", _jo0 + 1 if (_jo0 := self.used) < 1073741823 else (_jo0 + 1 if _jo0 != 2147483647 else -2147483648)) or _jo0))
            dot[0] = (_jw if (_jw := java_round(x)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            dot[1] = (_jw if (_jw := java_round(y)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            dot[2] = rgb
            dot[3] = max(1, (_jw if (_jw := java_round(size / 2.0)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            dot[4] = (4 if java_equals("Square", shape) else (3 if java_equals("Triangle", shape) else (10 if java_equals("Star", shape) else (8 if java_equals("Diamond", shape) else 0))))
            dot[5] = java_d2i(self.angle) + ((layer.gdObject.Angle() if rotateMarker else 0))
            i += 1
    

    def finish(self) -> None:
        self.count = self.used
    

    def line(self, x1: int, y1: int, x2: int, y2: int, rgb: int) -> None:
        length: int = max(1, max(abs((_jw if (_jw := x2 - x1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), abs((_jw if (_jw := y2 - y1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
        for i in range(0, length + 1):
            x: int = (_jw if (_jw := x1 + java_round((float(((_jw if (_jw := x2 - x1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * float(i) / float(length) if float(length) else java_fdiv(float(((_jw if (_jw := x2 - x1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * float(i), float(length))), 32)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            y: int = (_jw if (_jw := y1 + java_round((float(((_jw if (_jw := y2 - y1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * float(i) / float(length) if float(length) else java_fdiv(float(((_jw if (_jw := y2 - y1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * float(i), float(length))), 32)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if x >= 0 and x < self.width and y >= 0 and y < self.height:
                self.pixels[y * self.width + x] = (0xff000000 - 0x100000000) | rgb
    

    def paint(self, graphics: Graphics, left: int, top: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        if self.width <= 0 or self.height <= 0:
            return
        if len(self.pixels) != (_jw if (_jw := self.width * self.height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            self.pixels = [0] * (((((self.width * self.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        else:
            Arrays.fill(self.pixels, 0)
        cx: int = java_idiv(self.width, 2)
        cy: int = java_idiv(self.height, 2)
        if self.speed != 0.0:
            self.line(cx, cy, (_jw if (_jw := cx + java_d2i((self.radiusX * math.cos(math.radians(self.sweep))))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := cy + java_d2i((self.radiusY * math.sin(math.radians(self.sweep))))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x55bb99)
        for i in range(0, self.count):
            dot: list[int] = self.dots.get(i)
            x: int = (_jw if (_jw := cx + dot[0]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            y: int = (_jw if (_jw := cy + dot[1]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            r: int = dot[3]
            if dot[4] == 0 or dot[4] == 4:
                for row in range((_jw if (_jw := -r) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), r + 1):
                    extent: int = (r if dot[4] == 4 else java_d2i(math.sqrt((_jw if (_jw := r * r - row * row) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                    self.line((_jw if (_jw := x - extent) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + row) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := x + extent) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + row) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), dot[2])
            else:
                sides: int = (4 if dot[4] == 8 else dot[4])
                previousX: int = x
                previousY: int = y
                for point in range(0, sides + 1):
                    angle: float = math.radians(float(dot[5]) + (float(point) * 360.0 / float(sides) if float(sides) else java_fdiv(float(point) * 360.0, float(sides))))
                    radius: int = (java_idiv(r, 2) if sides == 10 and (point % 2 if point >= 0 else -(-point % 2)) == 1 else r)
                    nextX: int = (_jw if (_jw := x + (_jw if (_jw := java_round(float(radius) * math.cos(angle))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    nextY: int = (_jw if (_jw := y + (_jw if (_jw := java_round(float(radius) * math.sin(angle))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if point > 0:
                        self.line(previousX, previousY, nextX, nextY, dot[2])
                    previousX = nextX
                    previousY = nextY
        graphics.drawRGB(self.pixels, 0, self.width, left, top, self.width, self.height, True)
# from java.util.ArrayList import ArrayList
# from java.util.Arrays import Arrays
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.util.BasicArrayList import BasicArrayList


def _GDMinimap_NONE() -> object:
    return GDMinimap()

lazy_static(GDMinimap, "NONE", _GDMinimap_NONE)

