# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


# Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
class GDRenderView:
    EMPTY: GDRenderView = None

    def _init_fields(self) -> None:
        self.layers: AllBinaryGameLayerManager = AllBinaryGameLayerManager.getNullInstance()
        if "left" not in vars(self): self.left: int = 0
        if "top" not in vars(self): self.top: int = 0
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
        self.excluded: str = ""

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def capture(self, layers: AllBinaryGameLayerManager, left: int, top: int, width: int, height: int, excluded: str) -> None:
        self.layers = layers
        self.left = left
        self.top = top
        self.width = width
        self.height = height
        self.excluded = excluded
    

    # throws Exception
    def paint(self, graphics: Graphics, x: int, y: int, width: int, height: int) -> bool:
        from org.allbinary.game.layer.GDCameraProjection import GDCameraProjection
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from javax.microedition.lcdui.Graphics import Graphics
        if self.width <= 0 or self.height <= 0 or width <= 0 or height <= 0:
            return False
        clipX: int = graphics.getClipX()
        clipY: int = graphics.getClipY()
        clipW: int = graphics.getClipWidth()
        clipH: int = graphics.getClipHeight()
        if x >= (_jw if (_jw := clipX + clipW) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) or y >= (_jw if (_jw := clipY + clipH) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) or (_jw if (_jw := x + width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= clipX or (_jw if (_jw := y + height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= clipY:
            return True
        projection: GDCameraProjection = GDCameraProjection.getInstance()
        saved: int = projection.clipViewport(graphics, x, y, width, height)
        mapped: bool = False
        try:
            mapped = projection.viewport(graphics, x, y, (float(width) / float(self.width) if float(self.width) else java_fdiv(float(width), float(self.width))), (float(height) / float(self.height) if float(self.height) else java_fdiv(float(height), float(self.height))))
            if not (mapped):
                return False
            for i in range(self.layers.getSize() - 1, 0 - 1, -1):
                if not (isinstance(self.layers.getLayerAt(i), GDGameLayer)):
                    continue
                item: GDGameLayer = self.layers.getLayerAt(i)
                if not (java_predicate(item, "isVisible")) or java_predicate(item, "isDestroyed") or item.renderView is not GDRenderView.EMPTY or java_equals(self.excluded, item.gdObject.name):
                    continue
                item.paintView(graphics, self.left, self.top, True)
        finally:
            if mapped:
                projection.transform(graphics, 1.0)
            projection.restoreViewport(graphics, saved, clipX, clipY, clipW, clipH)
        return True
# from javax.microedition.lcdui.Graphics import Graphics
from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager


def _GDRenderView_EMPTY() -> object:
    return GDRenderView()

lazy_static(GDRenderView, "EMPTY", _GDRenderView_EMPTY)

