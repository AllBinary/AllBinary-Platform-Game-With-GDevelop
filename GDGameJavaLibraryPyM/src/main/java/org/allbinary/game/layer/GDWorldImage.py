# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
import threading
from java.lang.JavaRuntimeStatic import lazy_static


# Unscaled single-frame scene images, projected around the sprite center. 
class GDWorldImage:
    loader: Source = None
    _lock = threading.RLock()
    class Source:
        _lock = threading.RLock()
        

        # throws Exception
        def load(self, resource: str) -> Image:
            from javax.microedition.lcdui.Image import Image
            return Image.createImage("/" + (resource if resource is not None else "null"))

    def _init_fields(self) -> None:
        from javax.microedition.lcdui.Image import Image
        if "source" not in vars(self): self.source: Image = None
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
        self.original: list[int] = [0] * (0)
        if "suppliedFrame" not in vars(self): self.suppliedFrame: bool = False
        self.rotated: list[int] = [0] * (0)
        if "lastWidth" not in vars(self): self.lastWidth: int = 0
        if "lastHeight" not in vars(self): self.lastHeight: int = 0
        self.lastAngle: int = -1
        self.panelPixels: list[int] = [0] * (0)
        if "panelWidth" not in vars(self): self.panelWidth: int = 0
        if "panelHeight" not in vars(self): self.panelHeight: int = 0
        self.panelBorders: list[int] = [0] * (0)
        if "tiledPanel" not in vars(self): self.tiledPanel: bool = False
        self.lastAlpha: int = 255
        self.translucent: list[Image] = [None] * (0)
        self.repeated: list[Image] = [None] * (0)
        self.lastTint: int = (0xffffffff - 0x100000000)

    def __init__(self, *args) -> None:
        if len(args) == 1:
            __class__.__jconstructor1(self, *args)

    def __jconstructor1(self, *args) -> None:
        if True and (args[0] is None or isinstance(args[0], str)):
            __class__._constructor1_1(self, *args)
        else:
            __class__._constructor1_2(self, *args)
    

    def setFrame(self, pixels: list[int]) -> None:
        with self._lock:
            return __class__.__dict__["_setFrame_unlocked"].__get__(self, __class__)(pixels)

    def _setFrame_unlocked(self, pixels: list[int]) -> None:
        if len(pixels) != (_jw if (_jw := self.width * self.height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            raise ValueError("Incorrect frame dimensions")
        if len(self.original) != len(pixels):
            self.original = [0] * (len(pixels))
        __import__("java.lang.System", fromlist=["System"]).System.arraycopy(pixels, 0, self.original, 0, len(pixels))
        self.suppliedFrame = True
        self.lastAngle = -1
    

    @staticmethod
    def install(loader: Source) -> None:
        GDWorldImage.loader = loader
    

    # throws Exception
    @staticmethod
    def load(resource: str) -> Image:
        from javax.microedition.lcdui.Image import Image
        return GDWorldImage.loader.load(resource)
    

    def _constructor1_1(self, resource: str) -> None:
        __class__._init_fields(self)
        self.source = GDWorldImage.load(resource)
        self.width = self.source.getWidth()
        self.height = self.source.getHeight()
    

    def getSource(self) -> Image:
        from javax.microedition.lcdui.Image import Image
        return self.source
    

    def _constructor1_2(self, image: Image) -> None:
        from javax.microedition.lcdui.Image import Image
        __class__._init_fields(self)
        self.source = image
        self.width = image.getWidth()
        self.height = image.getHeight()
    

    def filter(self, type_: str, amount: int, color: int) -> GDWorldImage:
        from javax.microedition.lcdui.Image import Image
        pixels: list[int] = [0] * (((((self.width * self.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        result: list[int] = [0] * (len(pixels))
        self.source.getRGB(pixels, 0, self.width, 0, 0, self.width, self.height)
        size: int = max(1, min(amount, max(self.width, self.height)))
        pixelate: bool = java_equals(type_, "Pixelate")
        for y in range(0, self.height):
            for x in range(0, self.width):
                index: int = (_jw if (_jw := y * self.width + x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if pixelate:
                    sx: int = min((_jw if (_jw := self.width - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_idiv(x, size) * size + java_idiv(size, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    sy: int = min((_jw if (_jw := self.height - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := java_idiv(y, size) * size + java_idiv(size, 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    result[index] = pixels[sy * self.width + sx]
                else:
                    result[index] = pixels[index]
                    if ((_jw if (_jw := ((pixels[index]) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) > 0:
                        continue
                    for row in range(max(0, (_jw if (_jw := y - size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), min((_jw if (_jw := self.height - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := y + size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 1):
                        for col in range(max(0, (_jw if (_jw := x - size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), min((_jw if (_jw := self.width - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := x + size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 1):
                            if (_jw if (_jw := (col - x) * (col - x) + (row - y) * (row - y)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= (_jw if (_jw := size * size) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) and ((_jw if (_jw := ((pixels[row * self.width + col]) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) > 0:
                                result[index] = color
                                break
                        if result[index] == color:
                            break
        return GDWorldImage(Image.createRGBImage(result, self.width, self.height, True))
    

    @staticmethod
    def panelCoordinate(position: int, span: int, sourceSpan: int, start: int, end: int, tiled: bool) -> int:
        first: int = max(0, min(start, min(sourceSpan, span)))
        last: int = max(0, min(end, (_jw if (_jw := min(sourceSpan, span) - first) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        if position < first:
            return position
        if position >= (_jw if (_jw := span - last) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            return (_jw if (_jw := sourceSpan - (span - position)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        center: int = (_jw if (_jw := sourceSpan - first - last) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if center <= 0:
            return min(first, (_jw if (_jw := sourceSpan - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        return (_jw if (_jw := first + ((java_irem(((_jw if (_jw := position - first) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), center) if tiled else java_idiv((_jw if (_jw := (position - first) * center) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((_jw if (_jw := span - first - last) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def panel(self, graphics: Graphics, x: int, y: int, w: int, h: int, borders: list[int], tiled: bool) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        if w <= 0 or h <= 0 or (_jw if (_jw := w * h) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000) > 4194304:
            return
        if self.panelWidth != w or self.panelHeight != h or self.panelBorders is not borders or self.tiledPanel != tiled:
            if len(self.original) == 0:
                self.original = [0] * (((((self.width * self.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                self.source.getRGB(self.original, 0, self.width, 0, 0, self.width, self.height)
            if len(self.panelPixels) != (_jw if (_jw := w * h) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
                self.panelPixels = [0] * (((((w * h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            for row in range(0, h):
                sy: int = GDWorldImage.panelCoordinate(row, h, self.height, borders[1], borders[3], tiled)
                for col in range(0, w):
                    sx: int = GDWorldImage.panelCoordinate(col, w, self.width, borders[0], borders[2], tiled)
                    self.panelPixels[row * w + col] = self.original[sy * self.width + sx]
            self.panelWidth = w
            self.panelHeight = h
            self.panelBorders = borders
            self.tiledPanel = tiled
        graphics.drawRGB(self.panelPixels, 0, w, x, y, w, h, True)
    

    def tileImage(self, opacity: int) -> Image:
        from javax.microedition.lcdui.Image import Image
        if opacity >= 255:
            return self.source
        if self.lastAlpha != opacity:
            tinted: list[int] = [0] * (((((self.width * self.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            self.source.getRGB(tinted, 0, self.width, 0, 0, self.width, self.height)
            for i in range(0, len(tinted)):
                alpha: int = java_idiv((_jw if (_jw := ((_jw if (_jw := ((tinted[i]) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * opacity) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255)
                tinted[i] = (tinted[i] & 0xffffff) | (((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000))
            self.translucent = [Image.createRGBImage(tinted, self.width, self.height, True)]
            self.lastAlpha = opacity
        return self.translucent[0]
    

    def repeatedTile(self) -> Image:
        from javax.microedition.lcdui.Image import Image
        if len(self.repeated) == 0:
            width: int = (_jw if (_jw := java_idiv(256, self.width) * self.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            height: int = (_jw if (_jw := java_idiv(256, self.height) * self.height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            sourcePixels: list[int] = [0] * (((((self.width * self.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            self.source.getRGB(sourcePixels, 0, self.width, 0, 0, self.width, self.height)
            pixels: list[int] = [0] * (((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            for y in range(0, height):
                for x in range(0, width, self.width):
                    __import__("java.lang.System", fromlist=["System"]).System.arraycopy(sourcePixels, (_jw if (_jw := (java_irem(y, self.height)) * self.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), pixels, (_jw if (_jw := y * width + x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.width)
            self.repeated = [Image.createRGBImage(pixels, width, height, True)]
        return self.repeated[0]
    

    def tile(self, graphics: Graphics, x: int, y: int, w: int, h: int, offsetX: int, offsetY: int, opacity: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        from javax.microedition.lcdui.Image import Image
        if opacity <= 0:
            return
        repeat: bool = not (self.suppliedFrame) and opacity >= 255 and self.width > 0 and self.height > 0 and self.width <= 128 and self.height <= 128 and (_jw if (_jw := w * h) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000) > (_jw if (_jw := 256 * 256) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)
        tile: Image = (self.source if self.suppliedFrame else (self.repeatedTile() if repeat else self.tileImage(opacity)))
        tileWidth: int = tile.getWidth()
        tileHeight: int = tile.getHeight()
        left: int = max(x, graphics.getClipX())
        top: int = max(y, graphics.getClipY())
        right: int = min((_jw if (_jw := x + w) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), graphics.getClipX() + graphics.getClipWidth())
        bottom: int = min((_jw if (_jw := y + h) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), graphics.getClipY() + graphics.getClipHeight())
        row = top
        while row < bottom:
            sy: int = math.floorMod((_jw if (_jw := row - y + offsetY) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), tileHeight)
            rows: int = min((_jw if (_jw := tileHeight - sy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := bottom - row) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            col = left
            while col < right:
                sx: int = math.floorMod((_jw if (_jw := col - x + offsetX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), tileWidth)
                columns: int = min((_jw if (_jw := tileWidth - sx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := right - col) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if self.suppliedFrame:
                    graphics.drawRGB(self.original, (_jw if (_jw := sy * tileWidth + sx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), tileWidth, col, row, columns, rows, True)
                else:
                    graphics.drawRegion(tile, sx, sy, columns, rows, 0, col, row, Graphics.LEFT | Graphics.TOP)
                col = (_jw if (_jw := col + columns) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            row = (_jw if (_jw := row + rows) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    

    def region(self, graphics: Graphics, x: int, y: int, maskX: int, maskY: int, maskWidth: int, maskHeight: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        left: int = max(x, maskX)
        top: int = max(y, maskY)
        right: int = min((_jw if (_jw := x + self.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := maskX + maskWidth) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        bottom: int = min((_jw if (_jw := y + self.height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := maskY + maskHeight) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if left < right and top < bottom:
            graphics.drawRegion(self.source, (_jw if (_jw := left - x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top - y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := right - left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := bottom - top) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, left, top, Graphics.LEFT | Graphics.TOP)
    

    @staticmethod
    def tint(pixel: int, tint: int) -> int:
        if tint == (0xffffffff - 0x100000000):
            return pixel
        alpha: int = java_idiv((_jw if (_jw := ((_jw if (_jw := ((pixel) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * ((_jw if (_jw := ((tint) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255)
        red: int = java_idiv((int(pixel) >> (int(16) & 31) & 255) * (int(tint) >> (int(16) & 31) & 255), 255)
        green: int = java_idiv((int(pixel) >> (int(8) & 31) & 255) * (int(tint) >> (int(8) & 31) & 255), 255)
        blue: int = java_idiv((pixel & 255) * (tint & 255), 255)
        return ((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000) | ((((red) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000) | ((((green) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000) | blue
    

    def draw_j6(self, graphics: Graphics, x: int, y: int, angle: int, w: int, h: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        self.draw(graphics, x, y, angle, w, h, (0xffffffff - 0x100000000))
    

    def draw_j7(self, graphics: Graphics, x: int, y: int, angle: int, w: int, h: int, tint: int) -> None:
        with self._lock:
            return __class__.__dict__["_draw_j7_unlocked"].__get__(self, __class__)(graphics, x, y, angle, w, h, tint)

    def _draw_j7_unlocked(self, graphics: Graphics, x: int, y: int, angle: int, w: int, h: int, tint: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        if w <= 0 or h <= 0:
            return
        heading: int = math.floorMod(angle, 360)
        if self.suppliedFrame and heading == 0 and w == self.width and h == self.height and tint == (0xffffffff - 0x100000000):
            graphics.drawRGB(self.original, 0, w, x, y, w, h, True)
            return
        if not (self.suppliedFrame) and ((tint == (0xffffffff - 0x100000000) and heading == 0 and w == self.width and h == self.height) or (_jw if (_jw := w * h) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000) > 1048576):
            left: int = max(x, graphics.getClipX())
            top: int = max(y, graphics.getClipY())
            right: int = min((_jw if (_jw := x + self.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), graphics.getClipX() + graphics.getClipWidth())
            bottom: int = min((_jw if (_jw := y + self.height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), graphics.getClipY() + graphics.getClipHeight())
            if left < right and top < bottom:
                graphics.drawRegion(self.source, (_jw if (_jw := left - x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := top - y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := right - left) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (_jw if (_jw := bottom - top) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, left, top, Graphics.LEFT | Graphics.TOP)
            return
        columns: int = (w if heading == 0 else java_d2i(math.ceil(math.hypot(w, h))))
        rows: int = (h if heading == 0 else columns)
        drawX: int = (_jw if (_jw := x + java_idiv(((_jw if (_jw := w - columns) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        drawY: int = (_jw if (_jw := y + java_idiv(((_jw if (_jw := h - rows) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if (_jw if (_jw := drawX + columns) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= graphics.getClipX() or (_jw if (_jw := drawY + rows) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= graphics.getClipY() or drawX >= graphics.getClipX() + graphics.getClipWidth() or drawY >= graphics.getClipY() + graphics.getClipHeight():
            return
        if len(self.original) == 0:
            self.original = [0] * (((((self.width * self.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            self.source.getRGB(self.original, 0, self.width, 0, 0, self.width, self.height)
        if len(self.rotated) != (_jw if (_jw := columns * rows) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            self.rotated = [0] * (((((columns * rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if self.lastAngle != heading or self.lastWidth != w or self.lastHeight != h or self.lastTint != tint:
            cos: float = math.cos(math.radians(heading))
            sin: float = math.sin(math.radians(heading))
            for row in range(0, rows):
                dy: float = float(row) + 0.5 - float(rows) * 0.5
                for col in range(0, columns):
                    dx: float = float(col) + 0.5 - float(columns) * 0.5
                    sx: int = java_d2i(math.floor(float(self.width) * 0.5 + ((cos * dx + sin * dy) * float(self.width) / float(w) if float(w) else java_fdiv((cos * dx + sin * dy) * float(self.width), float(w)))))
                    sy: int = java_d2i(math.floor(float(self.height) * 0.5 + ((-sin * dx + cos * dy) * float(self.height) / float(h) if float(h) else java_fdiv((-sin * dx + cos * dy) * float(self.height), float(h)))))
                    self.rotated.__setitem__(row * columns + col, (0 if sx < 0 or sy < 0 or sx >= self.width or sy >= self.height else GDWorldImage.tint(self.original[sy * self.width + sx], tint)))
            self.lastWidth = w
            self.lastHeight = h
            self.lastAngle = heading
            self.lastTint = tint
        graphics.drawRGB(self.rotated, 0, columns, drawX, drawY, columns, rows, True)

    def draw(self, *args):
        implementation = __class__.__dict__.get("draw_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().draw(*args)
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image


def _GDWorldImage_loader() -> object:
    return GDWorldImage.Source()

lazy_static(GDWorldImage, "loader", _GDWorldImage_loader)

