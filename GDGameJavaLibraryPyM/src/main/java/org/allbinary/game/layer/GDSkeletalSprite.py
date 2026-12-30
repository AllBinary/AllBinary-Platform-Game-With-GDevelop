# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


# A single optional animation binding per live layer. 
class GDSkeletalSprite:
    EMPTY: GDSkeletalSprite = None
    FACTORIES: HashMap[str, Factory] = None
    class Factory:
        

        # throws Exception
        def create(self, width: int, height: int) -> GDSkeletalSprite:
            return GDSkeletalSprite.EMPTY
    class Texture:

        def _init_fields(self) -> None:
            if "width" not in vars(self): self.width: int = 0
            if "height" not in vars(self): self.height: int = 0
            if "pixels" not in vars(self): self.pixels: list[int] = None
        

        def __init__(self, asset: str) -> None:
            from org.allbinary.game.layer.GDWorldImage import GDWorldImage
            from javax.microedition.lcdui.Image import Image
            __class__._init_fields(self)
            source: Image = GDWorldImage.load(asset)
            self.width = source.getWidth()
            self.height = source.getHeight()
            self.pixels = [0] * (((((self.width * self.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            source.getRGB(self.pixels, 0, self.width, 0, 0, self.width, self.height)

    def _init_fields(self) -> None:
        if "fractionalMillis" not in vars(self): self.fractionalMillis: float = 0.0
        if "horizontalAnchor" not in vars(self): self.horizontalAnchor: float = 0.0
        if "verticalAnchor" not in vars(self): self.verticalAnchor: float = 0.0

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def offsetX(self, width: int) -> int:
        return java_round(float(width) * self.horizontalAnchor, 32)
    

    def offsetY(self, height: int) -> int:
        return java_round(float(height) * self.verticalAnchor, 32)
    

    def scaledMillis(self, elapsed: long, speed: float) -> int:
        if elapsed <= 0 or speed == 0.0:
            return 0
        scaled: float = self.fractionalMillis + float(elapsed) * abs(speed)
        whole: int = java_d2l(scaled)
        self.fractionalMillis = scaled - float(whole)
        return whole
    

    @staticmethod
    def register(key: str, factory: Factory) -> None:
        GDSkeletalSprite.FACTORIES.put(key, factory)
    

    # throws Exception
    @staticmethod
    def update(layer: GDGameLayer, key: str, millis: long) -> None:
        from org.allbinary.game.layer.GDWorldImage import GDWorldImage
        from javax.microedition.lcdui.Image import Image
        if layer.skeleton is GDSkeletalSprite.EMPTY:
            factory: Factory = GDSkeletalSprite.FACTORIES.get(key)
            if factory is None:
                raise RuntimeError("Missing skeletal sprite factory " + (key if key is not None else "null"))
            width: int = layer.gdObject.width
            height: int = layer.gdObject.height
            if width <= 0 or height <= 0:
                return
            layer.skeleton = factory.create(width, height)
        clip: str = layer.gdObject.getAnimationFromIndex(layer.gdObject.animation)
        layer.skeleton.setMixDuration(layer.gdObject.animationMixingDuration)
        pixels: list[int] = layer.skeleton.advance(clip, (0 if layer.animationPaused else layer.skeleton.scaledMillis(millis, layer.gdObject.timeScale)))
        if len(pixels) != 0:
            if len(layer.worldImage) == 0:
                first: Image = Image.createRGBImage(pixels, layer.gdObject.width, layer.gdObject.height, True)
                layer.worldImage = [GDWorldImage(first)]
            layer.worldImage[0].setFrame(pixels)
    

    def setMixDuration(self, seconds: float) -> None:
        pass
    

    # throws Exception
    def advance(self, clip: str, millis: long) -> list[int]:
        return [0] * (0)
# from java.util.HashMap import HashMap
# from javax.microedition.lcdui.Image import Image


def _GDSkeletalSprite_EMPTY() -> object:
    return GDSkeletalSprite()

lazy_static(GDSkeletalSprite, "EMPTY", _GDSkeletalSprite_EMPTY)

def _GDSkeletalSprite_FACTORIES() -> object:
    from java.util.HashMap import HashMap
    return HashMap()

lazy_static(GDSkeletalSprite, "FACTORIES", _GDSkeletalSprite_FACTORIES)

