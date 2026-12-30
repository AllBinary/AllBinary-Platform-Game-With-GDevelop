# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
class GDAbilityBar:
    EMPTY: GDAbilityBar = None
    class Slot:

        def _init_fields(self) -> None:
            self.id: str = ""
            self.name: str = ""
            self.key: str = ""
            if "icon" not in vars(self): self.icon: int = 0
            if "interval" not in vars(self): self.interval: int = 0
            if "deadline" not in vars(self): self.deadline: int = 0
            if "maximum" not in vars(self): self.maximum: int = 0
            if "charges" not in vars(self): self.charges: int = 0
            if "locked" not in vars(self): self.locked: bool = False
            if "highlighted" not in vars(self): self.highlighted: bool = False
            if "triggered" not in vars(self): self.triggered: bool = False
            if "held" not in vars(self): self.held: bool = False

        def __init__(self) -> None:
            __class__._init_fields(self)
        

        def reset(self) -> None:
            self.deadline = 0
            self.charges = self.maximum
        

        def advance(self, now: long) -> None:
            self.triggered = False
            if self.deadline == 0 or self.deadline > now:
                return
            if self.maximum > 0 and self.charges < self.maximum:
                self.charges = self.charges + 1 if self.charges != 2147483647 else -2147483648
            self.deadline = ((_jw if (_jw := now + self.interval) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000) if self.charges < self.maximum else 0)
        

        def trigger(self, now: long) -> None:
            if self.locked or self.triggered or ((self.deadline > now if self.maximum == 0 else self.charges == 0)):
                return
            if self.maximum > 0:
                self.charges = self.charges - 1 if self.charges != -2147483648 else 2147483647
            if self.interval > 0 and self.deadline == 0:
                self.deadline = (_jw if (_jw := now + self.interval) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)
            self.triggered = True

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        self.slots: ArrayList[Slot] = ArrayList()
        self.icons: ArrayList[str] = ArrayList()
        if "startX" not in vars(self): self.startX: int = 0
        if "startY" not in vars(self): self.startY: int = 0
        if "stepX" not in vars(self): self.stepX: int = 0
        if "stepY" not in vars(self): self.stepY: int = 0
        if "size" not in vars(self): self.size: int = 0
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
        if "stride" not in vars(self): self.stride: int = 0
        self.pixels: list[int] = [0] * (0)
        if "useKeys" not in vars(self): self.useKeys: bool = False
        if "time" not in vars(self): self.time: int = 0

    def __init__(self, *args) -> None:
        if len(args) == 0:
            __class__._constructor0(self, *args)
        elif len(args) == 10:
            __class__._constructor10(self, *args)
    

    def _constructor0(self) -> None:
        __class__._init_fields(self)
    

    def _constructor10(self, atlas: str, names: str, width: int, height: int, x: int, y: int, size: int, spacing: int, vertical: bool, keys: bool) -> None:
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        from javax.microedition.lcdui.Image import Image
        __class__._init_fields(self)
        self.width = width
        self.height = height
        self.startX = x
        self.startY = y
        self.size = size
        self.stepX = (0 if vertical else (_jw if (_jw := size + spacing) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        self.stepY = ((_jw if (_jw := size + spacing) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if vertical else 0)
        self.useKeys = keys
        for icon in java_split(names, ","):
            self.icons.add(icon)
        image: Image = GDWorldImage.load(atlas)
        self.stride = image.getWidth()
        self.pixels = [0] * (self.stride * image.getHeight())
        image.getRGB(self.pixels, 0, self.stride, 0, 0, self.stride, image.getHeight())
    

    def slot(self, id: str) -> Slot:
        for slot in self.slots:
            if java_equals(slot.id, id):
                return slot
        raise ValueError("Unknown ability " + (id if id is not None else "null"))
    

    def add(self, id: str, name: str, icon: str, key: str, seconds: float, maximum: int) -> None:
        if self is GDAbilityBar.EMPTY:
            raise RuntimeError("Uninitialized ability bar")
        found: bool = False
        for existing in self.slots:
            if java_equals(existing.id, id):
                found = True
                break
        slot: Slot = (self.slot(id) if found else GDAbilityBar.Slot())
        slot.id = id
        slot.name = name
        slot.key = key
        slot.icon = self.icons.indexOf(icon)
        if slot.icon < 0:
            raise ValueError("Missing ability icon " + (icon if icon is not None else "null"))
        slot.interval = max(0, java_round(seconds * 1000.0))
        slot.maximum = max(0, maximum)
        slot.reset()
        if not (found):
            self.slots.add(slot)
    

    def reset(self) -> None:
        for item in self.slots:
            item.reset()
    

    def lock(self, id: str, locked: bool) -> None:
        self.slot(id).locked = locked
    

    def highlight(self, id: str, active: bool) -> None:
        self.slot(id).highlighted = active
    

    def triggered(self, id: str) -> bool:
        return self.slot(id).triggered
    

    def locked(self, id: str) -> bool:
        return self.slot(id).locked
    

    def charges(self, id: str) -> int:
        return self.slot(id).charges
    

    def count(self) -> int:
        return self.slots.size()
    

    def key(self, index: int) -> str:
        return self.slots.get(index).key
    

    def keys(self) -> bool:
        return self.useKeys
    

    def remaining(self, id: str) -> int:
        return max(0, (_jw if (_jw := self.slot(id).deadline - self.time) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000))
    

    def begin(self, now: long) -> None:
        self.time = now
        for item in self.slots:
            item.advance(now)
    

    def input(self, index: int, held: bool, pressed: bool) -> None:
        slot: Slot = self.slots.get(index)
        if pressed or (held and not (slot.held)):
            slot.trigger(self.time)
        slot.held = held
    

    def at(self, x: int, y: int) -> int:
        for index in range(0, self.slots.size()):
            dx: int = (_jw if (_jw := x - self.startX - index * self.stepX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            dy: int = (_jw if (_jw := y - self.startY - index * self.stepY) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if dx >= 0 and dx < self.size and dy >= 0 and dy < self.size:
                return index
        return -1
    

    def click(self, x1: int, y1: int, x2: int, y2: int) -> None:
        index: int = self.at(x1, y1)
        if index >= 0 and index == self.at(x2, y2):
            self.slots.get(index).trigger(self.time)
    

    def draw(self, graphics: Graphics, index: int, x: int, y: int, rows: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        start: int = (_jw if (_jw := self.size - rows) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if rows > 0:
            offset: int = (_jw if (_jw := (self.height + java_idiv(index, 4) * self.size + start) * self.stride + (index % 4 if index >= 0 else -(-index % 4)) * self.size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            graphics.drawRGB(self.pixels, offset, self.stride, x, (_jw if (_jw := y + start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.size, rows, True)
    

    def label(self, graphics: Graphics, value: str, kind: int, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        first: int = (_jw if (_jw := self.height + self.size * (java_idiv(((_jw if (_jw := self.icons.size() + 6) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 4))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        for i in range(0, len(value)):
            glyph: int = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ".find(value[i].upper())
            if glyph < 0:
                continue
            offset: int = (_jw if (_jw := (first + (kind + java_idiv(glyph, 10)) * 30) * self.stride + (glyph % 10 if glyph >= 0 else -(-glyph % 10)) * 28) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            graphics.drawRGB(self.pixels, offset, self.stride, (_jw if (_jw := x + i * 16) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, 28, 30, True)
    

    def paint(self, graphics: Graphics, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        graphics.drawRGB(self.pixels, 0, self.stride, x, y, self.width, self.height, True)
        for index in range(0, self.slots.size()):
            slot: Slot = self.slots.get(index)
            left: int = (_jw if (_jw := x + self.startX + index * self.stepX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            top: int = (_jw if (_jw := y + self.startY + index * self.stepY) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.draw(graphics, slot.icon, left, top, self.size)
            if slot.highlighted:
                self.draw(graphics, (_jw if (_jw := self.icons.size() + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), left, top, self.size)
            if slot.locked:
                self.draw(graphics, self.icons.size(), left, top, self.size)
            remaining: int = max(0, (_jw if (_jw := slot.deadline - self.time) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000))
            if remaining > 0 and slot.interval > 0:
                self.draw(graphics, (_jw if (_jw := self.icons.size() + 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), left, top, (_jw if (_jw := min(self.size, java_ldiv((_jw if (_jw := remaining * self.size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000), slot.interval))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                self.label(graphics, str(java_ldiv(((_jw if (_jw := remaining + 999) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)), 1000)), 5, (_jw if (_jw := left + java_idiv(self.size, 2) - 14) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + java_idiv(self.size, 2) - 12) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if self.useKeys:
                self.label(graphics, slot.key, 0, left, (_jw if (_jw := top - 3) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if slot.maximum > 0:
                self.label(graphics, java_str(slot.charges), 4, (_jw if (_jw := left + self.size - 29) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + self.size - 31) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
# from java.util.ArrayList import ArrayList
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image


def _GDAbilityBar_EMPTY() -> object:
    return GDAbilityBar()

lazy_static(GDAbilityBar, "EMPTY", _GDAbilityBar_EMPTY)

