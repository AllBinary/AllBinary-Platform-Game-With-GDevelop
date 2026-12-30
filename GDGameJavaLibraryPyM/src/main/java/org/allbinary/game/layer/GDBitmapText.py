# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.StringBuffer import StringBuilder
from java.lang.JavaRuntimeStatic import lazy_static


# Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
class GDBitmapText:
    EMPTY: GDBitmapText = None

    def _init_fields(self) -> None:
        from java.util.HashMap import HashMap
        self.glyphs: HashMap[int, list[int]] = HashMap()
        if "lineHeight" not in vars(self): self.lineHeight: int = 0
        if "wrap" not in vars(self): self.wrap: int = 0
        if "atlasWidth" not in vars(self): self.atlasWidth: int = 0
        if "scale" not in vars(self): self.scale: float = 0.0
        self.atlas: list[int] = [0] * (0)
        self.pixels: list[int] = [0] * (0)
        self.mask: list[int] = [0] * (0)
        if "width_field" not in vars(self): self.width_field: int = 0
        if "height_field" not in vars(self): self.height_field: int = 0
        if "tint_field" not in vars(self): self.tint_field: int = 0
        self.text_field: str = ""
        self.recolor: bool = True
        self.outlined: str = ""
        if "buttonThickness" not in vars(self): self.buttonThickness: int = 0
        if "buttonColor" not in vars(self): self.buttonColor: int = 0
        self.buttonPixels: list[int] = [0] * (0)

    def __init__(self, *args) -> None:
        if len(args) == 0:
            __class__._constructor0(self, *args)
        elif len(args) == 6:
            __class__._constructor6(self, *args)
    

    def buttonOutline(self, thickness: int, color: str) -> None:
        from org.allbinary.game.layer.GDRichText import GDRichText
        if self is GDBitmapText.EMPTY:
            return
        edge: int = (GDRichText.rgb(color) if thickness > 0 and not (java_predicate(color, "isEmpty")) else 0)
        if self.buttonThickness == thickness and self.buttonColor == edge:
            return
        self.buttonThickness = thickness
        self.buttonColor = edge
        self.recolor = True
    

    def _constructor0(self) -> None:
        __class__._init_fields(self)
    

    def _constructor6(self, asset: str, metrics: str, scale: float, wrap: int, tint: int, initial: str) -> None:
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        from javax.microedition.lcdui.Image import Image
        __class__._init_fields(self)
        image: Image = GDWorldImage.load(asset)
        self.atlasWidth = image.getWidth()
        self.atlas = [0] * (self.atlasWidth * image.getHeight())
        image.getRGB(self.atlas, 0, self.atlasWidth, 0, 0, self.atlasWidth, image.getHeight())
        self.scale = scale
        self.wrap = wrap
        self.tint_field = tint
        fields: list[str] = java_split(metrics, ",")
        self.lineHeight = java_parse_int(fields[0], 10)
        i = 1
        while (_jw if (_jw := i + 7) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < len(fields):
            glyph: list[int] = [0] * (7)
            for k in range(0, 7):
                glyph[k] = java_parse_int(fields[i + k + 1], 10)
            self.glyphs.put(java_parse_int(fields[i], 10), glyph)
            i += 8
        value: StringBuilder = StringBuilder()
        if not (java_predicate(initial, "isEmpty")):
            for code in java_split(initial, ","):
                value.append(chr((java_parse_int(code, 10)) & 0xFFFF))
        self.setText(str(value))
    

    def text(self) -> str:
        return self.text_field
    

    def tint(self) -> int:
        return self.tint_field
    

    def width(self) -> int:
        return self.width_field
    

    def height(self) -> int:
        return self.height_field
    

    def setTint(self, color: int) -> None:
        if self is not GDBitmapText.EMPTY and self.tint_field != color:
            self.tint_field = color
            self.recolor = True
    

    def wordWidth(self, start: int) -> int:
        length: int = 0
        i = start
        while i < len(self.text_field) and not (self.text_field[i].isspace()):
            glyph: list[int] = self.glyphs.get(ord(self.text_field[i]))
            if glyph is not None:
                length = (_jw if (_jw := length + glyph[6]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            i += 1
        return length
    

    def colorGlyphs(self, symbols: str, rgb: int) -> None:
        self.outlined = (symbols if (rgb & 0xffffff) == 0xffffff else "")
        for i in range(0, len(symbols)):
            glyph: list[int] = self.glyphs.get(ord(symbols[i]))
            if glyph is None:
                continue
            for y in range(0, glyph[3]):
                start: int = (_jw if (_jw := (glyph[1] + y) * self.atlasWidth + glyph[0]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                for x in range(0, glyph[2]):
                    self.atlas[start + x] = (self.atlas[start + x] & (0xff000000 - 0x100000000)) | (rgb & 0xffffff)
    

    def setText(self, value: str) -> None:
        if self is GDBitmapText.EMPTY or java_equals(self.text_field, value):
            return
        self.text_field = value
        maxWidth: int = 0
        for pass_ in range(0, 2):
            x: int = 0
            y: int = 0
            for i in range(0, len(value)):
                letter: str = value[i]
                if letter == '\n':
                    x = 0
                    y = (_jw if (_jw := y + self.lineHeight) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    continue
                glyph: list[int] = self.glyphs.get(ord(letter))
                if glyph is None:
                    continue
                if self.wrap > 0 and x > 0 and i > 0 and value[(_jw if (_jw := i - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].isspace() and float(((_jw if (_jw := x + self.wordWidth(i)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * self.scale > float(self.wrap):
                    x = 0
                    y = (_jw if (_jw := y + self.lineHeight) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if pass_ == 1:
                    if self.outlined.find(letter) >= 0:
                        self.outline(glyph, (_jw if (_jw := x + glyph[4]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + glyph[5]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    self.drawGlyph(glyph, (_jw if (_jw := x + glyph[4]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + glyph[5]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                maxWidth = max(maxWidth, (_jw if (_jw := x + glyph[4] + glyph[2]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                x = (_jw if (_jw := x + glyph[6]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if pass_ == 0:
                self.width_field = max(1, java_d2i(math.ceil(float(maxWidth) * self.scale)))
                self.height_field = max(1, java_d2i(math.ceil(float(((_jw if (_jw := y + self.lineHeight) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * self.scale)))
                self.mask = [0] * (((((self.width_field * self.height_field) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                self.pixels = [0] * (len(self.mask))
        self.recolor = True
    

    def drawGlyph(self, glyph: list[int], dx: int, dy: int) -> None:
        left: int = (_jw if (_jw := java_round(float(dx) * self.scale)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        top: int = (_jw if (_jw := java_round(float(dy) * self.scale)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        y = 0
        while float(y) < float(glyph[3]) * self.scale and (_jw if (_jw := top + y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < self.height_field:
            if (_jw if (_jw := top + y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0:
                y += 1; continue
            x = 0
            while float(x) < float(glyph[2]) * self.scale and (_jw if (_jw := left + x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < self.width_field:
                if (_jw if (_jw := left + x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0:
                    x += 1; continue
                pixel: int = self.atlas[(glyph[1] + java_d2i(((float(y) / self.scale if self.scale else java_fdiv(float(y), self.scale))))) * self.atlasWidth + glyph[0] + java_d2i(((float(x) / self.scale if self.scale else java_fdiv(float(x), self.scale))))]
                if ((_jw if (_jw := ((pixel) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) != 0:
                    self.mask[(top + y) * self.width_field + left + x] = pixel
                x += 1
            y += 1
    

    def outline(self, glyph: list[int], dx: int, dy: int) -> None:
        left: int = java_d2i((float(dx) * self.scale))
        top: int = java_d2i((float(dy) * self.scale))
        for y in range(0, float(glyph[3]) * self.scale):
            for x in range(0, float(glyph[2]) * self.scale):
                pixel: int = self.atlas[(glyph[1] + java_d2i(((float(y) / self.scale if self.scale else java_fdiv(float(y), self.scale))))) * self.atlasWidth + glyph[0] + java_d2i(((float(x) / self.scale if self.scale else java_fdiv(float(x), self.scale))))]
                if ((_jw if (_jw := ((pixel) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) < 128:
                    continue
                for row in range(max(0, (_jw if (_jw := top + y - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), min((_jw if (_jw := self.height_field - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top + y + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 1):
                    for col in range(max(0, (_jw if (_jw := left + x - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), min((_jw if (_jw := self.width_field - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := left + x + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 1):
                        index: int = (_jw if (_jw := row * self.width_field + col) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if self.mask[index] == 0:
                            self.mask[index] = (0xff202020 - 0x100000000)
    

    def paint(self, graphics: Graphics, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        if len(self.pixels) == 0:
            return
        if self.recolor:
            if self.buttonThickness > 0 and len(self.buttonPixels) != len(self.mask):
                self.buttonPixels = [0] * (len(self.mask))
            for i in range(0, len(self.mask)):
                pixel: int = self.mask[i]
                if self.buttonThickness > 0:
                    self.buttonPixels[i] = (pixel & (0xff000000 - 0x100000000)) | (self.buttonColor & 0xffffff)
                red: int = java_idiv((((_jw if (_jw := ((pixel) % 0x100000000) >> ((16) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255) * (((_jw if (_jw := ((self.tint_field) % 0x100000000) >> ((16) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255), 255)
                green: int = java_idiv((((_jw if (_jw := ((pixel) % 0x100000000) >> ((8) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255) * (((_jw if (_jw := ((self.tint_field) % 0x100000000) >> ((8) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255), 255)
                blue: int = java_idiv((pixel & 255) * (self.tint_field & 255), 255)
                self.pixels[i] = (pixel & (0xff000000 - 0x100000000)) | (((((red) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((green) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | blue
            self.recolor = False
        if self.buttonThickness > 0:
            for step in range(0, 16):
                dx: int = (_jw if (_jw := java_round(float(self.buttonThickness) * math.cos(java_divide(step * math.pi, 8)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                dy: int = (_jw if (_jw := java_round(float(self.buttonThickness) * math.sin(java_divide(step * math.pi, 8)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                graphics.drawRGB(self.buttonPixels, 0, self.width_field, (_jw if (_jw := x + dx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + dy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.width_field, self.height_field, True)
        graphics.drawRGB(self.pixels, 0, self.width_field, x, y, self.width_field, self.height_field, True)
# from java.util.HashMap import HashMap
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image


def _GDBitmapText_EMPTY() -> object:
    return GDBitmapText()

lazy_static(GDBitmapText, "EMPTY", _GDBitmapText_EMPTY)

