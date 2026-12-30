# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDCameraProjection:
    instance: GDCameraProjection = None
    

    @staticmethod
    def getInstance() -> GDCameraProjection:
        return GDCameraProjection.instance
    

    @staticmethod
    def install(projection: GDCameraProjection) -> None:
        GDCameraProjection.instance = projection
    

    def prepareSprite(self, animation: IndexedAnimation) -> None:
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        pass
    

    def beginOpacity(self, graphics: Graphics, fraction: float) -> float:
        from javax.microedition.lcdui.Graphics import Graphics
        return 1.0
    

    def endOpacity(self, graphics: Graphics, previous: float) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        pass
    

    # throws Exception
    def textBackdrop(self, layer: GDGameLayer, resource: str) -> None:
        pass
    

    def labelButtons(self, buttons: BasicArrayList) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        pass
    

    def beginLighting(self, graphics: Graphics) -> Graphics:
        from javax.microedition.lcdui.Graphics import Graphics
        return graphics
    

    def finishLighting(self, screen: Graphics, scene: Graphics) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        pass
    

    def publishFrame(self, scene: Graphics) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        pass
    

    def readFrame(self, graphics: Graphics, pixels: list[int], width: int, height: int) -> bool:
        from javax.microedition.lcdui.Graphics import Graphics
        return False
    

    def clipViewport(self, graphics: Graphics, x: int, y: int, width: int, height: int) -> int:
        from javax.microedition.lcdui.Graphics import Graphics
        graphics.clipRect(x, y, width, height)
        return 0
    

    def restoreViewport(self, graphics: Graphics, saved: int, x: int, y: int, width: int, height: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        graphics.setClip(x, y, width, height)
    

    def viewport(self, graphics: Graphics, x: int, y: int, scaleX: float, scaleY: float) -> bool:
        from javax.microedition.lcdui.Graphics import Graphics
        return False
    

    def supportsSliderRotation(self) -> bool:
        return False
    

    def rotateSlider(self, graphics: Graphics, zoom: float, angle: int, centerX: int, centerY: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        pass
    

    def supportsWidthScale(self) -> bool:
        return False
    

    def scaleWidth(self, graphics: Graphics, widthScale: float, originX: int) -> Graphics:
        from javax.microedition.lcdui.Graphics import Graphics
        return graphics
    

    def reflect(self, graphics: Graphics, zoom: float, y: int, height: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        self.transform(graphics, zoom)
    

    def transform(self, graphics: Graphics, zoom: float) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        pass
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.animation.IndexedAnimation import IndexedAnimation
# from org.allbinary.util.BasicArrayList import BasicArrayList


def _GDCameraProjection_instance() -> object:
    return GDCameraProjection()

lazy_static(GDCameraProjection, "instance", _GDCameraProjection_instance)

