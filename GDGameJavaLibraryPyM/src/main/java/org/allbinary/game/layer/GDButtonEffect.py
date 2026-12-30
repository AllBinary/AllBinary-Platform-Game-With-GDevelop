# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# State transitions for built-in sprite button effects with a single idle frame. 
class GDButtonEffect:
    EMPTY: GDButtonEffect = None

    def _init_fields(self) -> None:
        self.mode: str = ""
        self.state: str = ""
        self.target_field: str = ""
        self.easing: str = ""
        if "start" not in vars(self): self.start: int = 0
        if "duration" not in vars(self): self.duration: int = 0
        if "from_" not in vars(self): self.from_: float = 0.0
        if "to" not in vars(self): self.to: float = 0.0
        if "value_field" not in vars(self): self.value_field: float = 0.0
        self.color_field: int = 0xffffff
        if "fromColor" not in vars(self): self.fromColor: int = 0
        if "toColor" not in vars(self): self.toColor: int = 0
        self.source: list[int] = [0] * (0)
        self.output: list[int] = [0] * (0)
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
        if "drawWidth" not in vars(self): self.drawWidth: int = 0
        if "drawHeight" not in vars(self): self.drawHeight: int = 0
        if "thickness" not in vars(self): self.thickness: int = 0
        if "edge" not in vars(self): self.edge: int = 0
        if "outlined" not in vars(self): self.outlined: bool = False
        self.outline: list[int] = [0] * (0)

    def __init__(self, *args) -> None:
        if len(args) == 0:
            __class__._constructor0(self, *args)
        elif len(args) == 4:
            __class__._constructor4(self, *args)
    

    def _constructor0(self) -> None:
        __class__._init_fields(self)
    

    def _constructor4(self, mode: str, asset: str, thickness: int, outline: str) -> None:
        from org.allbinary.game.layer.GDRichText import GDRichText
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        from javax.microedition.lcdui.Image import Image
        __class__._init_fields(self)
        self.mode = mode
        self.thickness = thickness
        if not (java_predicate(outline, "isEmpty")):
            self.edge = GDRichText.rgb(outline)
        if mode.endswith("ButtonAnimationName") or mode.endswith("ButtonAngleTween"):
            return
        image: Image = GDWorldImage.load(asset)
        self.width = image.getWidth()
        self.height = image.getHeight()
        self.source = [0] * (((((self.width * self.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        image.getRGB(self.source, 0, self.width, 0, 0, self.width, self.height)
    

    def target(self) -> str:
        return self.target_field
    

    def value(self) -> float:
        return self.value_field
    

    def color(self) -> int:
        return self.color_field
    

    def ease(self, t: float) -> float:
        if java_equals("easeOutQuad", self.easing):
            return t * (2.0 - t)
        if java_equals("easeInOutQuad", self.easing):
            return (2.0 * t * t if t < 0.5 else 1.0 - 2.0 * (1.0 - t) * (1.0 - t))
        if java_equals("easeOutBounce", self.easing):
            if t < 1.0 / 2.75:
                return 7.5625 * t * t
            shift: float = (1.5 if t < 2.0 / 2.75 else (2.25 if t < 2.5 / 2.75 else 2.625))
            bump: float = t - shift / 2.75
            return 7.5625 * bump * bump + ((0.75 if shift == 1.5 else (0.9375 if shift == 2.25 else 0.984375)))
        return t
    

    # throws Exception
    def update(self, layer: GDGameLayer, next: str, requested: str, now: long, easing: str, millis: long) -> None:
        from org.allbinary.game.layer.GDRichText import GDRichText
        changed: bool = not (java_equals(next, self.state))
        if changed:
            self.duration = (0 if java_predicate(self.state, "isEmpty") else millis)
            self.state = next
            self.start = now
            self.easing = easing
            self.target_field = requested
            if self.mode.endswith("ButtonAnimationName"):
                if not (java_predicate(requested, "isEmpty")) and layer.gdObject.setAnimation(layer.gdObject.getAnimation(requested)):
                    layer.resetAnimation()
                return
            if self.mode.endswith("ButtonColorTintTween"):
                self.fromColor = self.color_field
                self.toColor = GDRichText.rgb(requested)
            elif not (self.mode.endswith("ButtonObjectEffects")):
                self.from_ = self.value_field
                self.to = float(requested)
        elif self.duration == 0:
            return
        elapsed: int = max(0, (_jw if (_jw := now - self.start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000))
        if elapsed >= self.duration:
            self.duration = 0
        progress: float = (1 if self.duration == 0 else self.ease((float(elapsed) / float(self.duration) if float(self.duration) else java_fdiv(float(elapsed), float(self.duration)))))
        self.value_field = self.from_ + (self.to - self.from_) * progress
        if self.mode.endswith("ButtonAngleTween"):
            layer.gdObject.setAngle(((int(java_round(self.value_field)) + 32768) % 65536 - 32768), layer)
            return
        if self.mode.endswith("ButtonScaleTween"):
            layer.gdObject.scaleX = self.value_field
            layer.gdObject.scaleY = self.value_field
        if self.mode.endswith("ButtonColorTintTween"):
            self.color_field = 0
            for shift in range(0, 16 + 1, 8):
                a: int = ((_jw if (_jw := ((self.fromColor) % 0x100000000) >> ((shift) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255
                b: int = ((_jw if (_jw := ((self.toColor) % 0x100000000) >> ((shift) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) & 255
                self.color_field |= (((((_jw if (_jw := java_round(float(a) + float(((_jw if (_jw := b - a) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * progress)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) << ((shift) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)
        self.rasterize(layer)
    

    def rasterize(self, layer: GDGameLayer) -> None:
        if len(self.source) == 0:
            return
        scale: bool = self.mode.endswith("ButtonScaleTween")
        self.drawWidth = max(1, ((_jw if (_jw := java_round(float(self.width) * self.value_field)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if scale else layer.gdObject.width))
        self.drawHeight = max(1, ((_jw if (_jw := java_round(float(self.height) * self.value_field)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if scale else layer.gdObject.height))
        count: int = (_jw if (_jw := self.drawWidth * self.drawHeight) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if len(self.output) < count:
            self.output = [0] * (count)
        grey: bool = java_equals("BlackAndWhite", self.target_field)
        brightness: float = (self.value_field if self.mode.endswith("ButtonObjectEffectTween") else 1)
        red: float = float((int(self.color_field) >> (int(16) & 31) & 255)) * brightness / 255.0
        green: float = float((int(self.color_field) >> (int(8) & 31) & 255)) * brightness / 255.0
        blue: float = float((self.color_field & 255)) * brightness / 255.0
        for y in range(0, self.drawHeight):
            row: int = (_jw if (_jw := (java_idiv((_jw if (_jw := y * self.height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.drawHeight)) * self.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            for x in range(0, self.drawWidth):
                px: int = self.source[row + java_idiv((_jw if (_jw := x * self.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.drawWidth)]
                r: int = min(255, java_d2i((float((int(px) >> (int(16) & 31) & 255)) * red)))
                g: int = min(255, java_d2i((float((int(px) >> (int(8) & 31) & 255)) * green)))
                b: int = min(255, java_d2i((float((px & 255)) * blue)))
                rgb: int = ((_jw if (_jw := (java_idiv(((_jw if (_jw := r * 299 + g * 587 + b * 114) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 1000)) * 0x010101) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if grey else ((((r) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000) | ((((g) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000) | b)
                self.output[y * self.drawWidth + x] = (px & (0xff000000 - 0x100000000)) | rgb
        self.outlined = java_equals("Outline", self.target_field)
        if self.outlined:
            if len(self.outline) != count:
                self.outline = [0] * (count)
            for i in range(0, count):
                self.outline[i] = (self.output[i] & (0xff000000 - 0x100000000)) | self.edge
    

    def paint(self, graphics: Graphics, x: int, y: int) -> bool:
        from javax.microedition.lcdui.Graphics import Graphics
        if len(self.output) == 0:
            return False
        if self.outlined:
            for step in range(0, 16):
                dx: int = (_jw if (_jw := java_round(float(self.thickness) * math.cos(java_divide(step * math.pi, 8)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                dy: int = (_jw if (_jw := java_round(float(self.thickness) * math.sin(java_divide(step * math.pi, 8)))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                graphics.drawRGB(self.outline, 0, self.drawWidth, (_jw if (_jw := x + dx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + dy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.drawWidth, self.drawHeight, True)
        graphics.drawRGB(self.output, 0, self.drawWidth, x, y, self.drawWidth, self.drawHeight, True)
        return True
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image


def _GDButtonEffect_EMPTY() -> object:
    return GDButtonEffect()

lazy_static(GDButtonEffect, "EMPTY", _GDButtonEffect_EMPTY)

