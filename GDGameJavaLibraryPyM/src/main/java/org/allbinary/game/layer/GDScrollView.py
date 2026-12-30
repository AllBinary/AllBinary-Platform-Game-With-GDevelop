# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# A vertical ScrollableText surface with a fixed track and a draggable thumb. 
class GDScrollView:
    EMPTY: GDScrollView = None

    def _init_fields(self) -> None:
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
        if "track" not in vars(self): self.track: int = 0
        if "thumb" not in vars(self): self.thumb: int = 0
        if "stride" not in vars(self): self.stride: int = 0
        if "limit" not in vars(self): self.limit: int = 0
        self.pixels: list[int] = [0] * (0)
        self.view: list[int] = [0] * (0)
        self.pointer: int = -1
        if "start" not in vars(self): self.start: int = 0
        if "initial" not in vars(self): self.initial: int = 0
        if "thumbDrag" not in vars(self): self.thumbDrag: bool = False
        if "page" not in vars(self): self.page: bool = False
        if "offset" not in vars(self): self.offset: int = 0

    def __init__(self, *args) -> None:
        if len(args) == 0:
            __class__._constructor0(self, *args)
        elif len(args) == 5:
            __class__._constructor5(self, *args)
    

    def _constructor0(self) -> None:
        __class__._init_fields(self)
    

    def _constructor5(self, asset: str, width: int, height: int, track: int, thumb: int) -> None:
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        from javax.microedition.lcdui.Image import Image
        __class__._init_fields(self)
        atlas: Image = GDWorldImage.load(asset)
        self.width = width
        self.height = height
        self.track = track
        self.thumb = thumb
        self.stride = atlas.getWidth()
        self.limit = atlas.getHeight() - height
        if self.limit < 0 or self.stride < (_jw if (_jw := width + track) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) or thumb > height:
            raise ValueError(asset)
        self.pixels = [0] * (self.stride * atlas.getHeight())
        self.view = [0] * (((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        atlas.getRGB(self.pixels, 0, self.stride, 0, 0, self.stride, atlas.getHeight())
    

    def position(self) -> int:
        return self.offset
    

    def range(self) -> int:
        return self.limit
    

    def thumbY(self, position: int) -> int:
        return (0 if self.limit == 0 else java_round((float(position) * float(((_jw if (_jw := self.height - self.thumb) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) / float(self.limit) if float(self.limit) else java_fdiv(float(position) * float(((_jw if (_jw := self.height - self.thumb) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), float(self.limit))), 32))
    

    def drag(self, id: int, x: int, y: int, currentY: int, released: bool) -> None:
        if self.limit == 0 or x < 0 or y < 0 or x >= self.width or y >= self.height:
            return
        if self.pointer == -1:
            self.pointer = id
            self.initial = self.offset
            self.start = y
            self.thumbDrag = self.track > 0 and x >= (_jw if (_jw := self.width - self.track) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            top: int = self.thumbY(self.offset)
            self.page = self.thumbDrag and (y < top or y >= (_jw if (_jw := top + self.thumb) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if self.pointer != id:
            return
        if self.page:
            if released:
                self.offset = (0 if currentY < self.thumbY(self.initial) else self.limit)
        else:
            delta: int = (_jw if (_jw := currentY - self.start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            change: int = (java_round(java_fdiv(float(delta) * float(self.limit), float(max(1, (_jw if (_jw := self.height - self.thumb) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))), 32) if self.thumbDrag else (_jw if (_jw := -delta) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            self.offset = max(0, min(self.limit, (_jw if (_jw := self.initial + change) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        if released:
            self.pointer = -1
    

    def end(self) -> None:
        self.pointer = -1
    

    def paint(self, graphics: Graphics, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        position: int = self.offset
        top: int = self.thumbY(position)
        textWidth: int = (_jw if (_jw := self.width - self.track) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        for row in range(0, self.height):
            dest: int = (_jw if (_jw := row * self.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            __import__("java.lang.System", fromlist=["System"]).System.arraycopy(self.pixels, (_jw if (_jw := (position + row) * self.stride) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.view, dest, textWidth)
            if self.track == 0:
                continue
            __import__("java.lang.System", fromlist=["System"]).System.arraycopy(self.pixels, (_jw if (_jw := row * self.stride + textWidth) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.view, (_jw if (_jw := dest + textWidth) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.track)
            if row >= top and row < (_jw if (_jw := top + self.thumb) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                start: int = (_jw if (_jw := (row - top) * self.stride + self.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                for col in range(0, self.track):
                    color: int = self.pixels[start + col]
                    if ((_jw if (_jw := ((color) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) > 127:
                        self.view[dest + textWidth + col] = color
        graphics.drawRGB(self.view, 0, self.width, x, y, self.width, self.height, True)
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image


def _GDScrollView_EMPTY() -> object:
    return GDScrollView()

lazy_static(GDScrollView, "EMPTY", _GDScrollView_EMPTY)

