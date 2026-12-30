# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# Screen-space speech bubble with a multiline label and optional name tag. 
class GDChatBubble:
    NONE: GDChatBubble = None

    def _init_fields(self) -> None:
        if "background" not in vars(self): self.background: int = 0
        if "tag" not in vars(self): self.tag: int = 0
        self.message: str = ""
        self.title: str = ""
        self.lines: list[str] = [None] * (0)
        if "x" not in vars(self): self.x: int = 0
        if "y" not in vars(self): self.y: int = 0
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
        self.style: GDRichText = GDRichText()
        self.nameStyle: GDRichText = GDRichText()
        self.nameLayers: list[GDGameLayer] = [None] * (0)
        self.pixels: list[int] = [0] * (0)
        self.heading: list[int] = [0] * (0)
    

    def __init__(self, background: str, tag: str) -> None:
        from org.allbinary.game.layer.GDRichText import GDRichText
        from org.allbinary.game.layer.GDRichText import GDRichText
        __class__._init_fields(self)
        self.background = GDRichText.rgb(background)
        self.tag = (self.background if java_predicate(tag, "isEmpty") else GDRichText.rgb(tag))
    

    def update(self, x: int, y: int, message: str, title: str) -> None:
        self.x = x
        self.y = y
        self.title = title
        if not (java_equals(self.message, message)):
            self.message = message
            self.lines = message.split("\n", -1)
    

    def nameLayer(self, layer: GDGameLayer) -> None:
        if len(self.nameLayers) == 0 or self.nameLayers[0] is not layer:
            self.nameLayers = [layer]
    

    def paint(self, graphics: Graphics, layer: GDGameLayer) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        self.style.size = (16 if len(self.lines) > 4 else 20)
        self.style.color = 0
        w: int = max(100, (_jw if (_jw := layer.gdObject.width + 48) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        h: int = max(60, (_jw if (_jw := layer.gdObject.height + 36) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        px: int = (_jw if (_jw := self.x - 32) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        py: int = (_jw if (_jw := self.y - 24 - h) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if w != self.width or h != self.height:
            self.width = w
            self.height = h
            self.pixels = [0] * (((((w * (h + 24)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            for row in range(0, (_jw if (_jw := h + 24) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                radius: int = max(0, (_jw if (_jw := 10 - min(row, (_jw if (_jw := h - 1 - row) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                inset: int = ((_jw if (_jw := 10 - java_d2i(math.sqrt((_jw if (_jw := 100 - radius * radius) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if row < h else 0)
                start: int = (inset if row < h else 32)
                end: int = ((_jw if (_jw := w - inset) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if row < h else (_jw if (_jw := 32 + h + 24 - row) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                for col in range(start, end):
                    self.pixels[row * w + col] = (0xff000000 - 0x100000000) | self.background
        graphics.drawRGB(self.pixels, 0, w, px, py, w, (_jw if (_jw := h + 24) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), True)
        if not (java_predicate(self.title, "isEmpty")):
            labelWidth: int = (_jw if (_jw := 15 + len(self.title) * 10) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if len(self.heading) != (_jw if (_jw := labelWidth * 24) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                self.heading = [0] * (((((labelWidth * 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                for i in range(0, len(self.heading)):
                    self.heading[i] = (0xff000000 - 0x100000000) | self.tag
            graphics.drawRGB(self.heading, 0, labelWidth, (_jw if (_jw := px - 3) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := py - 15) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), labelWidth, 24, True)
            if len(self.nameLayers) != 0:
                self.nameStyle.size = 15
                self.nameStyle.color = 0xffffff
                self.nameStyle.paint(graphics, self.nameLayers[0], (_jw if (_jw := px + 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := py - 12) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if not (self.style.paint(graphics, layer, (_jw if (_jw := px + 24) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := py + 18) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
            self.fallback(graphics)
    

    def fallback(self, graphics: Graphics) -> None:
        from javax.microedition.lcdui.Font import Font
        from javax.microedition.lcdui.Graphics import Graphics
        font: Font = graphics.getFont()
        row: int = font.getHeight()
        longest: int = font.stringWidth(self.title)
        for line in self.lines:
            longest = max(longest, font.stringWidth(line))
        left: int = (_jw if (_jw := self.x - 32) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        top: int = (_jw if (_jw := self.y - 24 - self.height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        previous: int = graphics.getColor()
        graphics.setColor(self.background)
        graphics.fillRoundRect(left, top, (_jw if (_jw := longest + 48) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := row * len(self.lines) + 36) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 20, 20)
        for index in range(0, 25):
            graphics.drawLine(self.x, (_jw if (_jw := self.y - index) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := self.x + index) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := self.y - index) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        graphics.setColor(0)
        for index in range(0, len(self.lines)):
            graphics.drawString(self.lines[index], (_jw if (_jw := left + 24) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + 18 + index * row) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), Graphics.LEFT | Graphics.TOP)
        if not (java_predicate(self.title, "isEmpty")):
            graphics.setColor(self.tag)
            graphics.fillRoundRect((_jw if (_jw := left - 3) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top - java_idiv(row, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), font.stringWidth(self.title) + 16, (_jw if (_jw := row + 6) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 10, 10)
            graphics.setColor(0xffffff)
            graphics.drawString(self.title, (_jw if (_jw := left + 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top - java_idiv(row, 2) + 3) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), Graphics.LEFT | Graphics.TOP)
        graphics.setColor(previous)
# from javax.microedition.lcdui.Font import Font
# from javax.microedition.lcdui.Graphics import Graphics
from org.allbinary.game.layer.GDRichText import GDRichText


def _GDChatBubble_NONE() -> object:
    return GDChatBubble("255;255;255", "")

lazy_static(GDChatBubble, "NONE", _GDChatBubble_NONE)

