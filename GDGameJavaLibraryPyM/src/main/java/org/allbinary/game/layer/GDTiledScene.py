# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import lazy_static


# Projects the imported Tiled layers and per-cell animation sequences. 
class GDTiledScene:
    EMPTY: GDTiledScene = None
    class MapData:

        def _init_fields(self) -> None:
            if "layers" not in vars(self): self.layers: list[list[int]] = None
            if "animated" not in vars(self): self.animated: bool = False
            if "tileSize" not in vars(self): self.tileSize: int = 0
        

        def __init__(self, tileSize: int, animated: bool, layers: list[str]) -> None:
            __class__._init_fields(self)
            self.tileSize = tileSize
            self.animated = animated
            self.layers = [None] * (len(layers))
            for i in range(0, len(layers)):
                tokens: list[str] = java_split(layers[i], ",")
                self.layers[i] = [0] * (len(tokens))
                for k in range(0, len(tokens)):
                    self.layers[i].__setitem__(k, java_parse_int(tokens[k], 10))

    def _init_fields(self) -> None:
        from java.util.HashMap import HashMap
        self.maps: HashMap[str, MapData] = HashMap()
        self.atlas: list[int] = [0] * (0)
        self.frame: list[int] = [0] * (0)
        if "stride" not in vars(self): self.stride: int = 0
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
        if "fps" not in vars(self): self.fps: float = 0.0
        if "elapsed" not in vars(self): self.elapsed: float = 0.0
        self.lastIndex: int = -1
        self.lastMode: str = ""
        self.lastFile: str = ""
        self.lastFrame: int = -1
        if "tick" not in vars(self): self.tick: int = 0
        self.file: str = ""
        self.mode: str = ""
        if "index" not in vars(self): self.index: int = 0
        if "speed" not in vars(self): self.speed: float = 0.0

    def __init__(self, *args) -> None:
        if len(args) == 0:
            __class__._constructor0(self, *args)
        elif len(args) == 5:
            __class__._constructor5(self, *args)
    

    def _constructor0(self) -> None:
        __class__._init_fields(self)
    

    def _constructor5(self, file: str, mode: str, index: int, fps: float, speed: float) -> None:
        __class__._init_fields(self)
        self.file = file
        self.mode = mode
        self.index = index
        self.fps = fps
        self.speed = speed
    

    # throws Exception
    def add(self, file: str, texture: str, w: int, h: int, tileSize: int, animated: bool, layers: list[str]) -> None:
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        from javax.microedition.lcdui.Image import Image
        if len(self.atlas) == 0:
            source: Image = GDWorldImage.load(texture)
            self.stride = source.getWidth()
            self.atlas = [0] * (self.stride * source.getHeight())
            source.getRGB(self.atlas, 0, self.stride, 0, 0, self.stride, source.getHeight())
            self.width = w
            self.height = h
            self.frame = [0] * (((((w * h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if self.width != w or self.height != h:
            raise ValueError("Inconsistent map size " + (file if file is not None else "null"))
        self.maps.put(file, GDTiledScene.MapData(tileSize, animated, layers))
    

    def update(self, image: GDWorldImage, milliseconds: long) -> None:
        map: MapData = self.maps.get(self.file)
        if map is None:
            raise ValueError("Unknown Tiled map " + (self.file if self.file is not None else "null"))
        if map.animated and self.speed > 0.0 and self.fps > 0.0:
            self.elapsed += float(milliseconds) * 0.001 * self.fps * self.speed
            frames: int = java_d2i(self.elapsed)
            self.tick = (_jw if (_jw := self.tick + frames) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.elapsed -= float(frames)
        if self.tick == self.lastFrame and self.index == self.lastIndex and java_equals(self.mode, self.lastMode) and java_equals(self.file, self.lastFile):
            return
        Arrays.fill(self.frame, 0)
        for i in range(0, len(map.layers)):
            layer: list[int] = map.layers[i]
            if (i != self.index if java_equals("index", self.mode) else java_equals("visible", self.mode) and layer[0] == 0):
                continue
            size: int = map.tileSize
            offset: int = 1
            while offset < len(layer):
                x: int = layer[((offset := offset + 1) - 1 if offset < 1073741823 else ((offset := offset + 1) - 1 if offset != 2147483647 else (offset := -2147483648) + 4294967295))]
                y: int = layer[((offset := offset + 1) - 1 if offset < 1073741823 else ((offset := offset + 1) - 1 if offset != 2147483647 else (offset := -2147483648) + 4294967295))]
                flags: int = layer[((offset := offset + 1) - 1 if offset < 1073741823 else ((offset := offset + 1) - 1 if offset != 2147483647 else (offset := -2147483648) + 4294967295))]
                count: int = layer[((offset := offset + 1) - 1 if offset < 1073741823 else ((offset := offset + 1) - 1 if offset != 2147483647 else (offset := -2147483648) + 4294967295))]
                sample: int = offset + math.floorMod(self.tick, count) * 2
                u: int = layer[sample]
                v: int = layer[sample + 1]
                offset = (_jw if (_jw := offset + count * 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                for dy in range(0, size):
                    if (_jw if (_jw := y + dy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0 or (_jw if (_jw := y + dy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= self.height:
                        continue
                    iy: int = (dy if (flags & 2) == 0 else (_jw if (_jw := size - 1 - dy) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    for dx in range(0, size):
                        if (_jw if (_jw := x + dx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0 or (_jw if (_jw := x + dx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= self.width:
                            continue
                        ix: int = (dx if (flags & 4) == 0 else (_jw if (_jw := size - 1 - dx) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        pixel: int = (self.atlas[(v + iy) * self.stride + u + ix] if (flags & 1) == 0 else self.atlas[(v + ix) * self.stride + u + iy])
                        if (_jw if (_jw := ((pixel) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) != 0:
                            self.frame[(y + dy) * self.width + x + dx] = pixel
        self.lastFrame = self.tick
        self.lastIndex = self.index
        self.lastMode = self.mode
        self.lastFile = self.file
        image.setFrame(self.frame)
# from java.util.HashMap import HashMap
# from java.util.Arrays import Arrays
# from javax.microedition.lcdui.Image import Image


def _GDTiledScene_EMPTY() -> object:
    return GDTiledScene()

lazy_static(GDTiledScene, "EMPTY", _GDTiledScene_EMPTY)

