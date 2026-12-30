# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# Text properties used by BBText and label-effect events. 
class GDRichText:
    NONE: GDRichText = None
    renderer: Renderer = None
    class Renderer:
        

        def paint(self, style: GDRichText, graphics: Graphics, layer: GDGameLayer, x: int, y: int) -> bool:
            from javax.microedition.lcdui.Graphics import Graphics
            return False

    def _init_fields(self) -> None:
        if "markup" not in vars(self): self.markup: bool = False
        self.family: str = "Arial"
        self.align: str = "left"
        self.size: int = 24
        self.fontScale: float = 1.0
        self.fontPixels: float = 24.0
        if "naturalWrap" not in vars(self): self.naturalWrap: float = 0.0
        if "wrap" not in vars(self): self.wrap: int = 0
        self.color: int = 0xffffff
        if "outline" not in vars(self): self.outline: int = 0
        if "outlineWidth" not in vars(self): self.outlineWidth: int = 0
        if "shadow" not in vars(self): self.shadow: bool = False
        if "shadowColor" not in vars(self): self.shadowColor: int = 0
        if "distance" not in vars(self): self.distance: int = 0
        if "direction" not in vars(self): self.direction: float = 0.0
        if "drawnLines" not in vars(self): self.drawnLines: int = 0
        if "drawnStyles" not in vars(self): self.drawnStyles: int = 0

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def install(renderer: Renderer) -> None:
        GDRichText.renderer = renderer
    

    def refreshDimensions(self) -> None:
        self.size = max(1, (_jw if (_jw := java_round(self.fontPixels * self.fontScale)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        self.wrap = max(0, (_jw if (_jw := java_round(self.naturalWrap * self.fontScale)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    def configure(self, font: str, alignment: str, fontSize: int, color: int, width: int) -> None:
        self.markup = True
        self.family = font
        self.align = alignment
        self.size = fontSize
        self.fontPixels = float(fontSize)
        self.naturalWrap = float(width)
        self.color = color
        self.wrap = width
    

    def configureOutlined(self, alignment: str, fontSize: int, color: int, width: int, strokeColor: str, strokeWidth: int) -> None:
        self.configure(self.family, alignment, fontSize, color, width)
        self.markup = False
        self.outline = GDRichText.rgb(strokeColor)
        self.outlineWidth = strokeWidth
    

    @staticmethod
    def rgb(value: str) -> int:
        if value.startswith("#"):
            return java_parse_int(java_substring(value, 1), 16)
        first: int = value.find(';')
        last: int = value.rfind(';')
        if first <= 0 or first == last:
            raise ValueError(value)
        return (((((java_parse_int(java_substring(value, 0, first), 10)) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((java_parse_int(java_substring(value, (_jw if (_jw := first + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), last), 10)) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | java_parse_int(java_substring(value, (_jw if (_jw := last + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 10)
    

    def paint(self, graphics: Graphics, layer: GDGameLayer, x: int, y: int) -> bool:
        from javax.microedition.lcdui.Graphics import Graphics
        return GDRichText.renderer.paint(self, graphics, layer, x, y)
# from javax.microedition.lcdui.Graphics import Graphics


def _GDRichText_NONE() -> object:
    return GDRichText()

lazy_static(GDRichText, "NONE", _GDRichText_NONE)

def _GDRichText_renderer() -> object:
    return GDRichText.Renderer()

lazy_static(GDRichText, "renderer", _GDRichText_renderer)

