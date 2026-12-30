# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static


# Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
class GDRecolorizer:
    EMPTY: GDRecolorizer = None
    class Hsl:

        def _init_fields(self) -> None:
            if "hue" not in vars(self): self.hue: float = 0.0
            if "saturation" not in vars(self): self.saturation: float = 0.0
            if "lightness" not in vars(self): self.lightness: float = 0.0
        

        def __init__(self, color: int) -> None:
            __class__._init_fields(self)
            self.set(color)
        

        def set(self, color: int) -> None:
            r: float = float((int(color) >> (int(16) & 31) & 255)) / 255.0
            g: float = float((int(color) >> (int(8) & 31) & 255)) / 255.0
            b: float = float((color & 255)) / 255.0
            high: float = java_fmax(r, java_fmax(g, b))
            low: float = java_fmin(r, java_fmin(g, b))
            range: float = high - low
            self.lightness = (high + low) / 2.0
            if range == 0.0:
                self.hue = 0.0
                self.saturation = 0.0
            else:
                self.saturation = java_fdiv(range, ((2.0 - high - low if self.lightness > 0.5 else high + low)))
                if high == r:
                    self.hue = ((g - b) / range if range else java_fdiv((g - b), range)) + float(((6 if g < b else 0)))
                elif high == g:
                    self.hue = ((b - r) / range if range else java_fdiv((b - r), range)) + 2.0
                else:
                    self.hue = ((r - g) / range if range else java_fdiv((r - g), range)) + 4.0
                self.hue /= 6.0
    class Rule:

        def _init_fields(self) -> None:
            if "from_" not in vars(self): self.from_: Hsl = None
            if "to" not in vars(self): self.to: Hsl = None
            if "hueScope" not in vars(self): self.hueScope: float = 0.0
            if "saturationScope" not in vars(self): self.saturationScope: float = 0.0
            if "lightnessScope" not in vars(self): self.lightnessScope: float = 0.0
        

        def __init__(self, from_: int, to: int, hue: float, saturation: float, lightness: float) -> None:
            __class__._init_fields(self)
            self.from_ = GDRecolorizer.Hsl(from_)
            self.to = GDRecolorizer.Hsl(to)
            self.hueScope = java_fmax(0, hue / 360.0)
            self.saturationScope = java_fmax(0, saturation / 100.0)
            self.lightnessScope = java_fmax(0, lightness / 100.0)
        

        @staticmethod
        def clamp(value: float) -> float:
            return java_fmax(0, java_fmin(1, value))
        

        @staticmethod
        def wrap(value: float) -> float:
            return value - math.floor(value)
        

        def matches(self, pixel: Hsl) -> bool:
            difference: float = GDRecolorizer.Rule.wrap(pixel.hue - self.from_.hue + 0.5) - 0.5
            return (self.hueScope >= 0.5 or abs(difference) <= self.hueScope) and abs(pixel.saturation - self.from_.saturation) <= self.saturationScope and abs(pixel.lightness - self.from_.lightness) <= self.lightnessScope
        

        def rgb(self, pixel: Hsl) -> int:
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            from org.allbinary.game.canvas.GDInstructionOperands import GDInstructionOperands
            hue: float = 360.0 * ((self.to.hue if pixel.saturation == 0.0 else GDRecolorizer.Rule.wrap(pixel.hue - self.from_.hue + self.to.hue)))
            saturation: float = (self.to.saturation if pixel.lightness > 0.999 else GDRecolorizer.Rule.clamp(pixel.saturation + self.to.saturation - self.from_.saturation))
            lightness: float = GDRecolorizer.Rule.clamp(pixel.lightness + self.to.lightness - self.from_.lightness)
            return GDInstructionOperands.channel(hue, saturation, lightness, 0) << 16 | GDInstructionOperands.channel(hue, saturation, lightness, 8) << 8 | GDInstructionOperands.channel(hue, saturation, lightness, 4)

    def _init_fields(self) -> None:
        from java.util.HashMap import HashMap
        if "rules" not in vars(self): self.rules: list[Rule] = None
        if "sources" not in vars(self): self.sources: list[list[GDWorldImage]] = None
        self.rendered: HashMap[GDWorldImage, GDWorldImage] = HashMap()

    def __init__(self, *args) -> None:
        if len(args) == 0:
            __class__._constructor0(self, *args)
        elif len(args) == 3:
            __class__._constructor3(self, *args)
    

    def _constructor0(self) -> None:
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        __class__._init_fields(self)
        self.rules = [None] * (0)
        self.sources = [[None] * (0) for _ in range(0)]
    

    def _constructor3(self, previous: GDRecolorizer, sources: list[list[GDWorldImage]], rule: Rule) -> None:
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        __class__._init_fields(self)
        self.sources = sources
        self.rules = [None] * (((((len(previous.rules) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        __import__("java.lang.System", fromlist=["System"]).System.arraycopy(previous.rules, 0, self.rules, 0, len(previous.rules))
        self.rules[len(previous.rules)] = rule
    

    @staticmethod
    def apply(pixels: list[int], rules: list[Rule]) -> None:
        pixel: Hsl = GDRecolorizer.Hsl(0)
        for i in range(0, len(pixels)):
            color: int = pixels[i]
            if ((_jw if (_jw := ((color) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) == 0:
                continue
            pixel.set(color)
            for j in range((_jw if (_jw := len(rules) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
                if rules[j].matches(pixel):
                    pixels[i] = (color & (0xff000000 - 0x100000000)) | rules[j].rgb(pixel)
                    break
    

    def frame(self, animation: int, frame: int) -> GDWorldImage:
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        frames: list[GDWorldImage] = self.sources[max(0, min(animation, (_jw if (_jw := len(self.sources) - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))]
        source: GDWorldImage = frames[math.floorMod(frame, len(frames))]
        if not (self.rendered.containsKey(source)):
            image: Image = source.getSource()
            width: int = image.getWidth()
            height: int = image.getHeight()
            pixels: list[int] = [0] * (((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            image.getRGB(pixels, 0, width, 0, 0, width, height)
            GDRecolorizer.apply(pixels, self.rules)
            mapped: GDWorldImage = GDWorldImage(image)
            mapped.setFrame(pixels)
            self.rendered.put(source, mapped)
        return self.rendered.get(source)
# from java.util.HashMap import HashMap
# from javax.microedition.lcdui.Image import Image
# from org.allbinary.game.layer.GDWorldImage import GDWorldImage


def _GDRecolorizer_EMPTY() -> object:
    return GDRecolorizer()

lazy_static(GDRecolorizer, "EMPTY", _GDRecolorizer_EMPTY)

